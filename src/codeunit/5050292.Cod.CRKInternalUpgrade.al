codeunit 5050292 "HISCRK Internal Upgrade"
{
    Permissions = TableData "CRK Setup" = rm,
                  TableData "CRK Activity Entry" = rim;

    trigger OnRun()
    begin
        HideDialog := false;
        RunInternalUpgrade();
    end;

    var
        InternalUpdateRunningTxt: Label 'The update is in progress. One moment please...';
        CopyDocsTxt: Label 'Transfer documents from table-fields\\Progress @1@@@@@@@@@@@@@@@@@@@@@@@@@@\No transferred #2########';
        CopyDocsActivityTxt: Label 'Transfer documents from table-fields to document-table';
        CopyDocsCommentTxt: Label 'Transfer from table-field, %1';
        CopyDocsFinishMsg: Label '%1 documents transferred';
        Setup: Record "CRK Setup";
        SetupMgt: Codeunit "CRK Setup Management";
        SetupInitTxt: Label 'Initialize version "%1"';
        SetupUpdateTxt: Label 'Update from version "%1" to "%2"';
        NoDimsToMoveTab5050275Txt: Label 'Tab5050275: No records found';
        MoveDimsTab5050275Txt: Label 'Tab5050275: Move dimensions 1 and 2 to new fields';
        MoveDimsResultTab5050275Txt: Label 'Tab5050275: Dimensions moved in %1 records';
        MoveTab5050277ToTab5050288Txt: Label 'Tab5050277: Move records to table 5050288';
        NothingToMoveTab5050277Txt: Label 'Tab5050277: No records found';
        ResultMoveTab5050277ToTab5050288Txt: Label 'Tab5050277: %1 records moved to Tab5050288';
        GLSetupShortcutDimCode: array[8] of Code[20];
        HideDialog: Boolean;
        MigrateDateFormulaTxt: Label 'Migration date formula for period start in setup and employees';
        MigrateDateFormulaFinishMsg: Label '%1 records modified';
        PeriodMinus1MTxt: Label '-CM-1M';
        PeriodPlus1MTxt: Label '-CM';
        PeriodEnd1MTxt: Label 'CM';
        PeriodMinus1WTxt: Label '-CW-1W';
        PeriodPlus1WTxt: Label '-CW';
        PeriodEnd1WTxt: Label 'CW';
        MigrateEntertainmentTxt: Label 'Migration of columns in entertainment receipts';
        MigrateEntertainmentFinishMsg: Label '%1 records modified';
        Window: Dialog;
        SetShowAtDocumentEntryTxt: Label 'Set "Show at document entry" in document types';
        RecordsChangedFinishMsg: Label '%1 records modified';

    [EventSubscriber(ObjectType::Codeunit, 5050266, 'OnRunInternalUpgrade', '', false, false)]
    local procedure COD5050266_OnRunInternalUpgrade()
    begin
        RunInternalUpgrade();
    end;

    local procedure RunInternalUpgrade()
    var
        lActivityEntry: Record "CRK Activity Entry";
        lNoOfRecsProcessed: Integer;
        lNoOfRecsTransferred: Integer;
    begin
        Setup.Get();
        if Setup.ActualApplicationVersion = '' then begin
            begin
                lActivityEntry."Entry No." := lActivityEntry.NewActivityEntry(lActivityEntry."Source Type"::Codeunit, 5050292, StrSubstNo(SetupInitTxt, SetupMgt.GetHighestCRKObjectVersion()));
                lActivityEntry.UpdateActivityEntry(lActivityEntry."Entry No.", '', 1);
                lActivityEntry."Entry No." := lActivityEntry.NewActivityEntry(lActivityEntry."Source Type"::Codeunit, 5050292, CopyDocsActivityTxt);
                CopyAccountDocsToNewTable(lNoOfRecsProcessed, lNoOfRecsTransferred);
                lActivityEntry.UpdateActivityEntry(lActivityEntry."Entry No.", StrSubstNo(CopyDocsFinishMsg, lNoOfRecsTransferred), lNoOfRecsProcessed);
            end;
        end;

        if not HideDialog then
            Window.Open(InternalUpdateRunningTxt);

        if Version1LTVersion2(GetActualApplicationVersion(), '13.02.01') then
            MoveDimInTable5050275();
        if Version1LTVersion2(GetActualApplicationVersion(), '13.03.04') then
            Move5050277To5050288();
        if Version1LTVersion2(GetActualApplicationVersion(), '13.03.07') then
            MigrateDateFormulaInSetupAndEmployee();
        if Version1LTVersion2(GetActualApplicationVersion(), '13.04.03') then begin
            MigrateEntertainmentLines();
            Setup.ReCalcMealDeductionUnvisible := true;
            Setup.Modify();
        end;
        if Version1LTVersion2(GetActualApplicationVersion(), '13.04.05') then
            SetShowAtDocumentEntry();

        OnUpdatePermissions();
        UpdateActualApplicationVersionInSetup();

        if not HideDialog then
            Window.Close();
    end;

    local procedure UpdateActualApplicationVersionInSetup()
    var
        lActivityEntry: Record "CRK Activity Entry";
    begin
        Setup.Get();
        if Setup.ActualApplicationVersion <> SetupMgt.GetHighestCRKObjectVersion() then begin
            if Setup.ActualApplicationVersion <> '' then begin
                lActivityEntry."Entry No." := lActivityEntry.NewActivityEntry(lActivityEntry."Source Type"::Codeunit, 5050292, StrSubstNo(SetupUpdateTxt, Setup.ActualApplicationVersion, SetupMgt.GetHighestCRKObjectVersion()));
                lActivityEntry.UpdateActivityEntry(lActivityEntry."Entry No.", '', 1);
            end;
            Setup.ActualApplicationVersion := SetupMgt.GetHighestCRKObjectVersion();
            Setup.Modify();
        end;
    end;

    local procedure "-- Update Functions"()
    begin
    end;

    local procedure CopyAccountDocsToNewTable(var pNoOfRecs: Integer; var pNoOfTransfers: Integer)
    var
        lDocumentDtoTemp: Record "CRK Part Account Line" temporary;
        lAccount: Record "CRK Account";
        lPartAccount: Record "CRK Part Account";
        lPartAccountLine: Record "CRK Part Account Line";
        lDayTable: Record "CRK Day Table";
        lPostedAccount: Record "CRK Posted Account";
        lPostedPartAccount: Record "CRK Posted Part Account";
        lPostedPartAccountLine: Record "CRK Posted Part Account Line";
        lWindow: Dialog;
        lRecNo: Integer;
    begin
        pNoOfRecs := lAccount.Count() + lPartAccount.Count() + lPartAccountLine.Count() + lDayTable.Count();
        pNoOfRecs += lPostedAccount.Count() + lPostedPartAccount.Count() + lPostedPartAccountLine.Count();
        lRecNo := 0;
        pNoOfTransfers := 0;
        if not HideDialog then
            lWindow.Open(CopyDocsTxt);

        if lAccount.FindSet() then
            repeat
                lRecNo += 1;
                if not HideDialog then
                    lWindow.Update(1, Round(lRecNo / pNoOfRecs * 10000, 1));
                if lAccount."Scan-Documents".HasValue then begin
                    lAccount.CalcFields("Scan-Documents");
                    Clear(lDocumentDtoTemp);
                    lDocumentDtoTemp."Account No." := lAccount."No.";
                    lDocumentDtoTemp."Scan-Documents" := lAccount."Scan-Documents";
                    lDocumentDtoTemp."Extension Scan" := lAccount."Extension Scan";
                    InsertAccountDocument(lDocumentDtoTemp, false);
                    pNoOfTransfers += 1;
                    if not HideDialog then
                        lWindow.Update(2, pNoOfTransfers);
                end;
            until lAccount.Next() = 0;

        if lPartAccount.FindSet() then
            repeat
                lRecNo += 1;
                if not HideDialog then
                    lWindow.Update(1, Round(lRecNo / pNoOfRecs * 10000, 1));
                if lPartAccount."Scan-Documents".HasValue then begin
                    lPartAccount.CalcFields("Scan-Documents");
                    Clear(lDocumentDtoTemp);
                    lDocumentDtoTemp."Account No." := lPartAccount."Account No.";
                    lDocumentDtoTemp."Part Account No." := lPartAccount."Part Account No.";
                    lDocumentDtoTemp."Scan-Documents" := lPartAccount."Scan-Documents";
                    lDocumentDtoTemp."Extension Scan" := lPartAccount."Extension Scan";
                    InsertAccountDocument(lDocumentDtoTemp, false);
                    pNoOfTransfers += 1;
                    if not HideDialog then
                        lWindow.Update(2, pNoOfTransfers);
                end;
            until lPartAccount.Next() = 0;

        if lPartAccountLine.FindSet() then
            repeat
                lRecNo += 1;
                if not HideDialog then
                    lWindow.Update(1, Round(lRecNo / pNoOfRecs * 10000, 1));
                if lPartAccountLine."Scan-Documents".HasValue then begin
                    lPartAccountLine.CalcFields("Scan-Documents");
                    Clear(lDocumentDtoTemp);
                    lDocumentDtoTemp."Account No." := lPartAccountLine."Account No.";
                    lDocumentDtoTemp."Part Account No." := lPartAccountLine."Part Account No.";
                    lDocumentDtoTemp."Line No." := lPartAccountLine."Line No.";
                    lDocumentDtoTemp."Scan-Documents" := lPartAccountLine."Scan-Documents";
                    lDocumentDtoTemp."Extension Scan" := lPartAccountLine."Extension Scan";
                    InsertAccountDocument(lDocumentDtoTemp, false);
                    pNoOfTransfers += 1;
                    if not HideDialog then
                        lWindow.Update(2, pNoOfTransfers);
                end;
            until lPartAccountLine.Next() = 0;

        if lDayTable.FindSet() then
            repeat
                lRecNo += 1;
                if not HideDialog then
                    lWindow.Update(1, Round(lRecNo / pNoOfRecs * 10000, 1));
                if lDayTable."Scan-Documents".HasValue then begin
                    lDayTable.CalcFields("Scan-Documents");
                    Clear(lDocumentDtoTemp);
                    lDocumentDtoTemp."Account No." := lDayTable."Account No";
                    lDocumentDtoTemp."Part Account No." := lDayTable."Part Account No";
                    lDocumentDtoTemp."Line No." := 0;
                    lDocumentDtoTemp."Scan-Documents" := lDayTable."Scan-Documents";
                    lDocumentDtoTemp."Extension Scan" := lDayTable."Extension Scan";
                    InsertAccountDocument(lDocumentDtoTemp, false);
                    pNoOfTransfers += 1;
                    if not HideDialog then
                        lWindow.Update(2, pNoOfTransfers);
                end;
            until lDayTable.Next() = 0;

        if lPostedAccount.FindSet() then
            repeat
                lRecNo += 1;
                if not HideDialog then
                    lWindow.Update(1, Round(lRecNo / pNoOfRecs * 10000, 1));
                if lPostedAccount."Scan-Documents".HasValue then begin
                    lPostedAccount.CalcFields("Scan-Documents");
                    Clear(lDocumentDtoTemp);
                    lDocumentDtoTemp."Account No." := lPostedAccount."No.";
                    lDocumentDtoTemp."Scan-Documents" := lPostedAccount."Scan-Documents";
                    lDocumentDtoTemp."Extension Scan" := lPostedAccount."Extension Scan";
                    InsertAccountDocument(lDocumentDtoTemp, true);
                    pNoOfTransfers += 1;
                    if not HideDialog then
                        lWindow.Update(2, pNoOfTransfers);
                end;
            until lPostedAccount.Next() = 0;

        if lPostedPartAccount.FindSet() then
            repeat
                lRecNo += 1;
                if not HideDialog then
                    lWindow.Update(1, Round(lRecNo / pNoOfRecs * 10000, 1));
                if lPostedPartAccount."Scan-Documents".HasValue then begin
                    lPostedPartAccount.CalcFields("Scan-Documents");
                    Clear(lDocumentDtoTemp);
                    lDocumentDtoTemp."Account No." := lPostedPartAccount."Account No.";
                    lDocumentDtoTemp."Part Account No." := lPostedPartAccount."Part Account No.";
                    lDocumentDtoTemp."Scan-Documents" := lPostedPartAccount."Scan-Documents";
                    lDocumentDtoTemp."Extension Scan" := lPostedPartAccount."Extension Scan";
                    InsertAccountDocument(lDocumentDtoTemp, true);
                    pNoOfTransfers += 1;
                    if not HideDialog then
                        lWindow.Update(2, pNoOfTransfers);
                end;
            until lPostedPartAccount.Next() = 0;

        if lPostedPartAccountLine.FindSet() then
            repeat
                lRecNo += 1;
                if not HideDialog then
                    lWindow.Update(1, Round(lRecNo / pNoOfRecs * 10000, 1));
                if lPostedPartAccountLine."Scan-Documents".HasValue then begin
                    lPostedPartAccountLine.CalcFields("Scan-Documents");
                    Clear(lDocumentDtoTemp);
                    lDocumentDtoTemp."Account No." := lPostedPartAccountLine."Account No.";
                    lDocumentDtoTemp."Part Account No." := lPostedPartAccountLine."Part Account No.";
                    lDocumentDtoTemp."Line No." := lPostedPartAccountLine."Line No.";
                    lDocumentDtoTemp."Scan-Documents" := lPostedPartAccountLine."Scan-Documents";
                    lDocumentDtoTemp."Extension Scan" := lPostedPartAccountLine."Extension Scan";
                    InsertAccountDocument(lDocumentDtoTemp, true);
                    pNoOfTransfers += 1;
                    if not HideDialog then
                        lWindow.Update(2, pNoOfTransfers);
                end;
            until lPostedPartAccountLine.Next() = 0;

        if not HideDialog then begin
            lWindow.Close();
            //MESSAGE(CopyDocsFinishMsg,lNoOfTransfers);
        end;
    end;

    [Normal]
    local procedure MoveDimInTable5050275()
    var
        lCRKSplitting: Record "CRK Splitting";
        lActivityEntry: Record "CRK Activity Entry";
        lModified: Boolean;
        lNoOfRecs: Integer;
        lRecNoModified: Integer;
    begin
        lActivityEntry."Entry No." := lActivityEntry.NewActivityEntry(lActivityEntry."Source Type"::Codeunit, 5050292, MoveDimsTab5050275Txt);
        if lCRKSplitting.IsEmpty() then begin
            lActivityEntry.UpdateActivityEntry(lActivityEntry."Entry No.", NoDimsToMoveTab5050275Txt, 0);
            exit;
        end;

        lNoOfRecs := 0;
        lRecNoModified := 0;
        lCRKSplitting.FindSet(true);
        repeat
            lNoOfRecs += 1;
            lModified := false;
            if lCRKSplitting.Dimension1 <> '' then begin
                lCRKSplitting."Shortcut Dimension 1 Code" := lCRKSplitting.Dimension1;
                lCRKSplitting.Dimension1 := '';
                lModified := true;
            end;
            if lCRKSplitting.Dimension2 <> '' then begin
                lCRKSplitting."Shortcut Dimension 2 Code" := lCRKSplitting.Dimension2;
                lCRKSplitting.Dimension2 := '';
                lModified := true;
            end;
            if lCRKSplitting."Dimension Set ID" = 0 then begin
                lCRKSplitting."Dimension Set ID" := CreateDimSetId(lCRKSplitting);
                lModified := true;
            end;

            if lModified then begin
                lCRKSplitting.Modify();
                lRecNoModified += 1;
            end;
        until lCRKSplitting.Next() = 0;

        lActivityEntry.UpdateActivityEntry(lActivityEntry."Entry No.", StrSubstNo(MoveDimsResultTab5050275Txt, lRecNoModified), lNoOfRecs);
    end;

    local procedure Move5050277To5050288()
    var
        lActivityEntry: Record "CRK Activity Entry";
        lRateDetail: Record "CRK Rate Detail (Obsolete)";
        lRateStage: Record "CRK Rate Stage";
        lNoOfRecs: Integer;
        lRecNoMoved: Integer;
    begin
        lActivityEntry."Entry No." := lActivityEntry.NewActivityEntry(lActivityEntry."Source Type"::Codeunit, 5050292, MoveTab5050277ToTab5050288Txt);
        if lRateDetail.IsEmpty() then begin
            lActivityEntry.UpdateActivityEntry(lActivityEntry."Entry No.", NothingToMoveTab5050277Txt, 0);
            exit;
        end;

        lNoOfRecs := 0;
        lRecNoMoved := 0;
        lRateDetail.FindSet();
        repeat
            lNoOfRecs += 1;
            Clear(lRateStage);
            lRateStage."TE Voucher Type" := lRateDetail."TE Voucher Type";
            lRateStage."Expenses Group" := lRateDetail."Expenses Group";
            lRateStage."TE Country" := lRateDetail."TE Country";
            lRateStage."Valid From" := lRateDetail."Valid From";
            lRateStage."Duration (Hours)" := lRateDetail.Duration;
            lRateStage.Distance := lRateDetail.Distance;
            lRateStage."Voucher Type Driving" := lRateDetail."Voucher Type Driving";
            lRateStage."Regular Worktime" := lRateDetail."Regular Worktime";
            lRateStage."Day Of Journey" := lRateDetail."Day Of Journey";
            lRateStage."Time of Departure" := lRateDetail."Time of Departure";
            lRateStage.Step := lRateDetail.Step;
            lRateStage."Travel Days" := lRateDetail."Travel Days";
            lRateStage."Maximum Days" := lRateDetail."Maximum Days";
            lRateStage."Taxfree Amount" := lRateDetail."Taxfree Amount";
            lRateStage.Surcharge := lRateDetail.Surcharge;
            lRateStage.Description := lRateDetail.Description;
            lRateStage."Currency Surcharge" := lRateDetail."Currency Surcharge";
            lRateStage."Alternate Amount" := lRateDetail."Alternate Amount";
            lRateStage."Currency Alternate Amount" := lRateDetail."Currency Alternate Amount";
            lRateStage."Kilometer Private Car Total" := lRateDetail."Kilometer Private Car Total";
            lRateStage."Kilometer Staff Car Total" := lRateDetail."Kilometer Staff Car Total";
            lRateStage.Difference := lRateDetail.Difference;
            lRateStage."Job Item" := lRateDetail."Projekt Artikel";
            lRateStage."Job Item Variant Code" := lRateDetail."Projektartikel Varianten Code";
            lRateStage."Check Accomodation" := lRateDetail."Check Accomodation";
            lRateStage.AdditionalVoucherTypeNotActive := lRateDetail.AdditionalVoucherTypeNotActive;
            lRateStage.Insert();
            lRateDetail.Delete();
            lRecNoMoved += 1;
        until lRateDetail.Next() = 0;

        lActivityEntry.UpdateActivityEntry(lActivityEntry."Entry No.", StrSubstNo(ResultMoveTab5050277ToTab5050288Txt, lRecNoMoved), lNoOfRecs);
    end;

    local procedure MigrateDateFormulaInSetupAndEmployee()
    var
        lActivityEntry: Record "CRK Activity Entry";
        lSetup: Record "CRK Setup";
        lEmployee: Record "CRK Employee";
        lNoOfRecsProcessed: Integer;
        lNoOfRecsChanged: Integer;
        lModifyRec: Boolean;
    begin
        lActivityEntry."Entry No." := lActivityEntry.NewActivityEntry(lActivityEntry."Source Type"::Codeunit, 5050292, MigrateDateFormulaTxt);
        lNoOfRecsProcessed := 0;
        lNoOfRecsChanged := 0;

        lSetup.Get();
        lNoOfRecsProcessed += 1;
        if lSetup."Starting Day" = '1' then begin
            lModifyRec := false;
            case true of
                Format(lSetup.Period) = '-1M':
                    begin
                        Evaluate(lSetup.Period, PeriodMinus1MTxt);
                        Evaluate(lSetup.PeriodendFormula, PeriodEnd1MTxt);
                        lModifyRec := true;
                    end;
                Format(lSetup.Period) = '1M':
                    begin
                        Evaluate(lSetup.Period, PeriodPlus1MTxt);
                        Evaluate(lSetup.PeriodendFormula, PeriodEnd1MTxt);
                        lModifyRec := true;
                    end;
                Format(lSetup.Period) = '-1W':
                    begin
                        Evaluate(lSetup.Period, PeriodMinus1WTxt);
                        Evaluate(lSetup.PeriodendFormula, PeriodEnd1WTxt);
                        lModifyRec := true;
                    end;
                Format(lSetup.Period) = '1W':
                    begin
                        Evaluate(lSetup.Period, PeriodPlus1WTxt);
                        Evaluate(lSetup.PeriodendFormula, PeriodEnd1WTxt);
                        lModifyRec := true;
                    end;
            end;

            if lModifyRec then begin
                lSetup.Modify();
                lNoOfRecsChanged += 1;
            end;
        end;

        if lEmployee.FindSet(true) then
            repeat
                lNoOfRecsProcessed += 1;
                if lEmployee."Starting Day" = '1' then begin
                    lModifyRec := false;
                    case true of
                        Format(lEmployee.Period) = '-1M':
                            begin
                                Evaluate(lEmployee.Period, PeriodMinus1MTxt);
                                Evaluate(lEmployee.PeriodendFormula, PeriodEnd1MTxt);
                                lModifyRec := true;
                            end;
                        Format(lEmployee.Period) = '1M':
                            begin
                                Evaluate(lEmployee.Period, PeriodPlus1MTxt);
                                Evaluate(lEmployee.PeriodendFormula, PeriodEnd1MTxt);
                                lModifyRec := true;
                            end;
                        Format(lEmployee.Period) = '-1W':
                            begin
                                Evaluate(lEmployee.Period, PeriodMinus1WTxt);
                                Evaluate(lEmployee.PeriodendFormula, PeriodEnd1WTxt);
                                lModifyRec := true;
                            end;
                        Format(lEmployee.Period) = '1W':
                            begin
                                Evaluate(lEmployee.Period, PeriodPlus1WTxt);
                                Evaluate(lEmployee.PeriodendFormula, PeriodEnd1WTxt);
                                lModifyRec := true;
                            end;
                    end;

                    if lModifyRec then begin
                        lEmployee.Modify();
                        lNoOfRecsChanged += 1;
                    end;
                end;
            until lEmployee.Next() = 0;

        lActivityEntry.UpdateActivityEntry(lActivityEntry."Entry No.", StrSubstNo(MigrateDateFormulaFinishMsg, lNoOfRecsChanged), lNoOfRecsProcessed);
    end;

    local procedure MigrateEntertainmentLines()
    var
        lActivityEntry: Record "CRK Activity Entry";
        lEntertainmentLine: Record "CRK Entertainment Line";
        lNoOfRecsProcessed: Integer;
        lNoOfRecsChanged: Integer;
    begin
        lActivityEntry."Entry No." := lActivityEntry.NewActivityEntry(lActivityEntry."Source Type"::Codeunit, 5050292, MigrateEntertainmentTxt);
        lNoOfRecsProcessed := 0;
        lNoOfRecsChanged := 0;

        if lEntertainmentLine.FindSet() then
            repeat
                lNoOfRecsProcessed += 1;
                if lEntertainmentLine.PersonAndCompany = '' then begin
                    lEntertainmentLine.PersonAndCompany := lEntertainmentLine.Person + ', ' + lEntertainmentLine.Company;
                    lEntertainmentLine.PersonAndCompany := DelChr(lEntertainmentLine.PersonAndCompany, '>', ', ');
                    lEntertainmentLine.Modify();
                    lNoOfRecsChanged += 1;
                end;
            until lEntertainmentLine.Next() = 0;

        lActivityEntry.UpdateActivityEntry(lActivityEntry."Entry No.", StrSubstNo(MigrateEntertainmentFinishMsg, lNoOfRecsChanged), lNoOfRecsProcessed);
    end;

    local procedure SetShowAtDocumentEntry()
    var
        lActivityEntry: Record "CRK Activity Entry";
        lVoucherType: Record "CRK Voucher Type";
        lNoOfRecsProcessed: Integer;
        lNoOfRecsChanged: Integer;
    begin
        lActivityEntry."Entry No." := lActivityEntry.NewActivityEntry(lActivityEntry."Source Type"::Codeunit, 5050292, SetShowAtDocumentEntryTxt);
        lNoOfRecsProcessed := 0;
        lNoOfRecsChanged := 0;

        //alle bisher angezeigten Belegarten bei der Belegerfassung auf "ShowAtDocumentEntry" = true setzen...
        lVoucherType.SetFilter(Type, '%1|%2', lVoucherType.Type::" ", lVoucherType.Type::Headline);
        lVoucherType.SetRange(Blocked, false);
        lVoucherType.SetRange("Liable To Tax", false);
        lVoucherType.SetFilter(lVoucherType.Category, '%1|%2|%3|%4|%5|%6|%7',
          lVoucherType.Category::"Driving Expenses",
          lVoucherType.Category::Miscellaneous,
          lVoucherType.Category::"Staff Car",
          lVoucherType.Category::Entertainment,
          lVoucherType.Category::"Payment in Advance",
          lVoucherType.Category::"Medical Costs",
          lVoucherType.Category::" ");
        if lVoucherType.FindSet() then
            repeat
                lNoOfRecsProcessed += 1;
                if not lVoucherType.ShowAtDocumentEntry then begin
                    lVoucherType.ShowAtDocumentEntry := true;
                    lVoucherType.Modify();
                    lNoOfRecsChanged += 1;
                end;
            until lVoucherType.Next() = 0;

        lActivityEntry.UpdateActivityEntry(lActivityEntry."Entry No.", StrSubstNo(RecordsChangedFinishMsg, lNoOfRecsChanged), lNoOfRecsProcessed);
    end;

    local procedure "-- Helper"()
    begin
    end;

    local procedure GetActualVersion() rVersion: Text
    var
        lSetupMgt: Codeunit "CRK Setup Management";
    begin
        rVersion := lSetupMgt.GetHighestCRKObjectVersion();
        rVersion := CopyStr(rVersion, StrPos(rVersion, '.') + 1);
        if StrPos(rVersion, ',') <> 0 then
            rVersion := CopyStr(rVersion, 1, StrPos(rVersion, ',') - 1);
    end;

    local procedure GetActualApplicationVersion() rVersion: Text
    var
        lSetup: Record "CRK Setup";
    begin
        if lSetup.Get() then;
        rVersion := lSetup.ActualApplicationVersion;
        if rVersion = '' then
            exit('0.0.0');

        rVersion := CopyStr(rVersion, StrPos(rVersion, '.') + 1);
        if StrPos(rVersion, ',') <> 0 then
            rVersion := CopyStr(rVersion, 1, StrPos(rVersion, ',') - 1);
    end;

    local procedure Version1LTVersion2(pVersion1: Text; pVersion2: Text) rIsLT: Boolean
    var
        lVersion1Major: Integer;
        lVersion1Minor: Integer;
        lVersion1Revision: Integer;
        lVersion2Major: Integer;
        lVersion2Minor: Integer;
        lVersion2Revision: Integer;
    begin
        rIsLT := false;

        SplitVersion(pVersion1, lVersion1Major, lVersion1Minor, lVersion1Revision);
        SplitVersion(pVersion2, lVersion2Major, lVersion2Minor, lVersion2Revision);

        if lVersion1Major < lVersion2Major then
            exit(true);
        if lVersion1Major = lVersion2Major then begin
            if lVersion1Minor < lVersion2Minor then
                exit(true);
            if lVersion1Minor = lVersion2Minor then
                if lVersion1Revision < lVersion2Revision then
                    exit(true);
        end;
    end;

    local procedure SplitVersion(pVersion: Text[10]; var pMajor: Integer; var pMinor: Integer; var pRevision: Integer)
    begin
        Evaluate(pMajor, CopyStr(pVersion, 1, StrPos(pVersion, '.') - 1));
        pVersion := CopyStr(pVersion, StrPos(pVersion, '.') + 1);
        Evaluate(pMinor, CopyStr(pVersion, 1, StrPos(pVersion, '.') - 1));
        pVersion := CopyStr(pVersion, StrPos(pVersion, '.') + 1);
        Evaluate(pRevision, pVersion);
    end;

    local procedure InsertAccountDocument(pDocumentDtoTemp: Record "CRK Part Account Line" temporary; pFromPostedAccount: Boolean)
    var
        lAccountDocument: Record "CRK Account Document";
    begin
        lAccountDocument."Account No." := pDocumentDtoTemp."Account No.";
        lAccountDocument."Part Account No." := pDocumentDtoTemp."Part Account No.";
        lAccountDocument."Part Account Line No." := pDocumentDtoTemp."Line No.";
        lAccountDocument."Document Line No." := pDocumentDtoTemp."Connected Line";
        lAccountDocument.FromPostedAccount := pFromPostedAccount;
        lAccountDocument.Comment := StrSubstNo(CopyDocsCommentTxt, Today());
        lAccountDocument.Document := pDocumentDtoTemp."Scan-Documents";
        lAccountDocument."Document Filename" := StrSubstNo('%1%2', pDocumentDtoTemp."Account No.", pDocumentDtoTemp."Extension Scan");
        lAccountDocument."Document Extension" := DelChr(pDocumentDtoTemp."Extension Scan", '=', '.');
        lAccountDocument.Insert(true);
    end;

    [Normal]
    local procedure CreateDimSetId(pCRKSplitting: Record "CRK Splitting") rDimSetId: Integer
    var
        lTempDimSetEntry: Record "Dimension Set Entry" temporary;
        lDimMgt: Codeunit DimensionManagement;
    begin
        GetGLSetup();

        if pCRKSplitting."Shortcut Dimension 1 Code" <> '' then begin
            lTempDimSetEntry.Validate("Dimension Code", GLSetupShortcutDimCode[1]);
            lTempDimSetEntry.Validate("Dimension Value Code", pCRKSplitting."Shortcut Dimension 1 Code");
            if lTempDimSetEntry.Insert() then;
        end;
        if pCRKSplitting."Shortcut Dimension 2 Code" <> '' then begin
            lTempDimSetEntry.Validate("Dimension Code", GLSetupShortcutDimCode[2]);
            lTempDimSetEntry.Validate("Dimension Value Code", pCRKSplitting."Shortcut Dimension 2 Code");
            if lTempDimSetEntry.Insert() then;
        end;
        if pCRKSplitting.Dimension3 <> '' then begin
            lTempDimSetEntry.Validate("Dimension Code", GLSetupShortcutDimCode[3]);
            lTempDimSetEntry.Validate("Dimension Value Code", pCRKSplitting.Dimension3);
            if lTempDimSetEntry.Insert() then;
        end;
        if pCRKSplitting.Dimension4 <> '' then begin
            lTempDimSetEntry.Validate("Dimension Code", GLSetupShortcutDimCode[4]);
            lTempDimSetEntry.Validate("Dimension Value Code", pCRKSplitting.Dimension4);
            if lTempDimSetEntry.Insert() then;
        end;
        if pCRKSplitting.Dimension5 <> '' then begin
            lTempDimSetEntry.Validate("Dimension Code", GLSetupShortcutDimCode[5]);
            lTempDimSetEntry.Validate("Dimension Value Code", pCRKSplitting.Dimension5);
            if lTempDimSetEntry.Insert() then;
        end;
        if pCRKSplitting.Dimension6 <> '' then begin
            lTempDimSetEntry.Validate("Dimension Code", GLSetupShortcutDimCode[6]);
            lTempDimSetEntry.Validate("Dimension Value Code", pCRKSplitting.Dimension6);
            if lTempDimSetEntry.Insert() then;
        end;
        if pCRKSplitting.Dimension7 <> '' then begin
            lTempDimSetEntry.Validate("Dimension Code", GLSetupShortcutDimCode[7]);
            lTempDimSetEntry.Validate("Dimension Value Code", pCRKSplitting.Dimension7);
            if lTempDimSetEntry.Insert() then;
        end;
        if pCRKSplitting.Dimension8 <> '' then begin
            lTempDimSetEntry.Validate("Dimension Code", GLSetupShortcutDimCode[8]);
            lTempDimSetEntry.Validate("Dimension Value Code", pCRKSplitting.Dimension8);
            if lTempDimSetEntry.Insert() then;
        end;

        rDimSetId := lDimMgt.GetDimensionSetID(lTempDimSetEntry);
    end;

    local procedure GetGLSetup()
    var
        GLSetup: Record "General Ledger Setup";
    begin
        GLSetup.Get;
        GLSetupShortcutDimCode[1] := GLSetup."Shortcut Dimension 1 Code";
        GLSetupShortcutDimCode[2] := GLSetup."Shortcut Dimension 2 Code";
        GLSetupShortcutDimCode[3] := GLSetup."Shortcut Dimension 3 Code";
        GLSetupShortcutDimCode[4] := GLSetup."Shortcut Dimension 4 Code";
        GLSetupShortcutDimCode[5] := GLSetup."Shortcut Dimension 5 Code";
        GLSetupShortcutDimCode[6] := GLSetup."Shortcut Dimension 6 Code";
        GLSetupShortcutDimCode[7] := GLSetup."Shortcut Dimension 7 Code";
        GLSetupShortcutDimCode[8] := GLSetup."Shortcut Dimension 8 Code";
    end;

    local procedure "-- Publisher"()
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnUpdatePermissions()
    begin
    end;

    local procedure "-- Public Functions"()
    begin
    end;

    [Scope('Internal')]
    procedure SetHideDialog(pHideDialog: Boolean)
    begin
        HideDialog := pHideDialog;
    end;
}

