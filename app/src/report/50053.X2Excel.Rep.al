report 50053 HISX2Excel
{
    ApplicationArea = All;
    Caption = 'X2Excel';
    ProcessingOnly = true;
    UsageCategory = None;
    UseRequestPage = true;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = sorting(Number) where(Number = const(1));

            trigger OnPreDataItem()
            var
                csvHandler: Codeunit HISX2ExcelCSVHandler;
                xmlHandler: Codeunit HISX2ExcelXMLHandler;
                ImportReportNo: Integer;
            begin
                RecIDCol := GetRecIDCol();
                if IsImport then begin
                    if not (ExMapHeader.Company in ['', CompanyName]) then
                        ExMapHeader.FieldError(Company);

                    Clear(TempExcelBuf);
                    TempExcelBuf.DeleteAll();
                    if ExMapHeader.CSV then begin
                        if ExMapHeader."View Formula" = '' then
                            csvHandler.ImportCSVToExcelBuffer(ExMapHeader, TempExcelBuf)
                        else
                            csvHandler.ImportCSVWithBlob(ExMapHeader, TempExcelBuf);
                    end else
                        if ExMapHeader.XML then begin
                            if not ExMapHeader."No Header Info" and (ExMapHeader."First Data Row" = 0) then
                                ExMapHeader."First Data Row" := 1;
                            xmlHandler.ImportXMLToExcelBuffer(ExMapHeader, TempExcelBuf);
                        end else
                            ImportExcelFileToExcelBuffer();
                    if ExMapHeader."Debug Mode" then
                        if not ShowExcelBufferPreview() then begin
                            TempExcelBuf.CloseBook();
                            CurrReport.Break();
                        end;
                    if not ExMapHeader."Import Only" then begin
                        if not ExMapHeader."No Header Info" then begin
                            TempExcelBuf.Get(1, 2);
                            Evaluate(ImportReportNo, TempExcelBuf."Cell Value as Text");
                            if ImportReportNo <> ReportNo then
                                Error(WrongFileErr, ImportReportNo, ReportNo);
                        end;

                        PerformFieldImport();
                    end else
                        PerformFullImport();
                    TempExcelBuf.CloseBook();
                end else begin
                    if ExMapHeader."No Header Info" then
                        Row := 1
                    else
                        Row := 6;
                    NextColumn := 1;
                    SetHeadlines();
                    if ((StrPos(ExMapHeader."View Formula", '%1') <> 0) and (ParameterValue = '')) then
                        Error('Bitte Parameterwert angeben');
                    if ((StrPos(ExMapHeader."View Formula", '%2') <> 0) and (ParameterValue2 = '')) then
                        Error('Bitte Parameterwert 2 angeben');
                    if ((StrPos(ExMapHeader."View Formula", '%6') <> 0) and (DateFilterText = '')) then
                        Error('Bitte Datumsfilter angeben');
                    PeriodFilterText := GetPeriodFilterText();
                end;
            end;

            trigger OnAfterGetRecord()
            var
                RecRef: RecordRef;
                FieldRef: array[7] of FieldRef;
                BookExists: Boolean;
                f: Dialog;
                MainRow: Integer;
                SubStrTxt: Label '''';
                FieldRefText: array[7] of Text[50];
                KeyValue1CurrentRec, KeyValue1OldRec, KeyValueForNewSheet : Text[50];
            begin
                if not IsImport then begin
                    GlobalLanguage(1033);

                    RecRef.Open(ExMapHeader."Main Table No.");
                    if CompName <> '' then
                        RecRef.ChangeCompany(CompName);
                    //MESSAGE(STRSUBSTNO(ExMapHeader."View Formula",ParameterValue,'','','','',DateFilterText,PeriodFilterText));
                    if OverrideViewText <> '' then
                        RecRef.SetView(MergeViewFormulas(StrSubstNo(ExMapHeader."View Formula", ParameterValue, ParameterValue2, '', '', '', DateFilterText, PeriodFilterText), OverrideViewText))
                    else
                        RecRef.SetView(StrSubstNo(ExMapHeader."View Formula", ParameterValue, ParameterValue2, '', '', '', DateFilterText, PeriodFilterText));
                    if ExMapHeader."Key Index" <> 0 then
                        RecRef.CurrentKeyIndex(ExMapHeader."Key Index");
                    GlobalLanguage(1031);
                    if RecRef.FindSet() then begin
                        /*
                                                GlobalLanguage(1033);
                                                if ExMapHeader."Main Field No." <> 0 then begin
                                                    FieldRef1 := RecRef.Field(ExMapHeader."Main Field No.");
                                                    FieldRefText1 := Format(FieldRef1.Value);
                                                end;
                                                if ExMapHeader."Main Field 2 No." <> 0 then begin
                                                    FieldRef2 := RecRef.Field(ExMapHeader."Main Field 2 No.");
                                                    FieldRefText2 := Format(FieldRef2.Value);
                                                end;
                                                if ExMapHeader."Main Field 3 No." <> 0 then begin
                                                    FieldRef3 := RecRef.Field(ExMapHeader."Main Field 3 No.");
                                                    FieldRefText3 := Format(FieldRef3.Value);
                                                end;
                                                if ExMapHeader."Main Field 4 No." <> 0 then begin
                                                    FieldRef4 := RecRef.Field(ExMapHeader."Main Field 4 No.");
                                                    FieldRefText4 := Format(FieldRef4.Value);
                                                end;
                                                if ExMapHeader."Main Field 5 No." <> 0 then begin
                                                    FieldRef5 := RecRef.Field(ExMapHeader."Main Field 5 No.");
                                                    FieldRefText5 := Format(FieldRef5.Value);
                                                end;
                                                if ExMapHeader."Main Field 6 No." <> 0 then begin
                                                    FieldRef6 := RecRef.Field(ExMapHeader."Main Field 6 No.");
                                                    FieldRefText6 := Format(FieldRef6.Value);
                                                end;
                                                if ExMapHeader."Main Field 7 No." <> 0 then begin
                                                    FieldRef7 := RecRef.Field(ExMapHeader."Main Field 7 No.");
                                                    FieldRefText7 := Format(FieldRef7.Value);
                                                end;
                                                GlobalLanguage(1031);
                                                if ExMapHeader."New Tab Main Field Ref." <> 0 then begin
                                                    if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field No." then
                                                        CurrFieldRefTextOld := FieldRefText1;
                                                    if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 2 No." then
                                                        CurrFieldRefTextOld := FieldRefText2;
                                                    if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 3 No." then
                                                        CurrFieldRefTextOld := FieldRefText3;
                                                    if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 4 No." then
                                                        CurrFieldRefTextOld := FieldRefText4;
                                                    if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 5 No." then
                                                        CurrFieldRefTextOld := FieldRefText5;
                                                    if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 6 No." then
                                                        CurrFieldRefTextOld := FieldRefText6;
                                                    if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 7 No." then
                                                        CurrFieldRefTextOld := FieldRefText7;
                                                    CurrFieldRefText1 := CurrFieldRefTextOld;
                                                end else begin
                                                    CurrFieldRefText1 := FieldRefText1;
                                                    CurrFieldRefTextOld := FieldRefText1;
                                                end;
                        */

                        GlobalLanguage(1033);
                        if ExMapHeader."Main Field No." <> 0 then begin
                            FieldRef[1] := RecRef.Field(ExMapHeader."Main Field No.");
                            FieldRefText[1] := Format(FieldRef[1].Value);
                            KeyValue1CurrentRec := FieldRefText[1];
                            KeyValue1OldRec := FieldRefText[1];
                        end;
                        GlobalLanguage(1031);
                        f.Open('Daten werden exportiert: Zeile #######1# Spalte #######2#');

                        if not ExMapHeader."No Header Info" then begin
                            InsertHeader();
                            Row := 6;
                        end else
                            Row := 1;

                        repeat
                            Row += 1;
                            MainRow := Row;
                            NextColumn := 1;
                            GlobalLanguage(1033);
                            if ExMapHeader."Main Field No." <> 0 then begin
                                FieldRef[1] := RecRef.Field(ExMapHeader."Main Field No.");
                                FieldRefText[1] := Format(FieldRef[1].Value);
                                if Format(FieldRef[1].Type) in ['Integer', 'Decimal'] then begin
                                    if (FieldRefText[1] = '') then
                                        FieldRefText[1] := '0';
                                end else
                                    if StrPos(FieldRefText[1], SubStrTxt) <> 0 then
                                        FieldRefText[1] := DelChr(FieldRefText[1], '<', SubStrTxt);
                            end;
                            if ExMapHeader."Main Field 2 No." <> 0 then begin
                                FieldRef[2] := RecRef.Field(ExMapHeader."Main Field 2 No.");
                                FieldRefText[2] := Format(FieldRef[2].Value);
                                if Format(FieldRef[2].Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText[2] = '') then
                                        FieldRefText[2] := '0';
                            end;
                            if ExMapHeader."Main Field 3 No." <> 0 then begin
                                FieldRef[3] := RecRef.Field(ExMapHeader."Main Field 3 No.");
                                FieldRefText[3] := Format(FieldRef[3].Value);
                                if Format(FieldRef[3].Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText[3] = '') then
                                        FieldRefText[3] := '0';
                            end;
                            if ExMapHeader."Main Field 4 No." <> 0 then begin
                                FieldRef[4] := RecRef.Field(ExMapHeader."Main Field 4 No.");
                                FieldRefText[4] := Format(FieldRef[4].Value);
                                if Format(FieldRef[4].Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText[4] = '') then
                                        FieldRefText[4] := '0';
                            end;
                            if ExMapHeader."Main Field 5 No." <> 0 then begin
                                FieldRef[5] := RecRef.Field(ExMapHeader."Main Field 5 No.");
                                FieldRefText[5] := Format(FieldRef[5].Value);
                                if Format(FieldRef[5].Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText[5] = '') then
                                        FieldRefText[5] := '0';
                            end;
                            if ExMapHeader."Main Field 6 No." <> 0 then begin
                                FieldRef[6] := RecRef.Field(ExMapHeader."Main Field 6 No.");
                                FieldRefText[6] := Format(FieldRef[6].Value);
                                if Format(FieldRef[6].Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText[6] = '') then
                                        FieldRefText[6] := '0';
                            end;
                            if ExMapHeader."Main Field 7 No." <> 0 then begin
                                FieldRef[7] := RecRef.Field(ExMapHeader."Main Field 7 No.");
                                FieldRefText[7] := Format(FieldRef[7].Value);
                                if Format(FieldRef[7].Type) in ['Integer', 'Decimal'] then
                                    if (FieldRefText[7] = '') then
                                        FieldRefText[7] := '0';
                            end;
                            GlobalLanguage(1031);
                            KeyValue1CurrentRec := FieldRefText[1];
                            if ExMapHeader."New Tab Main Field Ref." <> 0 then begin
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field No." then
                                    KeyValueForNewSheet := FieldRefText[1];
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 2 No." then
                                    KeyValueForNewSheet := FieldRefText[2];
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 3 No." then
                                    KeyValueForNewSheet := FieldRefText[3];
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 4 No." then
                                    KeyValueForNewSheet := FieldRefText[4];
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 5 No." then
                                    KeyValueForNewSheet := FieldRefText[5];
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 6 No." then
                                    KeyValueForNewSheet := FieldRefText[6];
                                if ExMapHeader."New Tab Main Field Ref." = ExMapHeader."Main Field 7 No." then
                                    KeyValueForNewSheet := FieldRefText[7];
                            end else
                                KeyValueForNewSheet := FieldRefText[1];

                            if ExMapHeader."New Tab per Record" then
                                if KeyValue1CurrentRec <> KeyValue1OldRec then begin
                                    if not BookExists then begin
                                        TempExcelBuf.CreateNewBook(KeyValue1OldRec);
                                        BookExists := true;
                                    end;
                                    AddTotals();
                                    TempExcelBuf.WriteSheet(KeyValueForNewSheet, CompName, UserId);
                                    TempExcelBuf.SelectOrAddSheet(KeyValue1CurrentRec);
                                    KeyValue1OldRec := KeyValue1CurrentRec;
                                    TempExcelBuf.DeleteAll();
                                    Row := 6;
                                    InsertHeader();
                                    IsHeadline := true;
                                    EnterCellMapped(Row, NextColumn, FieldRefText);
                                    IsHeadline := false;
                                    Row += 1;
                                    MainRow := Row;
                                end;
                if not ExMapHeader.XML then
                                EnterCellMapped(Row, NextColumn, FieldRefText);
                            WriteKeys(Row, RecRef.RecordId);
                            f.Update(1, Row);
                            f.Update(2, NextColumn);
                            if (ExMapHeader."Detail Table No." <> 0) and (not ExMapHeader.XML) then begin
                                Row += 1;
                                if InsertMappedDetails(NextColumn, Row, false, FieldRefText, ExMapHeader."Detail Table No.", MainRow) then
                                    Row += 1;
                            end;
                        until RecRef.Next() = 0;
                        AddTotals();
                        if not BookExists then
                            TempExcelBuf.CreateNewBook(ExMapHeader.Description);
                        //if ExMapHeader."New Tab per Record" then
                        //    TempExcelBuf.SelectOrAddSheet(CurrFieldRefText1);
                        //else
                        //    TempExcelBuf.SelectOrAddSheet(ExMapHeader.Description);

                        f.Close();
                    end else
                        Error(NoRecFoundInFilterErr, RecRef.GetFilters);
                end;
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Parameters)
                {
                    Caption = 'Parameters';
                    Visible = true;
                    field("Parameter Value"; ParameterValue)
                    {
                        ApplicationArea = All;
                        Caption = 'Parameter Value';
                        CaptionClass = '1,5,,' + ParameterValueCaption;
                        Visible = bShowParameter;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            RecRef: RecordRef;
                            FldRef: FieldRef;
                            VarRecRef: Variant;
                        begin
                            RecRef.Open(ExMapHeader."Main Table No.");
                            VarRecRef := RecRef;

                            if Page.RunModal(0, VarRecRef) = Action::LookupOK then begin
                                GlobalLanguage(1033);
                                RecRef := VarRecRef;
                                FldRef := RecRef.Field(ExMapHeader."Parameter Field No.");
                                ParameterValue := Format(FldRef.Value);
                                GlobalLanguage(1031);
                            end;
                        end;
                    }
                    field("Parameter Value 2"; ParameterValue2)
                    {
                        ApplicationArea = All;
                        Caption = 'Parameter Value 2';
                        CaptionClass = '1,5,,' + ParameterValueCaption2;
                        Visible = bShowParameter;

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            RecRef: RecordRef;
                            FldRef: FieldRef;
                            VarRecRef: Variant;
                        begin
                            RecRef.Open(ExMapHeader."Main Table No.");
                            VarRecRef := RecRef;

                            if Page.RunModal(0, VarRecRef) = Action::LookupOK then begin
                                GlobalLanguage(1033);
                                RecRef := VarRecRef;
                                FldRef := RecRef.Field(ExMapHeader."Parameter Field No. 2");
                                ParameterValue2 := Format(FldRef.Value);
                                GlobalLanguage(1031);
                            end;
                        end;
                    }
                    field("Date Filter Text"; DateFilterText)
                    {
                        ApplicationArea = All;
                        Caption = 'Date Filter Text';
                        CaptionClass = '1,5,,' + DateFilterValueCaption;
                        Visible = bShowDateFilter;
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            bShowDateFilter := true;
            bShowParameter := false;
            //IF ExMapHeader."Date Filter Field No." <> 0 THEN
            //  bShowDateFilter := TRUE;
            DateFilterValueCaption := DateFilterTxt;
            if ExMapHeader."Parameter Field No." <> 0 then
                bShowParameter := true;
        end;
    }

    labels { }

    trigger OnPostReport()
    var
        csvHandler: Codeunit HISX2ExcelCSVHandler;
        xmlHandler: Codeunit HISX2ExcelXMLHandler;
    begin
        if not IsImport then begin
            if ExMapHeader."Debug Mode" then
                if not ShowExcelBufferPreview() then
                    exit;
            if ExMapHeader.CSV then
                csvHandler.ExportCSVFromExcelBuffer(ExMapHeader, TempExcelBuf)
            else
                if ExMapHeader.XML then
                    xmlHandler.ExportXMLFromExcelBuffer(ExMapHeader, TempExcelBuf, ParameterValue, ParameterValue2)
                else begin
                    CreateAndFillExcelBuffer(TempExcelBuf);
                    DownloadAndOpenExcel(TempExcelBuf);
                end;
        end else
            if ExMapHeader."Post-Processing Codeunit" <> 0 then
                Codeunit.Run(ExMapHeader."Post-Processing Codeunit");
    end;

    trigger OnPreReport()
    begin
        if ExMapHeader."Pre-Processing Codeunit" <> 0 then
            Codeunit.Run(ExMapHeader."Pre-Processing Codeunit");
        CompName := CompanyName;
        if ExMapHeader.Company <> '' then
            if CompName <> ExMapHeader.Company then
                if not Confirm('Achtung, es werden Daten eines anderen Mandanten exportiert: %1', false, ExMapHeader.Company) then
                    CurrReport.Break()
                else
                    CompName := ExMapHeader.Company;
    end;

    var
        TempExcelBuf: Record "Excel Buffer" temporary;
        ExMapHeader: Record "HISExcel Mapping Header";
        bShowDateFilter, bShowParameter, IsHeadline, IsImport : Boolean;
        iCounter, jCounter, NextColumn, NextLineNo, NoOfChangedFields, NoOfDeletedrecords, RecIDCol, ReportNo, Row : Integer;
        ChabgedValuesMsg: Label '%1 imported Values changed.';
        DateFilterTxt: Label 'Date Filter';
        ImpReferenceErr: Label 'Import Reference Error: There are multiple records found in view %1 of Table %2';
        IntFormatTxt: Label '#0';
        NoRecFoundInFilterErr: Label 'No records found in Filter %1';
        NumFormatTxt: Label '#,##0.00';
        WrongFileErr: Label 'The File you want to import is assigned to Report %1. It is not possible to import with Report %2';
        CompName: Text;
        FieldClass, PeriodFilterText : Text[30];
        DateFilterText, DateFilterValueCaption, ParameterValue, ParameterValue2, ParameterValueCaption, ParameterValueCaption2 : Text[100];
        OverrideViewText: Text;

    procedure SetMainTable(pTableNo: Integer; pFieldNo: Integer; pReportNo: Integer; pImport: Boolean; pParameter: Text[100]; pParameterCaption: Text[100]; pParameter2: Text[100]; pParameterCaption2: Text[100])
    begin
        ExMapHeader.Get(pReportNo);
        ExMapHeader.CalcFields("Parameter Field Name", "Parameter Field Name 2", "Date Filter Field Name");
        ReportNo := pReportNo;
        IsImport := pImport;
        ParameterValue := pParameter;
        ParameterValueCaption := ExMapHeader."Parameter Field Name";
        ParameterValue2 := pParameter2;
        ParameterValueCaption2 := ExMapHeader."Parameter Field Name 2";
        DateFilterText := ExMapHeader."Date Filter";
        DateFilterValueCaption := ExMapHeader."Date Filter Field Name";
        if (IsImport) and (ExMapHeader."Parameter Field No." = 0) then
            CurrReport.UseRequestPage(false);
    end;

    procedure SetViewFromRecord(pReportNo: Integer; var pRecRef: RecordRef)
    var
        TableMismatchErr: Label 'The table of the passed record (%1) does not match the main table of mapping %2 (%3).';
    begin
        ExMapHeader.Get(pReportNo);
        if pRecRef.Number <> ExMapHeader."Main Table No." then
            Error(TableMismatchErr, pRecRef.Number, pReportNo, ExMapHeader."Main Table No.");
        // Store only the dynamic filter from the record; merge happens later in OnAfterGetRecord
        // after RequestPage parameters (DateFilter, ParameterValue etc.) have been filled by the user
        OverrideViewText := pRecRef.GetView(false);
    end;

    local procedure MergeViewFormulas(pStaticView: Text; pDynamicView: Text): Text
    var
        StaticWhere, DynamicWhere, StaticSorting, MergedWhere : Text;
        WherePos: Integer;
    begin
        // Extract SORTING from static view (keep intentional sort order)
        StaticSorting := '';
        if StrPos(pStaticView, 'SORTING(') <> 0 then begin
            WherePos := StrPos(pStaticView, ') WHERE(');
            if WherePos <> 0 then
                StaticSorting := CopyStr(pStaticView, 1, WherePos + 1)
            else
                StaticSorting := pStaticView;
        end;

        // Extract WHERE content from static view
        StaticWhere := '';
        WherePos := StrPos(pStaticView, 'WHERE(');
        if WherePos <> 0 then
            StaticWhere := CopyStr(pStaticView, WherePos + 6, StrLen(pStaticView) - WherePos - 6);

        // Extract WHERE content from dynamic view (GetView result)
        DynamicWhere := '';
        WherePos := StrPos(pDynamicView, 'WHERE(');
        if WherePos <> 0 then
            DynamicWhere := CopyStr(pDynamicView, WherePos + 6, StrLen(pDynamicView) - WherePos - 6);

        // Merge both WHERE parts
        if (StaticWhere = '') and (DynamicWhere = '') then
            exit(pStaticView);

        if StaticWhere = '' then
            MergedWhere := DynamicWhere
        else
            if DynamicWhere = '' then
                MergedWhere := StaticWhere
            else
                MergedWhere := StaticWhere + ',' + DynamicWhere;

        if StaticSorting <> '' then
            exit(StaticSorting + ' WHERE(' + MergedWhere + ')')
        else
            exit('WHERE(' + MergedWhere + ')');
    end;

    local procedure AddTotals()
    var
        ExMaplocal: Record "HISExcel Mapping";
        SumColID: Integer;
        SumLbl: Label 'SUM(%1%2:%3%4)';
    begin
        Row += 1;
        ExMaplocal.SetRange("Report No.", ExMapHeader."Nr.");
        ExMaplocal.SetRange("Add Totals", true);
        ExMaplocal.SetFilter("Source Table No.", '<>%1', ExMapHeader."Detail Table No.");
        if ExMaplocal.FindSet() then
            repeat
                SumColID := ExMaplocal.Position;
                EnterFormula(Row, SumColID, CopyStr(StrSubstNo(SumLbl, GetxColID(SumColID), 2, GetxColID(SumColID), Row - 1), 1, 250), false, true, NumFormatTxt);
            until ExMaplocal.Next() = 0;
    end;

    local procedure AssignKeyValuesToRecRef(var pRecRef: RecordRef; pCurrRow: Integer): Boolean
    var
        ExMap: Record "HISExcel Mapping";
        NoSeries: Codeunit "No. Series";
        lRecRef: RecordRef;
        FieldRef: FieldRef;
        KeyValues: array[7] of Code[20];
        DateValue: Date;
        OldDateValue: Date;
        lDec: Decimal;
        lOldDec: Decimal;
        lGuid: Guid;
        k: Integer;
        KeyNo: Integer;
        lInt: Integer;
        lOldInt: Integer;
        OptionPos: Integer;
        FieldType: Text[30];
        CurrValueText: Text[250];
        lNewTxt: Text[250];
        lOldTxt: Text[250];
        OptionString: Text[250];
        OptionValue: Text[250];
        ValueVariant: Variant;
    begin
        ExMap.SetCurrentKey("Import Order");
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        //ExMap.SETRANGE("Field Type",ExMap."Field Type"::Export);
        //ExMap.SETRANGE("Destination Field No.",0);
        KeyNo := 1;
        if ExMap.FindSet() then
            repeat
                CurrValueText := '';
                if (ExMap."Source Field No." = ExMapHeader."Main Field No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 2 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 3 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 4 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 5 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 6 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 7 No.") then begin
                    FieldRef := pRecRef.Field(ExMap."Source Field No.");
                    FieldType := Format(FieldRef.Type);
                    if ExMap."Field Type" = ExMap."Field Type"::Export then begin
                        if FieldType <> 'Integer' then begin
                            if ExMap."Import No. Series Code" <> '' then
                                CurrValueText := NoSeries.GetNextNo(ExMap."Import No. Series Code", WorkDate())
                            else
                                if ExMap.Formula <> '' then begin
                                    case CopyStr(ExMap.Formula, 1, 2) of
                                        '%1':
                                            CurrValueText := ParameterValue;
                                        '%2':
                                            CurrValueText := ParameterValue2;
                                        '%6':
                                            begin
                                                CurrValueText := DateFilterText;
                                                if CurrValueText = '' then
                                                    CurrValueText := ExMapHeader."Date Filter";
                                            end;
                                        else
                                            CurrValueText := ExMap.Formula;
                                    end;
                                    if ExMap.Formula = 'WORKDATE' then
                                        CurrValueText := Format(WorkDate());
                                    if ExMap.Formula = 'TODAY' then
                                        CurrValueText := Format(Today);
                                end else begin
                                    TempExcelBuf.Reset();
                                    TempExcelBuf.SetRange("Row No.", pCurrRow);
                                    TempExcelBuf.SetRange("Column No.", ExMap.Position);
                                    if TempExcelBuf.FindFirst() then
                                        CurrValueText := TempExcelBuf."Cell Value as Text";
                                end;
                        end else begin
                            lRecRef := pRecRef;
                            if KeyValues[KeyNo] = '' then
                                KeyValues[KeyNo] := '0';
                            if KeyValues[1] <> '' then
                                lRecRef.SetView(StrSubstNo(ExMap."View Formula", KeyValues[1], KeyValues[2], KeyValues[3], KeyValues[4], KeyValues[5], KeyValues[6], KeyValues[7]));
                            if ExMap.Formula = '' then
                                CurrValueText := GetNextLineNo('10000', lRecRef, FieldRef)
                            else
                                if ExMap.Formula[1] = '#' then
#pragma warning disable AA0139
                                    CurrValueText := CopyStr(ExMap.Formula, 2, StrLen(ExMap.Formula) - 1)
                                else
                                    CurrValueText := GetNextLineNo(ExMap.Formula, lRecRef, FieldRef);
#pragma warning restore
                        end;
                    end else
                        if ExMap."Field Type" = ExMap."Field Type"::Input then begin
                            TempExcelBuf.Reset();
                            TempExcelBuf.SetRange("Row No.", pCurrRow);
                            TempExcelBuf.SetRange("Column No.", ExMap.Position);
                            if TempExcelBuf.FindFirst() then
                                CurrValueText := TempExcelBuf."Cell Value as Text";
                        end;
                    if (CurrValueText = '') and (ExMap."Skip Record when empty") then
                        exit(true);
                    // Write CurrentCellValue to Destination
                    if CurrValueText <> '' then begin
                        FieldRef := pRecRef.Field(ExMap."Source Field No.");
                        FieldType := Format(FieldRef.Type);
                        case FieldType of
                            'Date':
                                begin
                                    ValueVariant := CurrValueText;
                                    Evaluate(DateValue, CurrValueText);
                                    ValueVariant := FieldRef.Value;
                                    OldDateValue := ValueVariant;
                                    if DateValue <> OldDateValue then begin
                                        if ExMap.Validation then
                                            FieldRef.Validate(DateValue)
                                        else
                                            FieldRef.Value := DateValue;
                                        NoOfChangedFields += 1;
                                    end;
                                end;
                            'Integer':
                                begin
                                    Evaluate(lInt, CurrValueText);
                                    ValueVariant := FieldRef.Value;
                                    lOldInt := ValueVariant;
                                    if ExMap."Change Sign" then
                                        lInt := lInt * (-1);

                                    if ExMap."Correction Factor" <> 0 then
                                        lInt := lInt * ExMap."Correction Factor";

                                    if lInt <> lOldInt then begin
                                        if ExMap.Validation then
                                            FieldRef.Validate(lInt)
                                        else
                                            FieldRef.Value := lInt;
                                        NoOfChangedFields += 1;
                                    end;
                                end;
                            'Decimal':
                                begin
                                    Evaluate(lDec, CurrValueText);
                                    ValueVariant := FieldRef.Value;
                                    lOldDec := ValueVariant;
                                    if ExMap."Change Sign" then
                                        lDec := lDec * (-1);

                                    if ExMap."Correction Factor" <> 0 then
                                        lDec := lDec * ExMap."Correction Factor";

                                    if lDec <> lOldDec then begin
                                        if ExMap.Validation then
                                            FieldRef.Validate(lDec)
                                        else
                                            FieldRef.Value := lDec;
                                        NoOfChangedFields += 1;
                                    end;
                                end;
                            'Option':
                                begin
                                    ValueVariant := FieldRef.Value;
                                    //EVALUATE(lOldTxt,ValueVariant);
                                    lOldTxt := Format(ValueVariant);
#pragma warning disable AA0139
                                    OptionString := FieldRef.OptionCaption;
#pragma warning restore
                                    Evaluate(lNewTxt, TempExcelBuf."Cell Value as Text");
                                    if StrPos(OptionString, lNewTxt) <> 0 then begin
                                        jCounter := 1;
                                        for k := 1 to StrLen(OptionString) do
                                            if OptionString[k] = ',' then
                                                jCounter += 1;
                                        for k := 1 to jCounter do begin
#pragma warning disable AA0139
                                            OptionValue := SelectStr(k, OptionString);
#pragma warning restore
                                            if OptionValue = lNewTxt then
                                                OptionPos := k;
                                        end;
                                        if lOldTxt <> lNewTxt then begin
                                            if ExMap.Validation then
                                                FieldRef.Validate(OptionPos - 1)
                                            else
                                                FieldRef.Value := OptionPos - 1;
                                            NoOfChangedFields += 1;
                                        end;
                                    end;
                                end;
                            'GUID':
                                begin
                                    Evaluate(lGuid, CurrValueText);
                                    if ExMap.Validation then
                                        FieldRef.Validate(lGuid)
                                    else
                                        FieldRef.Value := lGuid;
                                    NoOfChangedFields += 1;
                                end;
                            else begin
                                if StrLen(CurrValueText) > FieldRef.Length then
                                    CurrValueText := CopyStr(CurrValueText, 1, FieldRef.Length);

                                if ExMap.Validation then
                                    FieldRef.Validate(CurrValueText)
                                else
                                    FieldRef.Value := Format(CurrValueText);
                                NoOfChangedFields += 1;
#pragma warning disable AA0139
                                KeyValues[KeyNo] := CurrValueText;
#pragma warning restore AA0139
                                //END;
                            end;
                        end;//CASE
                        KeyNo += 1;
                    end;
                end;
            until ExMap.Next() = 0;
        exit(false);
    end;

    local procedure ConvertDate(pExMap: Record "HISExcel Mapping"; pTextValue: Text[250]) NewDate: Date
    var
        IntDay: Integer;
        IntMonth: Integer;
        IntYear: Integer;
    begin
        if pTextValue = '' then
            NewDate := Today
        else begin
            if StrPos(pExMap.Formula, 'DD') <> 0 then
                Evaluate(IntDay, CopyStr(pTextValue, StrPos(pExMap.Formula, 'DD'), 2))
            else
                IntDay := Date2DMY(Today, 1);
            if StrPos(pExMap.Formula, 'MM') <> 0 then
                Evaluate(IntMonth, CopyStr(pTextValue, StrPos(pExMap.Formula, 'MM'), 2))
            else
                IntMonth := Date2DMY(Today, 2);
            if StrPos(pExMap.Formula, 'YY') <> 0 then
                Evaluate(IntYear, CopyStr(pTextValue, StrPos(pExMap.Formula, 'YY'), 2))
            else
                IntYear := Date2DMY(Today, 3);
            if StrPos(pExMap.Formula, 'YYYY') <> 0 then
                Evaluate(IntYear, CopyStr(pTextValue, StrPos(pExMap.Formula, 'YYYY'), 4))
            else
                IntYear := Date2DMY(Today, 3);

            NewDate := DMY2Date(IntDay, IntMonth, IntYear);
        end;
    end;

    local procedure CreateAndFillExcelBuffer(var TempExcelBufPar: Record "Excel Buffer" temporary)
    begin
#pragma warning disable AA0139
        //TempExcelBufPar.CreateNewBook(SheetNameTxt);
#pragma warning restore
        TempExcelBufPar.WriteSheet(ExMapHeader.Description, CompanyName(), UserId());
        TempExcelBufPar.CloseBook();
    end;

    local procedure DownloadAndOpenExcel(var TempExcelBufPar: Record "Excel Buffer" temporary)
    begin
        TempExcelBufPar.SetFriendlyFilename(ExMapHeader.Description);
        TempExcelBufPar.OpenExcel();
    end;

    local procedure EnterCell(RowNo: Integer; var ColumnNo: Integer; CellValue: Text[250]; Bold: Boolean; Itallic: Boolean; UnderLine: Boolean; CellType: Option Number,Text,Date,Time; NumberFormat: Text[30])
    begin

        TempExcelBuf.Init();
        TempExcelBuf.Validate("Row No.", RowNo);
        TempExcelBuf.Validate("Column No.", ColumnNo);
        TempExcelBuf."Cell Value as Text" := CellValue;
        TempExcelBuf.Formula := '';
        TempExcelBuf.Bold := Bold;
        TempExcelBuf.Underline := UnderLine;
        TempExcelBuf.Italic := Itallic;
        if CellType = CellType::Number then
            TempExcelBuf.NumberFormat := NumberFormat;
        TempExcelBuf."Cell Type" := CellType;
        TempExcelBuf.Insert();
        ColumnNo += 1;
    end;

    local procedure EnterCellMapped(RowNo: Integer; var ColumnNo: Integer; pKey: array[7] of Text[250])
    begin
        if IsHeadline then
            InsertMappedField(ColumnNo, RowNo, true, pKey)
        else
            InsertMappedField(ColumnNo, RowNo, false, pKey);
    end;

    local procedure EnterFormula(RowNo: Integer; var ColumnNo: Integer; CellValue: Text[250]; Bold: Boolean; UnderLine: Boolean; NumberFormat: Text[30])
    begin
        TempExcelBuf.Init();
        TempExcelBuf.Validate("Row No.", RowNo);
        TempExcelBuf.Validate("Column No.", ColumnNo);
        TempExcelBuf."Cell Value as Text" := '';
        TempExcelBuf.Formula := CellValue; // is converted to formula later.
        TempExcelBuf.Bold := Bold;
        TempExcelBuf.Underline := UnderLine;
        TempExcelBuf.NumberFormat := NumberFormat;
        TempExcelBuf.Insert();
        ColumnNo += 1;
    end;

    local procedure ExtractColID(pFormula: Text[20]) pColID: Text[10]
    begin
#pragma warning disable AA0139
        if StrPos(pFormula, '/') <> 0 then begin
            pFormula := CopyStr(pFormula, 1, StrPos(pFormula, '/') - 1);
            pFormula := DelChr(pFormula, '<', '/');
        end;
        pFormula := CopyStr(pFormula, 2, StrLen(pFormula) - 1);
        pColID := CopyStr(pFormula, 1, StrPos(pFormula, '$') - 1);
    end;
#pragma warning Restore

    local procedure ExtractRowID(pFormula: Text[20]) pRowID: Text[10]
    begin
        if StrPos(pFormula, '/') <> 0 then begin
#pragma warning disable AA0139
            pFormula := CopyStr(pFormula, 1, StrPos(pFormula, '/') - 1);
            pFormula := DelChr(pFormula, '<', '/');
        end;
        pFormula := CopyStr(pFormula, 2, StrLen(pFormula) - 1);
        pRowID := CopyStr(pFormula,
                          StrPos(pFormula, '$') + 1,
                          StrLen(pFormula) - StrPos(pFormula, '$'));
#pragma warning restore
    end;

    local procedure GetKeysForRefRec(var pKeys: array[7] of Text[250]; var pExMap: Record "HISExcel Mapping") RefRecFound: Boolean
    var
        pRefExMap: Record "HISExcel Mapping";
        RefRecRef: RecordRef;
        RefFieldRef: FieldRef;
        /*
        RefFieldRef1: FieldRef;
        RefFieldRef2: FieldRef;
        RefFieldRef3: FieldRef;
        RefFieldRef4: FieldRef;
        RefFieldRef5: FieldRef;
        RefFieldRef6: FieldRef;
        RefFieldRef7: FieldRef;
        */
        i: Integer;
    begin
        GlobalLanguage(1033);
        if pExMap."Related to Position" <> 0 then begin

            pRefExMap.Get(ExMapHeader."Nr.", pExMap."Related to Position");
            if pRefExMap."Related to Position" <> 0 then
                RefRecFound := GetKeysForRefRec(pKeys, pRefExMap);
            if RefRecFound then
                exit(RefRecFound);
            RefRecRef.Open(pRefExMap."Source Table No.");
            if CompName <> '' then
                RefRecRef.ChangeCompany(CompName);
            RefRecRef.SetView(StrSubstNo(pRefExMap."View Formula", pKeys[1], pKeys[2], pKeys[3], pKeys[4], pKeys[5], pKeys[6], pKeys[7], DateFilterText, PeriodFilterText));
            if not RefRecRef.IsEmpty then begin
                if pRefExMap."Find last Record" then
                    RefRecRef.FindLast()
                else
                    RefRecRef.FindFirst();
                for i := 1 to ArrayLen(pKeys) do
                    pKeys[i] := '';
                /*
                                    RefFieldRef1 := RefRecRef.Field(pExMap."Related to Field No.");
                                    pKeys[1] := Format(RefFieldRef1.Value);
                                    if pExMap."Related to Field No. 2" <> 0 then begin
                                        RefFieldRef2 := RefRecRef.Field(pExMap."Related to Field No. 2");
                                        pKeys[2] := Format(RefFieldRef2.Value);
                                    end;
                                    if pExMap."Related to Field No. 3" <> 0 then begin
                                        RefFieldRef3 := RefRecRef.Field(pExMap."Related to Field No. 3");
                                        pKeys[3] := Format(RefFieldRef3.Value);
                                    end;
                                    if pExMap."Related to Field No. 4" <> 0 then begin
                                        RefFieldRef4 := RefRecRef.Field(pExMap."Related to Field No. 4");
                                        pKeys[4] := Format(RefFieldRef4.Value);
                                    end;
                                    if pExMap."Related to Field No. 5" <> 0 then begin
                                        RefFieldRef5 := RefRecRef.Field(pExMap."Related to Field No. 5");
                                        pKeys[5] := Format(RefFieldRef5.Value);
                                    end;
                                    if pExMap."Related to Field No. 6" <> 0 then begin
                                        RefFieldRef6 := RefRecRef.Field(pExMap."Related to Field No. 6");
                                        pKeys[6] := Format(RefFieldRef6.Value);
                                    end;
                                    if pExMap."Related to Field No. 7" <> 0 then begin
                                        RefFieldRef7 := RefRecRef.Field(pExMap."Related to Field No. 7");
                                        pKeys[7] := Format(RefFieldRef7.Value);
                                    end;
                */
                for i := 1 to 7 do
                    if (i = 1) or (FieldNoByIndex(pExMap, i) <> 0) then begin
                        RefFieldRef := RefRecRef.Field(FieldNoByIndex(pExMap, i));
                        pKeys[i] := Format(RefFieldRef.Value);
                    end else
                        pKeys[i] := '';
            end;
            RefRecRef.Close();
        end;
        GlobalLanguage(1031);
        if pRefExMap."Related to Position" = 0 then
            RefRecFound := true;
        exit(RefRecFound);
    end;

    local procedure GetKeysForRefRecAI(var pKeys: array[7] of Text[250]; var pExMap: Record "HISExcel Mapping") RefRecFound: Boolean
    var
        pRefExMap: Record "HISExcel Mapping";
        RefRecRef: RecordRef;
        RefFieldRef: FieldRef;
        i: Integer;
    begin
        GlobalLanguage(1033);
        if pExMap."Related to Position" = 0 then begin
            RefRecFound := true;
            exit(RefRecFound);
        end;

        pRefExMap.Get(ExMapHeader."Nr.", pExMap."Related to Position");
        if pRefExMap."Related to Position" <> 0 then
            if GetKeysForRefRecAI(pKeys, pRefExMap) then
                exit(true);

        RefRecRef.Open(pRefExMap."Source Table No.");
        if CompName <> '' then
            RefRecRef.ChangeCompany(CompName);

        RefRecRef.SetView(StrSubstNo(pRefExMap."View Formula", pKeys[1], pKeys[2], pKeys[3], pKeys[4], pKeys[5], pKeys[6], pKeys[7], DateFilterText, PeriodFilterText));
        if not RefRecRef.IsEmpty then begin
            if pRefExMap."Find last Record" then
                RefRecRef.FindLast()
            else
                RefRecRef.FindFirst();

            for i := 1 to 7 do
                if (i = 1) or (FieldNoByIndex(pExMap, i) <> 0) then begin
                    RefFieldRef := RefRecRef.Field(FieldNoByIndex(pExMap, i));
                    pKeys[i] := Format(RefFieldRef.Value);
                end else
                    pKeys[i] := '';
        end;

        RefRecRef.Close();
        GlobalLanguage(1031);
        RefRecFound := true;
    end;

    local procedure FieldNoByIndex(pExMap: Record "HISExcel Mapping"; Index: Integer): Integer
    begin
        case Index of
            1:
                exit(pExMap."Related to Field No.");
            2:
                exit(pExMap."Related to Field No. 2");
            3:
                exit(pExMap."Related to Field No. 3");
            4:
                exit(pExMap."Related to Field No. 4");
            5:
                exit(pExMap."Related to Field No. 5");
            6:
                exit(pExMap."Related to Field No. 6");
            7:
                exit(pExMap."Related to Field No. 7");
            else
                exit(0); // Rückgabe 0, wenn der Index außerhalb des zulässigen Bereichs liegt
        end;
    end;

    local procedure GetKeyValues(var pKey: array[7] of Text[250]; var pExcelBuf: Record "Excel Buffer"): Boolean
    var
        TempExcelBufLoc: Record "Excel Buffer" temporary;
        CurrCol: Integer;
        CurrRow: Integer;
    begin
        CurrRow := pExcelBuf."Row No.";
        CurrCol := pExcelBuf."Column No.";
        if pExcelBuf.FindSet() then
            repeat
                TempExcelBufLoc := pExcelBuf;
                TempExcelBufLoc.Insert();
            until pExcelBuf.Next() = 0;

        pExcelBuf.Get(CurrRow, CurrCol);
        if ExMapHeader."Main Field No." <> 0 then
            pKey[1] := GetFieldValueForKeyFieldFromBuffer(TempExcelBufLoc, pExcelBuf, ExMapHeader."Nr.", ExMapHeader."Main Table No.", ExMapHeader."Main Field No.");

        if ExMapHeader."Main Field 2 No." <> 0 then
            pKey[2] := GetFieldValueForKeyFieldFromBuffer(TempExcelBufLoc, pExcelBuf, ExMapHeader."Nr.", ExMapHeader."Main Table No.", ExMapHeader."Main Field 2 No.");

        if ExMapHeader."Main Field 3 No." <> 0 then
            pKey[3] := GetFieldValueForKeyFieldFromBuffer(TempExcelBufLoc, pExcelBuf, ExMapHeader."Nr.", ExMapHeader."Main Table No.", ExMapHeader."Main Field 3 No.");

        if ExMapHeader."Main Field 4 No." <> 0 then
            pKey[4] := GetFieldValueForKeyFieldFromBuffer(TempExcelBufLoc, pExcelBuf, ExMapHeader."Nr.", ExMapHeader."Main Table No.", ExMapHeader."Main Field 4 No.");

        if ExMapHeader."Main Field 5 No." <> 0 then
            pKey[5] := GetFieldValueForKeyFieldFromBuffer(TempExcelBufLoc, pExcelBuf, ExMapHeader."Nr.", ExMapHeader."Main Table No.", ExMapHeader."Main Field 5 No.");

        if ExMapHeader."Main Field 6 No." <> 0 then
            pKey[6] := GetFieldValueForKeyFieldFromBuffer(TempExcelBufLoc, pExcelBuf, ExMapHeader."Nr.", ExMapHeader."Main Table No.", ExMapHeader."Main Field 6 No.");

        if ExMapHeader."Main Field 7 No." <> 0 then
            pKey[7] := GetFieldValueForKeyFieldFromBuffer(TempExcelBufLoc, pExcelBuf, ExMapHeader."Nr.", ExMapHeader."Main Table No.", ExMapHeader."Main Field 7 No.");
        exit(pKey[1] <> '');
    end;

    local procedure GetFieldValueForKeyFieldFromBuffer(var TempExcelBuffer: Record "Excel Buffer" temporary; var pExcelBuf: Record "Excel Buffer"; pReportNo: Integer; SourceTableNo: Integer; SourceFieldNo: Integer): Text[250]
    var
        ExMap: Record "HISExcel Mapping";
    begin
        ExMap.Reset();
        ExMap.SetRange("Report No.", pReportNo);
        ExMap.SetRange("Source Table No.", SourceTableNo);
        ExMap.SetRange("Source Field No.", SourceFieldNo);
        if ExMap.FindFirst() then begin
            TempExcelBuffer.Reset();
            TempExcelBuffer.SetRange("Row No.", pExcelBuf."Row No.");
            TempExcelBuffer.SetRange("Column No.", ExMap.Position);
            if TempExcelBuffer.FindFirst() then
                exit(Format(TempExcelBuffer."Cell Value as Text"));
        end;
        exit('');
    end;

    local procedure GetKeyValuesForDetail(pRecID: RecordId; var pKey1: Text[250]; var pKey2: Text[250]; var pKey3: Text[250]; var pKey4: Text[250]; var pKey5: Text[250]; var pKey6: Text[250]; var pKey7: Text[250]; pExMap: Record "HISExcel Mapping")
    var
        RefRecRef: RecordRef;
        RefFieldRef1: FieldRef;
        RefFieldRef2: FieldRef;
        RefFieldRef3: FieldRef;
        RefFieldRef4: FieldRef;
        RefFieldRef5: FieldRef;
        RefFieldRef6: FieldRef;
        RefFieldRef7: FieldRef;
    begin
        RefRecRef.Get(pRecID);
        RefRecRef.SetRecFilter();
        if not RefRecRef.IsEmpty then begin
            if pExMap."Find last Record" then
                RefRecRef.FindLast()
            else
                RefRecRef.FindFirst();
            pKey1 := '';
            pKey2 := '';
            pKey3 := '';
            pKey4 := '';
            pKey5 := '';
            pKey6 := '';
            pKey7 := '';
            RefFieldRef1 := RefRecRef.Field(pExMap."Related to Field No.");
            pKey1 := Format(RefFieldRef1.Value);
            if pExMap."Related to Field No. 2" <> 0 then begin
                RefFieldRef2 := RefRecRef.Field(pExMap."Related to Field No. 2");
                pKey2 := Format(RefFieldRef2.Value);
            end;
            if pExMap."Related to Field No. 3" <> 0 then begin
                RefFieldRef3 := RefRecRef.Field(pExMap."Related to Field No. 3");
                pKey3 := Format(RefFieldRef3.Value);
            end;
            if pExMap."Related to Field No. 4" <> 0 then begin
                RefFieldRef4 := RefRecRef.Field(pExMap."Related to Field No. 4");
                pKey4 := Format(RefFieldRef4.Value);
            end;
            if pExMap."Related to Field No. 5" <> 0 then begin
                RefFieldRef5 := RefRecRef.Field(pExMap."Related to Field No. 5");
                pKey5 := Format(RefFieldRef5.Value);
            end;
            if pExMap."Related to Field No. 6" <> 0 then begin
                RefFieldRef6 := RefRecRef.Field(pExMap."Related to Field No. 6");
                pKey6 := Format(RefFieldRef6.Value);
            end;
            if pExMap."Related to Field No. 7" <> 0 then begin
                RefFieldRef7 := RefRecRef.Field(pExMap."Related to Field No. 7");
                pKey7 := Format(RefFieldRef5.Value);
            end;
        end;
        RefRecRef.Close();
    end;

    local procedure GetKeyValuesForRecRef(pRecID: RecordId; var pKey: array[7] of Text[250])
    var
        lRecRef: RecordRef;
        FieldRef: FieldRef;
        Counter: Integer;
        KeyIndex: Integer;
        KeyRef: KeyRef;
        SubStrTxt: Label '''';
    begin
        Clear(KeyRef);
        KeyIndex := 1;
        lRecRef.Get(pRecID);
        lRecRef.CurrentKeyIndex(KeyIndex);
        KeyRef := lRecRef.KeyIndex(KeyIndex);
        for Counter := 1 to KeyRef.FieldCount do begin
            Clear(FieldRef);
            FieldRef := KeyRef.FieldIndex(Counter);
            if Counter = 1 then begin
                pKey[1] := Format(FieldRef.Value);
                pKey[1] := DelChr(pKey[1], '<', SubStrTxt);
            end;
            if Counter = 2 then
                pKey[2] := Format(FieldRef.Value);
            if Counter = 3 then
                pKey[3] := Format(FieldRef.Value);
            if Counter = 4 then
                pKey[4] := Format(FieldRef.Value);
            if Counter = 5 then
                pKey[5] := Format(FieldRef.Value);
            if Counter = 6 then
                pKey[6] := Format(FieldRef.Value);
            if Counter = 7 then
                pKey[7] := Format(FieldRef.Value);
        end;
    end;

    local procedure GetNextLineNo(pSteps: Text[10]; pRecRef: RecordRef; pFieldRef: FieldRef): Text[10]
    var
        lFieldRef: FieldRef;
        LineSteps: Integer;
    begin
        Evaluate(LineSteps, pSteps);
        if pRecRef.FindLast() then begin
            lFieldRef := pRecRef.Field(pFieldRef.Number);
            NextLineNo := lFieldRef.Value;
        end;
        if NextLineNo = 0 then
            NextLineNo := LineSteps
        else
            NextLineNo := NextLineNo + LineSteps;
        exit(Format(NextLineNo));
    end;

    local procedure GetPeriodFilterText() pDateFilter: Text[30]
    var
        rDate: Record Date;
    begin
        if ExMapHeader."Period Filter" = 0 then begin
            pDateFilter := '';
            exit;
        end;
        case ExMapHeader."Period Filter" of
            ExMapHeader."Period Filter"::Day:
                rDate.SetRange("Period Type", rDate."Period Type"::Date);
            ExMapHeader."Period Filter"::Week:
                rDate.SetRange("Period Type", rDate."Period Type"::Week);
            ExMapHeader."Period Filter"::Month:
                rDate.SetRange("Period Type", rDate."Period Type"::Month);
            ExMapHeader."Period Filter"::Quarter:
                rDate.SetRange("Period Type", rDate."Period Type"::Quarter);
            ExMapHeader."Period Filter"::Year:
                rDate.SetRange("Period Type", rDate."Period Type"::Year);
        end; //CASE
        rDate.SetFilter("Period Start", '<=%1', WorkDate());
        rDate.SetFilter("Period End", '>=%1', WorkDate());
        if rDate.FindFirst() then
            pDateFilter := Format(rDate."Period Start") + '..' + DelChr(Format(rDate."Period End"), '=', 'UC')
        else
            pDateFilter := '';
    end;

    local procedure GetRecIDCol(): Integer
    var
        lExMap: Record "HISExcel Mapping";
    begin
        lExMap.SetRange("Report No.", ExMapHeader."Nr.");
        if lExMap.FindLast() then
            exit(lExMap.Position + 1)
        else
            exit(0);
    end;

    local procedure GetRecRef(pExcelBuf: Record "Excel Buffer"): Text[250]
    var
        TempOldExcelBuf: Record "Excel Buffer" temporary;
        CellValue: Text[250];
    begin
        TempOldExcelBuf := pExcelBuf;
        if TempExcelBuf.Get(pExcelBuf."Row No.", RecIDCol) then begin
            CellValue := TempExcelBuf."Cell Value as Text";
            TempExcelBuf.Get(TempOldExcelBuf."Row No.", TempOldExcelBuf."Column No.");
            exit(CellValue);
        end else
            exit('');
    end;

    local procedure GetxColID(pColumn: Integer) pXColID: Text[10]
    var
        c: Char;
        i: Integer;
        x: Integer;
        y: Integer;
        t: Text[30];
    begin
        pXColID := '';
        x := pColumn;
        while x > 26 do begin
            y := x mod 26;
            if y = 0 then
                y := 26;
            c := 64 + y;
            i := i + 1;
            t[i] := c;
            x := (x - y) div 26;
        end;
        if x > 0 then begin
            c := 64 + x;
            i := i + 1;
            t[i] := c;
        end;
        for x := 1 to i do
            pXColID[x] := t[1 + i - x];
    end;

    local procedure ImportExcelFileToExcelBuffer()
    var
        TempExcelBuffer: Record "Excel Buffer" temporary;
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        ImportFileLbl: Label 'Import file';
        ErrorMessage: Text;
        SheetName: Text;
    begin
        // Select file and import the file to tempBlob
        FileManagement.BLOBImportWithFilter(TempBlob, ImportFileLbl, '', FileManagement.GetToFilterText('', '.xlsx'), 'xlsx');

        // Select sheet from the excel file
        TempBlob.CreateInStream(FileInStream);
        SheetName := ExMapHeader."Import Sheet Name";
        if SheetName = '' then
            SheetName := TempExcelBuffer.SelectSheetsNameStream(FileInStream);

        // Open selected sheet
        TempBlob.CreateInStream(FileInStream);

        ErrorMessage := TempExcelBuf.OpenBookStream(FileInStream, SheetName);
        if ErrorMessage <> '' then
            Error(ErrorMessage);

        TempExcelBuf.ReadSheet();
    end;

    local procedure PerformFieldImport()
    var
        ExMap: Record "HISExcel Mapping";
        ExMapTmp: Record "HISExcel Mapping";
        lRecID: RecordId;
        RecRef: RecordRef;
        FieldRef: FieldRef;
        IdFromImport, IsRelatedToMainTable, lBool, lOldBool, SkipCurrentRecord : Boolean;
        DateValue, OldDateValue : Date;
        DateTimeValue, OldDateTimeValue : DateTime;
        lDec, lOldDec : Decimal;
        f: Dialog;
        lGuid: Guid;
        j, k, l, lInt, lOldInt, OptionPos : Integer;
        KeyRef: KeyRef;
        FieldType: Text[30];
        OptionValue: Text[100];
        lNewTxt, lOldTxt, OptionString, RecIDText : Text[250];
        //tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7 : Text[250];
        tKeys: array[7] of Text[250];
        ValueVariant: Variant;
    begin

        if ExMapHeader."First Data Row" = 0 then begin
            if ExMapHeader."View Formula" <> '' then begin
                if CopyStr(ExMapHeader."View Formula", 1, 1) <> 'W' then begin
                    Evaluate(lInt, CopyStr(ExMapHeader."View Formula", 1, 1));
                    TempExcelBuf.SetFilter("Row No.", '>%1', lInt);
                end else
                    TempExcelBuf.SetFilter("Row No.", '>%1', 6);
            end else
                TempExcelBuf.SetFilter("Row No.", '>%1', 6);
        end else
            TempExcelBuf.SetFilter("Row No.", '>=%1', ExMapHeader."First Data Row");
        f.Open('Daten werden importiert: Zeile #######1# Spalte #######2#');
        if TempExcelBuf.FindSet() then
            repeat
                if ExMap.Get(ReportNo, TempExcelBuf."Column No.") then begin
                    f.Update(1, TempExcelBuf."Row No.");
                    f.Update(2, TempExcelBuf."Column No.");
                    ExMap.CalcFields("Source Table Name");
                    if ExMap."Field Type" = ExMap."Field Type"::Input then begin
                        IdFromImport := false;
                        IsRelatedToMainTable := false;
                        SkipCurrentRecord := false;
                        if (ExMapHeader."Main Table No." <> ExMap."Source Table No.") and (ExMapHeader."Detail Table No." <> ExMap."Source Table No.") then begin
                            IsRelatedToMainTable := true;
                            if ExMap."Source Field No." <> 0 then begin
                                Evaluate(lRecID, Format(GetRecRef(TempExcelBuf)));
                                GetKeyValuesForRecRef(lRecID, tKeys);
                                if ExMap."Related to Position" <> 0 then begin
                                    ExMapTmp := ExMap;
                                    GetKeysForRefRec(tKeys, ExMapTmp);
                                end;

                                RecRef.Open(ExMap."Source Table No.");
                                if CompName <> '' then
                                    RecRef.ChangeCompany(CompName);
                                RecRef.SetView(StrSubstNo(ExMap."View Formula", tKeys[1], tKeys[2], tKeys[3], tKeys[4], tKeys[5], tKeys[6], tKeys[7], DateFilterText, PeriodFilterText));
                            end;
                        end else begin
                            RecIDText := '';
                            if ExMapHeader."Import Reference Column No." = 0 then
                                RecIDText := GetRecRef(TempExcelBuf);
                            if RecIDText <> '' then begin
                                Evaluate(lRecID, Format(RecIDText));
                                if RecRef.Get(lRecID) then
                                    RecRef.SetRecFilter()
                                else
                                    SkipCurrentRecord := true;
                            end else begin
                                // Get RecID from Import Fields
                                IdFromImport := true;
                                GetKeyValues(tKeys, TempExcelBuf);
                                RecRef.Open(ExMap."Source Table No.");
                                if CompName <> '' then
                                    RecRef.ChangeCompany(CompName);
                                if ExMap."Source Table No." = ExMapHeader."Main Table No." then
                                    RecRef.SetView(StrSubstNo(ExMap."View Formula", tKeys[1], tKeys[2], tKeys[3], tKeys[4], tKeys[5], tKeys[6], tKeys[7], DateFilterText, PeriodFilterText))
                                else begin
                                    KeyRef := RecRef.KeyIndex(1);
                                    for l := 1 to KeyRef.FieldCount do begin
                                        FieldRef := KeyRef.FieldIndex(l);

                                        case l of
                                            1:
                                                FieldRef.Value := tKeys[1];
                                            2:
                                                FieldRef.Value := tKeys[2];
                                            3:
                                                FieldRef.Value := tKeys[3];
                                            4:
                                                FieldRef.Value := tKeys[4];
                                            5:
                                                FieldRef.Value := tKeys[5];
                                            6:
                                                FieldRef.Value := tKeys[6];
                                            7:
                                                FieldRef.Value := tKeys[7];
                                        end; //CASE
                                    end;
                                    if RecRef.IsEmpty then begin
                                        RecRef.Init();
                                        AssignKeyValuesToRecRef(RecRef, TempExcelBuf."Row No.");  // Includes only Main Field No's, need to be Part of ExMap for Value Assignment to Primary Key, Integer by +10000
                                        RecRef.Insert(ExMapHeader."Run Insert Trigger");
                                    end;
                                end;
                            end;
                        end;
                        if not SkipCurrentRecord then
                            if (StrPos(GetRecRef(TempExcelBuf), ExMap."Source Table Name") <> 0) or (IsRelatedToMainTable) or (IdFromImport) then
                                if (not RecRef.IsEmpty) then begin
                                    if RecRef.Count <> 1 then begin
                                        ExMap.CalcFields("Destination Table Name");
                                        Message('%1....%2', RecRef.GetFilters, lRecID);
                                        Error(ImpReferenceErr, RecRef.GetFilters, ExMap."Destination Table Name");
                                    end;
                                    if ExMap."Find last Record" then
                                        RecRef.FindLast()
                                    else
                                        RecRef.FindFirst();
                                    if ExMap."Import Deletion" = ExMap."Import Deletion"::Record then begin
                                        RecRef.Delete(ExMap.Validation);
                                        NoOfDeletedrecords += 1;
                                    end else begin
                                        FieldRef := RecRef.Field(ExMap."Destination Field No.");
                                        FieldType := Format(FieldRef.Type);
                                        FieldClass := Format(FieldRef.Class);
                                        if FieldClass = 'FlowField' then
                                            FieldRef.CalcField();

                                        case FieldType of
                                            'Date':

                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    DateValue := 0D;
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(DateValue)
                                                    else
                                                        FieldRef.Value := DateValue;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    ValueVariant := TempExcelBuf."Cell Value as Text";
                                                    Evaluate(DateValue, TempExcelBuf."Cell Value as Text");
                                                    ValueVariant := FieldRef.Value;
                                                    OldDateValue := ValueVariant;
                                                    if DateValue <> OldDateValue then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(DateValue)
                                                        else
                                                            FieldRef.Value := DateValue;
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end;
                                            'DateTime':

                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    DateTimeValue := CreateDateTime(0D, 0T);
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(DateTimeValue)
                                                    else
                                                        FieldRef.Value := DateTimeValue;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    ValueVariant := TempExcelBuf."Cell Value as Text";
                                                    Evaluate(DateTimeValue, TempExcelBuf."Cell Value as Text");
                                                    ValueVariant := FieldRef.Value;
                                                    OldDateTimeValue := ValueVariant;
                                                    if DateTimeValue <> OldDateTimeValue then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(DateTimeValue)
                                                        else
                                                            FieldRef.Value := DateTimeValue;
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end;
                                            'Integer':

                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    lInt := 0;
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lInt)
                                                    else
                                                        FieldRef.Value := lInt;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    Evaluate(lInt, TempExcelBuf."Cell Value as Text");
                                                    ValueVariant := FieldRef.Value;
                                                    lOldInt := ValueVariant;
                                                    if ExMap."Change Sign" then
                                                        lInt := lInt * (-1);

                                                    if ExMap."Correction Factor" <> 0 then
                                                        lInt := lInt * ExMap."Correction Factor";

                                                    if lInt <> lOldInt then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(lInt)
                                                        else
                                                            FieldRef.Value := lInt;
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end;
                                            'Decimal':

                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    lDec := 0;
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lDec)
                                                    else
                                                        FieldRef.Value := lDec;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    if (ExMapHeader."Decimal separator" <> '') and (ExMap."Decimal Conversion") then
                                                        TempExcelBuf."Cell Value as Text" := CopyStr(ConvertDec(TempExcelBuf."Cell Value as Text", ExMapHeader."Decimal separator"), 1, MaxStrLen(TempExcelBuf."Cell Value as Text"));
                                                    Evaluate(lDec, TempExcelBuf."Cell Value as Text");
                                                    ValueVariant := FieldRef.Value;
                                                    lOldDec := ValueVariant;
                                                    if ExMap."Change Sign" then
                                                        lDec := lDec * (-1);

                                                    if ExMap."Correction Factor" <> 0 then
                                                        lDec := lDec * ExMap."Correction Factor";

                                                    if lDec <> lOldDec then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(lDec)
                                                        else
                                                            FieldRef.Value := lDec;
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end;
                                            'Boolean':

                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    lBool := false;
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lBool)
                                                    else
                                                        FieldRef.Value := lBool;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    ValueVariant := FieldRef.Value;
                                                    lOldBool := ValueVariant;
                                                    lBool := false;
                                                    case UpperCase(TempExcelBuf."Cell Value as Text") of
                                                        'JA', 'YES', 'TRUE', '1':
                                                            lBool := true;
                                                    end;//CASE
                                                    if lBool <> lOldBool then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(lBool)
                                                        else
                                                            FieldRef.Value := lBool;
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end;
                                            'Option':

                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    lInt := 0;
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lInt)
                                                    else
                                                        FieldRef.Value := lInt;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    ValueVariant := FieldRef.Value;
                                                    //EVALUATE(lOldTxt,ValueVariant);
                                                    lOldTxt := Format(ValueVariant);
#pragma warning disable AA0139
                                                    OptionString := FieldRef.OptionCaption;
#pragma warning restore
                                                    Evaluate(lNewTxt, TempExcelBuf."Cell Value as Text");
                                                    if StrPos(OptionString, lNewTxt) <> 0 then begin
                                                        j := 1;
                                                        for k := 1 to StrLen(OptionString) do
                                                            if OptionString[k] = ',' then
                                                                j += 1;
                                                        for k := 1 to j do begin
#pragma warning disable AA0139
                                                            OptionValue := SelectStr(k, OptionString);
#pragma warning restore
                                                            if OptionValue = lNewTxt then
                                                                OptionPos := k;
                                                        end;
                                                        if lOldTxt <> lNewTxt then begin
                                                            if ExMap.Validation then
                                                                FieldRef.Validate(OptionPos - 1)
                                                            else
                                                                FieldRef.Value := OptionPos - 1;
                                                            NoOfChangedFields += 1;
                                                        end;
                                                    end;
                                                end;
                                            'GUID':
                                                begin
                                                    //Evaluate(lOldTxt, FieldRef.Value);
                                                    //if lOldTxt <> TempExcelBuf."Cell Value as Text" then begin
                                                    Evaluate(lGuid, TempExcelBuf."Cell Value as Text");
                                                    //if FieldRef.Value <> lGuid then
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lGuid)
                                                    else
                                                        FieldRef.Value := lGuid;
                                                    //end;
                                                    NoOfChangedFields += 1;
                                                end;
                                            else
                                                if ExMap."Import Deletion" = ExMap."Import Deletion"::"Field Value" then begin
                                                    lOldTxt := '';
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lOldTxt)
                                                    else
                                                        FieldRef.Value := lOldTxt;
                                                    NoOfChangedFields += 1;
                                                end else begin
                                                    ValueVariant := FieldRef.Value;
                                                    lOldTxt := ValueVariant;
                                                    if TempExcelBuf."Cell Value as Text" <> lOldTxt then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(CopyStr(TempExcelBuf."Cell Value as Text", 1, FieldRef.Length))
                                                        else
                                                            FieldRef.Value := Format(CopyStr(TempExcelBuf."Cell Value as Text", 1, FieldRef.Length));
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end;
                                        end;//CASE
                                        RecRef.Modify();
                                    end;
                                end;
                        //RecRef.CLOSE;
                        RecRef.Close();
                    end;
                end;
            until TempExcelBuf.Next() = 0;
        f.Close();
        Message(ChabgedValuesMsg, NoOfChangedFields);
        if NoOfDeletedrecords <> 0 then
            Message('%1 Records deleted.', NoOfDeletedrecords);
    end;

    local procedure PerformFullImport()
    var
        ExMap: Record "HISExcel Mapping";
        ExMap2: Record "HISExcel Mapping";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        BoolValue: Boolean;
        OldBoolValue: Boolean;
        RecRefIsOpen: Boolean;
        SkipRecord: Boolean;
        DateValue: Date;
        OldDateValue: Date;
        DateTimeValue: DateTime;
        OldDateTimeValue: DateTime;
        lDec: Decimal;
        lOldDec: Decimal;
        f: Dialog;
        lGuid: Guid;
        BeginInt: Integer;
        DataColumn: Integer;
        Dif: Integer;
        EnumIndex: Integer;
        EnumValueID: Integer;
        j: Integer;
        k: Integer;
        lInt: Integer;
        lOldInt: Integer;
        NoOfRec: Integer;
        OptionPos: Integer;
        EnumValue: Text;
        FixColID: Text[10];
        FixRowID: Text[10];
        FieldType: Text[30];
        OptStr: Text[30];
        OptionValue: Text[100];
        CurrCellValueText: Text[250];
        lNewTxt: Text[250];
        lOldTxt: Text[250];
        OptionString: Text[250];
        OldTimeValue: Time;
        TimeValue: Time;
        ValueVariant: Variant;
    begin
        // DAKO++ Define Import Range
        //ExcelBuf.SETRANGE("Column No.",1);
        ExMapHeader.Get(ReportNo);
        if (ExMapHeader."View Formula" <> '') and (StrPos(ExMapHeader."View Formula", 'WHERE') = 0) and (not ExMapHeader.CSV) then begin
            OptStr := CopyStr(SelectStr(1, ExMapHeader."View Formula"), 1, 30);
            if OptStr <> '' then begin
                Evaluate(Dif, OptStr);
                TempExcelBuf.SetFilter("Row No.", '>%1', Dif);
                BeginInt := Dif;
            end;

            //EVALUATE(Dif,COPYSTR(ExMapHeader."View Formula",1,1));  // 1st Char = No. of Header Lines to skip
            //ExcelBuf.SETFILTER("Row No.",'>%1',Dif);
            //BeginInt := Dif;
            OptStr := CopyStr(SelectStr(2, ExMapHeader."View Formula"), 1, 30);
            if OptStr <> '' then
                if OptStr = '<' then
                    TempExcelBuf.SetFilter("Cell Value as Text", '<>%1', '');     // --> Calculation of Import End via Count of Results in Filter
                                                                                  // '<' means to involve Lines only which contain data in first row
            OptStr := CopyStr(SelectStr(3, ExMapHeader."View Formula"), 1, 30);
            if OptStr <> '' then begin
                Evaluate(DataColumn, OptStr);
                TempExcelBuf.SetRange("Column No.", DataColumn);
            end else
                TempExcelBuf.SetRange("Column No.", 1);
        end else begin
            if ExMapHeader."First Data Row" <> 0 then
                TempExcelBuf.SetFilter("Row No.", '>=%1', ExMapHeader."First Data Row")
            else
                TempExcelBuf.SetRange("Row No.", 1);
            if ExMapHeader."Import Reference Column No." <> 0 then
                TempExcelBuf.SetRange("Column No.", ExMapHeader."Import Reference Column No.");
        end;
        if not TempExcelBuf.FindSet() then begin
            Message('No Excel Data found in Filter %1', TempExcelBuf.GetFilters);
            exit;
        end;

        RecRefIsOpen := false;
        if TempExcelBuf.FindFirst() then
            NoOfRec := TempExcelBuf.Count;
        TempExcelBuf.FindFirst();
        BeginInt := TempExcelBuf."Row No.";
        TempExcelBuf.FindLast();
        NoOfRec := TempExcelBuf."Row No.";
        TempExcelBuf.SetRange("Column No.");
        // DAKO-- Define Import Range

        f.Open('Daten werden importiert: Zeile #######1# Spalte #######2#');
        for iCounter := BeginInt to NoOfRec do begin
            // DAKO++ Add new Line
            if RecRefIsOpen then begin
                RecRef.Modify();
                RecRef.Close();
            end;
            RecRef.Open(ExMapHeader."Main Table No.");
            if CompName <> '' then
                RecRef.ChangeCompany(CompName);
            RecRefIsOpen := true;
            RecRef.Init();
            SkipRecord := AssignKeyValuesToRecRef(RecRef, iCounter);  // Includes only Main Field No's, need to be Part of ExMap for Value Assignment to Primary Key, Integer by +10000
            if not SkipRecord then
                if not ExMapHeader."Delayed Insert" then
                    if not RecRef.Insert(ExMapHeader."Run Insert Trigger") then
                        if not ExMapHeader."Run Insert Trigger" then
                            RecRef.Modify();

            /*
                IF NOT RecRef.INSERT(ExMapHeader."Run Insert Trigger") THEN
                  IF NOT ExMapHeader."Run Insert Trigger" THEN
                    RecRef.MODIFY;
            */
            // DAKO-- Add new Line

            // DAKO++ Find all Input Fields sorted by Import Order
            if not SkipRecord then begin
                ExMap.Reset();
                ExMap.SetCurrentKey("Import Order");
                ExMap.SetRange("Report No.", ReportNo);
                ExMap.SetFilter("Destination Field No.", '<>%1', 0);
                if ExMap.FindSet() then
                    repeat
                        CurrCellValueText := '';

                        if (ExMap."Source Field No." <> ExMapHeader."Main Field No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 2 No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 3 No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 4 No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 5 No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 6 No.") and
                           (ExMap."Source Field No." <> ExMapHeader."Main Field 7 No.")
                        then begin

                            if ExMap."Field Type" = ExMap."Field Type"::Input then begin  // Field to be Imported from Sheet
                                TempExcelBuf.Reset();
                                TempExcelBuf.SetRange("Row No.", iCounter);
                                TempExcelBuf.SetRange("Column No.", ExMap.Position);
                                if ExMap.Formula = '>0' then
                                    TempExcelBuf.SetFilter("Cell Value as Text", '<>%1', '');
                                if TempExcelBuf.FindFirst() then begin
                                    f.Update(1, TempExcelBuf."Row No.");
                                    f.Update(2, TempExcelBuf."Column No.");
                                    CurrCellValueText := TempExcelBuf."Cell Value as Text";
                                    // Consider further Action based on related Info
                                    if ExMap."Related to Position" <> 0 then
                                        if ExMap2.Get(ReportNo, ExMap."Related to Position") then
                                            if ExMap2."Change Sign" then begin
                                                TempExcelBuf.Reset();
                                                TempExcelBuf.SetRange("Row No.", iCounter);
                                                TempExcelBuf.SetRange("Column No.", ExMap2.Position);
                                                if TempExcelBuf.FindFirst() then
                                                    ExMap."Change Sign" := TempExcelBuf."Cell Value as Text" = ExMap.Formula;
                                            end;
                                    if StrPos(ExMap.Formula, '%1') <> 0 then
                                        CurrCellValueText := StrSubstno(ExMap.Formula, CurrCellValueText);
                                end;
                            end;
                            if ExMap."Field Type" = ExMap."Field Type"::Export then begin
                                // Field to be set by constant
                                case CopyStr(ExMap.Formula, 1, 2) of
                                    '%6':
                                        begin
                                            CurrCellValueText := DateFilterText;
                                            if CurrCellValueText = '' then
                                                CurrCellValueText := ExMapHeader."Date Filter";
                                        end;
                                    '%1':
                                        CurrCellValueText := ParameterValue;
                                    '%2':
                                        CurrCellValueText := ParameterValue2;
                                    else
                                        CurrCellValueText := ExMap.Formula;
                                end;
                                // Consider related Fields
                                if ExMap."Related to Position" <> 0 then
                                    if ExMap2.Get(ReportNo, ExMap."Related to Position") then
                                        if ExMap2."Change Sign" then
                                            ExMap."Change Sign" := TempExcelBuf."Cell Value as Text" = ExMap2.Formula;
                                // Formula: Get a specific Field Value from Sheet by Formula ($A$%1 or $A$%1/$B$%2)
                                if (ExMap.Formula <> '') and (StrPos(ExMap.Formula, '$') <> 0) then begin
                                    CurrCellValueText := '';
                                    ExMap.Formula := StrSubstNo(ExMap.Formula, iCounter);
                                    // add multiple Fields
                                    if StrPos(ExMap.Formula, '/') <> 0 then
                                        repeat
                                            FixColID := ExtractColID(CopyStr(ExMap.Formula, 1, 20));
                                            FixRowID := ExtractRowID(CopyStr(ExMap.Formula, 1, 20));
                                            TempExcelBuf.Reset();
                                            TempExcelBuf.SetRange(xlColID, FixColID);
                                            TempExcelBuf.SetRange(xlRowID, FixRowID);
                                            if TempExcelBuf.FindFirst() then
                                                if CurrCellValueText = '' then
                                                    CurrCellValueText := TempExcelBuf."Cell Value as Text"
                                                else
                                                    CurrCellValueText := CopyStr(CurrCellValueText + '/' + TempExcelBuf."Cell Value as Text", 1, 250);
                                            if StrPos(ExMap.Formula, '/') <> 0 then
#pragma warning disable AA0139
                                                ExMap.Formula := CopyStr(ExMap.Formula, StrPos(ExMap.Formula, '/') + 1)
#pragma warning restore
                                            else
                                                ExMap.Formula := '';
                                        until ExMap.Formula = ''
                                    else begin
                                        FixColID := ExtractColID(CopyStr(ExMap.Formula, 1, 20));
                                        FixRowID := ExtractRowID(CopyStr(ExMap.Formula, 1, 20));
                                        TempExcelBuf.Reset();
                                        TempExcelBuf.SetRange(xlColID, FixColID);
                                        TempExcelBuf.SetRange(xlRowID, FixRowID);
                                        if TempExcelBuf.FindFirst() then
                                            if CurrCellValueText = '' then
                                                CurrCellValueText := TempExcelBuf."Cell Value as Text"
                                            else
                                                CurrCellValueText := CopyStr(CurrCellValueText + '/' + TempExcelBuf."Cell Value as Text", 1, 250);
                                    end;
                                end;
                            end;
                            // Formula: Excel Field without Destination, but to be referred to (Change Sign)
                            if ExMap."Field Type" = ExMap."Field Type"::Formula then
                                CurrCellValueText := '';
                            // Write CurrentCellValue to Destination
                            if SkipRecord = false then
                                SkipRecord := (CurrCellValueText = '') and (ExMap."Skip Record when empty");
                            if not SkipRecord then
                                if CurrCellValueText <> '' then begin
                                    FieldRef := RecRef.Field(ExMap."Destination Field No.");
                                    FieldType := Format(FieldRef.Type);
                                    case FieldType of
                                        'Date':
                                            begin
                                                if ExMap.Formula <> '' then
                                                    if StrPos(ExMap.Formula, '%') = 0 then begin
                                                        OldDateValue := ConvertDate(ExMap, CurrCellValueText);
                                                        CurrCellValueText := Format(OldDateValue);
                                                    end;
                                                ValueVariant := CurrCellValueText;
                                                Evaluate(DateValue, CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                OldDateValue := ValueVariant;
                                                if DateValue <> OldDateValue then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(DateValue)
                                                    else
                                                        FieldRef.Value := DateValue;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'Time':
                                            begin
                                                ValueVariant := CurrCellValueText;
                                                Evaluate(TimeValue, CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                OldTimeValue := ValueVariant;
                                                if TimeValue <> OldTimeValue then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(TimeValue)
                                                    else
                                                        FieldRef.Value := TimeValue;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'DateTime':
                                            begin
                                                ValueVariant := CurrCellValueText;
                                                Evaluate(DateTimeValue, CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                OldDateTimeValue := ValueVariant;
                                                if DateTimeValue <> OldDateTimeValue then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(DateTimeValue)
                                                    else
                                                        FieldRef.Value := DateTimeValue;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'Integer':
                                            begin
                                                Evaluate(lInt, CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                lOldInt := ValueVariant;
                                                if ExMap."Change Sign" then
                                                    lInt := lInt * (-1);

                                                if ExMap."Correction Factor" <> 0 then
                                                    lInt := lInt * ExMap."Correction Factor";

                                                if lInt <> lOldInt then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lInt)
                                                    else
                                                        FieldRef.Value := lInt;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'Boolean':
                                            begin
                                                if StrPos('Ja,JA,TRUE,1,Yes,YES', CurrCellValueText) <> 0 then
                                                    BoolValue := true
                                                else
                                                    BoolValue := false;
                                                //EVALUATE(BoolValue,CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                OldBoolValue := ValueVariant;
                                                if BoolValue <> OldBoolValue then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(BoolValue)
                                                    else
                                                        FieldRef.Value := BoolValue;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'Decimal':
                                            begin

                                                if (ExMapHeader."Decimal separator" <> '') and (ExMap."Decimal Conversion") then
#pragma warning disable AA0139
                                                    CurrCellValueText := ConvertDec(CurrCellValueText, ExMapHeader."Decimal separator");
#pragma warning restore AA0139
                                                Evaluate(lDec, CurrCellValueText);
                                                ValueVariant := FieldRef.Value;
                                                lOldDec := ValueVariant;
                                                if ExMap."Change Sign" then
                                                    lDec := lDec * (-1);

                                                if ExMap."Correction Factor" <> 0 then
                                                    lDec := lDec * ExMap."Correction Factor";

                                                if lDec <> lOldDec then begin
                                                    if ExMap.Validation then
                                                        FieldRef.Validate(lDec)
                                                    else
                                                        FieldRef.Value := lDec;
                                                    NoOfChangedFields += 1;
                                                end;
                                            end;
                                        'Option':
                                            // Enum
                                            if (FieldRef.IsEnum) then
                                                for EnumIndex := 0 to (FieldRef.EnumValueCount() - 1) do begin
                                                    ValueVariant := FieldRef.GetEnumValueCaption(EnumIndex);
                                                    if (FieldRef.GetEnumValueCaption(EnumIndex) = CurrCellValueText)
                                                       or (FieldRef.GetEnumValueName(EnumIndex) = CurrCellValueText) then begin
                                                        EnumValueID := FieldRef.GetEnumValueOrdinal(EnumIndex);
                                                        // Setze den Wert
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(EnumValueID)
                                                        else
                                                            FieldRef.Value := EnumValueID;
                                                    end;
                                                end
                                            else begin
                                                ValueVariant := FieldRef.Value;
                                                lOldTxt := Format(ValueVariant);
                                                OptionString := CopyStr(FieldRef.OptionCaption, 1, 250);
                                                Evaluate(lNewTxt, CurrCellValueText);
                                                if StrPos(OptionString, lNewTxt) <> 0 then begin
                                                    j := 1;
                                                    for k := 1 to StrLen(OptionString) do
                                                        if OptionString[k] = ',' then
                                                            j += 1;
                                                    for k := 1 to j do begin
                                                        OptionValue := CopyStr(SelectStr(k, OptionString), 1, 100);
                                                        if OptionValue = lNewTxt then
                                                            OptionPos := k;
                                                    end;
                                                    if lOldTxt <> lNewTxt then begin
                                                        if ExMap.Validation then
                                                            FieldRef.Validate(OptionPos - 1)
                                                        else
                                                            FieldRef.Value := OptionPos - 1;
                                                        NoOfChangedFields += 1;
                                                    end;
                                                end else
                                                    // Option No.
                                                    FieldRef.Value := CurrCellValueText;
                                            end;
                                        'GUID':
                                            begin
                                                //Evaluate(lOldTxt, FieldRef.Value);
                                                //if lOldTxt <> TempExcelBuf."Cell Value as Text" then begin
                                                Evaluate(lGuid, TempExcelBuf."Cell Value as Text");
                                                if ExMap.Validation then
                                                    FieldRef.Validate(lGuid)
                                                else
                                                    FieldRef.Value := lGuid;
                                                //end;
                                                NoOfChangedFields += 1;
                                            end;

                                        else begin
                                            if StrLen(CurrCellValueText) > FieldRef.Length then
                                                CurrCellValueText := CopyStr(CurrCellValueText, 1, FieldRef.Length);

                                            if ExMap.Validation then
                                                FieldRef.Validate(CurrCellValueText)
                                            else
                                                FieldRef.Value := Format(CurrCellValueText);
                                            NoOfChangedFields += 1;
                                        end;
                                    end;//CASE
                                end;
                        end;
                    until ExMap.Next() = 0;
                if SkipRecord then begin
                    RecRef.Delete();
                    RecRef.Close();
                    RecRefIsOpen := false;
                    SkipRecord := false;
                end;
                if RecRefIsOpen then begin
                    if ExMapHeader."Delayed Insert" then
                        RecRef.Insert()
                    else
                        RecRef.Modify();
                    RecRef.Close();
                    RecRefIsOpen := false;
                end;
            end;
        end;

        f.Close();
        Message(ChabgedValuesMsg, NoOfChangedFields);
    end;

    local procedure InsertHeader()
    begin
        NextColumn := 1;
        EnterCell(1, NextColumn, 'Report Nr.', true, false, false, 1, '');
        EnterCell(1, NextColumn, Format(ExMapHeader."Nr."), false, false, false, 1, '');
        EnterCell(1, NextColumn, CopyStr(CompName, 1, 250), false, false, false, 1, '');
        NextColumn := 1;
        EnterCell(2, NextColumn, 'Name', true, false, false, 1, '');
        EnterCell(2, NextColumn, Format(ExMapHeader.Description), false, false, false, 1, '');
        NextColumn := 1;
        EnterCell(3, NextColumn, 'Datum', true, false, false, 1, '');
        EnterCell(3, NextColumn, Format(Today), false, false, false, 2, '');
        NextColumn := 1;
        EnterCell(4, NextColumn, 'UserID', true, false, false, 1, '');
        EnterCell(4, NextColumn, Format(UserId), false, false, false, 1, '');
        NextColumn := 1;
    end;

    local procedure InsertMappedDetails(var pColumnNo: Integer; var pRowNo: Integer; pHeadline: Boolean; pKey: array[7] of Text[250]; pSourceTable: Integer; MainRowNo: Integer): Boolean
    var
        ExMap: Record "HISExcel Mapping";
        ExMapLoc: Record "HISExcel Mapping";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        bDetailsWritten: Boolean;
        bKeysWritten: Boolean;
        lBool: Boolean;
        SwitchLanguage: Boolean;
        lDec: Decimal;
        BeginRowNo: Integer;
        i: Integer;
        lInt: Integer;
        SumLbl: Label 'SUM(%1%2:%3%4)';
        FieldType: Text[30];

        tKey: array[7] of Text[250];
    begin
        BeginRowNo := pRowNo;
        ExMap.Reset();
        ExMap.SetRange("Report No.", ReportNo);
        ExMap.SetRange("Source Table No.", pSourceTable);
        ExMap.SetFilter("Field Type", '<>%1', ExMap."Field Type"::Formula);
        bDetailsWritten := false;
        if ExMap.FindSet() then begin
            repeat
                if (ExMap."Source Table No." = pSourceTable) and (ExMap."Source Field No." <> 0) then begin  //
                    SwitchLanguage := false;
                    if (ExMap."Source Table No." = ExMapHeader."Main Table No.") and
                       ((ExMap."Source Field No." = ExMapHeader."Main Field No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 2 No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 3 No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 4 No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 5 No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 6 No.") or
                       (ExMap."Source Field No." = ExMapHeader."Main Field 7 No.")) then
                        SwitchLanguage := true;

                    if SwitchLanguage then
                        GlobalLanguage(1033)
                    else
                        GlobalLanguage(1031);
                    pColumnNo := ExMap.Position;

                    if pHeadline then
                        EnterCell(pRowNo, pColumnNo, ExMap.Headline, true, false, false, 1, '')
                    else
                        case ExMap."Field Type" of
                            ExMap."Field Type"::Export:
                                begin
                                    if ExMap."Related to Position" <> 0 then begin
                                        ExMapLoc := ExMap;
                                        for i := 1 to ArrayLen(pKey) do
                                            tKey[i] := pKey[i];

                                        GetKeysForRefRec(tKey, ExMapLoc);
                                        RecRef.Open(ExMap."Source Table No.");
                                        if CompName <> '' then
                                            RecRef.ChangeCompany(CompName);
                                        RecRef.SetView(StrSubstNo(ExMap."View Formula", tKey[1], tKey[2], tKey[3], tKey[4], tKey[5], tKey[6], tKey[7], DateFilterText, PeriodFilterText));
                                    end else begin
                                        RecRef.Open(ExMap."Source Table No.");
                                        if CompName <> '' then
                                            RecRef.ChangeCompany(CompName);
                                        RecRef.SetView(StrSubstNo(ExMap."View Formula", pKey[1], pKey[2], pKey[3], pKey[4], pKey[5], pKey[6], pKey[7], '', DateFilterText, PeriodFilterText));
                                    end;
                                    if not RecRef.IsEmpty then begin
                                        RecRef.FindSet();
                                        repeat
                                            if (bKeysWritten = false) then begin
                                                WriteKeys(pRowNo, RecRef.RecordId);
                                                WriteFormula(ExMap, pRowNo, MainRowNo, MainRowNo + 1, MainRowNo + RecRef.Count());
                                                WriteFieldsRelatedToDetail(RecRef, ExMap, pRowNo);
                                            end;
                                            FieldRef := RecRef.Field(ExMap."Source Field No.");
                                            FieldType := Format(FieldRef.Type);
                                            FieldClass := Format(FieldRef.Class);
                                            if FieldClass = 'FlowField' then
                                                FieldRef.CalcField();

                                            if FieldType = 'Integer' then
                                                if ExMap."Change Sign" then begin
                                                    lInt := FieldRef.Value;
                                                    lInt := lInt * (-1);
                                                    EnterCell(pRowNo, pColumnNo, Format(lInt), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, IntFormatTxt);
                                                end else
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, IntFormatTxt);
                                            if FieldType = 'Decimal' then
                                                if ExMap."Change Sign" then begin
                                                    lDec := FieldRef.Value;
                                                    lDec := lDec * (-1);
                                                    EnterCell(pRowNo, pColumnNo, Format(lDec), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, NumFormatTxt)
                                                end else
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, NumFormatTxt);
                                            if FieldType in ['Code', 'Text', 'Option'] then
                                                EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                            if FieldType in ['Date', 'DateTime'] then
                                                EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 2, '');
                                            if FieldType = 'Boolean' then begin
                                                lBool := FieldRef.Value;
                                                if ExMap."Change Sign" then
                                                    lBool := not lBool;
                                                EnterCell(pRowNo, pColumnNo, Format(lBool), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                            end;
                                            pRowNo += 1;
                                            pColumnNo -= 1;
                                        until RecRef.Next() = 0;
                                        if ExMap."Add Totals" then
                                            EnterFormula(MainRowNo, pColumnNo, StrSubstNo(SumLbl, GetxColID(pColumnNo), BeginRowNo, GetxColID(pColumnNo), pRowNo - 1), true, false, NumFormatTxt);
                                        bKeysWritten := true;
                                        if ExMap.Next() <> 0 then begin
                                            pRowNo := BeginRowNo;
                                            ExMap.Next(-1);
                                        end;
                                    end else
                                        pColumnNo += 1;

                                    RecRef.Close();
                                end;
                            ExMap."Field Type"::Input:

                                if ExMap."Source Field No." <> 0 then begin
                                    if ExMap."Related to Position" <> 0 then begin
                                        ExMapLoc := ExMap;
                                        for i := 1 to ArrayLen(pKey) do
                                            tKey[i] := pKey[i];

                                        GetKeysForRefRec(tKey, ExMapLoc);
                                        RecRef.Open(ExMap."Source Table No.");
                                        if CompName <> '' then
                                            RecRef.ChangeCompany(CompName);
                                        RecRef.SetView(StrSubstNo(ExMap."View Formula", tKey[1], tKey[2], tKey[3], tKey[4], tKey[5], tKey[6], tKey[7], DateFilterText, PeriodFilterText));
                                    end else begin
                                        RecRef.Open(ExMap."Source Table No.");
                                        if CompName <> '' then
                                            RecRef.ChangeCompany(CompName);
                                        RecRef.SetView(StrSubstNo(ExMap."View Formula", pKey[1], pKey[2], pKey[3], pKey[4], pKey[5], pKey[6], pKey[7], '', DateFilterText, PeriodFilterText));
                                    end;
                                    if not RecRef.IsEmpty then begin
                                        RecRef.FindSet();
                                        bDetailsWritten := true;
                                        repeat
                                            if (bKeysWritten = false) then begin
                                                WriteKeys(pRowNo, RecRef.RecordId);
                                                WriteFormula(ExMap, pRowNo, MainRowNo, MainRowNo + 1, MainRowNo + RecRef.Count());
                                                WriteFieldsRelatedToDetail(RecRef, ExMap, pRowNo);
                                            end;
                                            FieldRef := RecRef.Field(ExMap."Source Field No.");
                                            FieldType := Format(FieldRef.Type);
                                            FieldClass := Format(FieldRef.Class);
                                            if FieldClass = 'FlowField' then
                                                FieldRef.CalcField();
                                            if FieldType = 'Integer' then
                                                if ExMap."Change Sign" then begin
                                                    lInt := FieldRef.Value;
                                                    lInt := lInt * (-1);
                                                    EnterCell(pRowNo, pColumnNo, Format(lInt), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, IntFormatTxt);
                                                end else
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, IntFormatTxt);
                                            if FieldType = 'Decimal' then
                                                if ExMap."Change Sign" then begin
                                                    lDec := FieldRef.Value;
                                                    lDec := lDec * (-1);
                                                    EnterCell(pRowNo, pColumnNo, Format(lDec), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, NumFormatTxt)
                                                end else
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, NumFormatTxt);
                                            if FieldType in ['Code', 'Text', 'Option'] then
                                                EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                            if FieldType in ['Date', 'DateTime'] then
                                                EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 2, '');
                                            if FieldType = 'Boolean' then begin
                                                lBool := FieldRef.Value;
                                                if ExMap."Change Sign" then
                                                    lBool := not lBool;
                                                EnterCell(pRowNo, pColumnNo, Format(lBool), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                            end;
                                            pRowNo += 1;
                                            pColumnNo -= 1;
                                        until RecRef.Next() = 0;
                                        if ExMap."Add Totals" then
                                            EnterFormula(MainRowNo, pColumnNo, StrSubstNo(SumLbl, GetxColID(pColumnNo), BeginRowNo, GetxColID(pColumnNo), pRowNo - 1), true, false, NumFormatTxt);
                                    end else
                                        pColumnNo += 1;
                                    RecRef.Close();
                                    bKeysWritten := true;
                                    if ExMap.Next() <> 0 then begin
                                        pRowNo := BeginRowNo;
                                        ExMap.Next(-1);
                                    end;
                                end else
                                    EnterCell(pRowNo, pColumnNo, '', ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, '');

                            ExMap."Field Type"::Formula:
                                begin
                                    EnterFormula(pRowNo, pColumnNo, Format(StrSubstNo(ExMap.Formula, pRowNo)), ExMap.Bold, ExMap.Underline, NumFormatTxt);
                                    if ExMap.Next() <> 0 then begin
                                        pRowNo := BeginRowNo;
                                        ExMap.Next(-1);
                                    end;
                                end;
                        end; //CASE
                end;
            until (ExMap.Next() = 0);
            pRowNo -= 1;
            exit(bDetailsWritten);
        end;
        exit(bDetailsWritten);
    end;

    local procedure InsertMappedField(var pColumnNo: Integer; pRowNo: Integer; pHeadline: Boolean; pKey: array[7] of Text[250]): Boolean
    var
        ExMap: Record "HISExcel Mapping";
        TempExMap: Record "HISExcel Mapping";
        RecRef: RecordRef;
        FieldRef: FieldRef;
        lBool: Boolean;
        RelatedToDetail: Boolean;
        SwitchLanguage: Boolean;
        lDec: Decimal;
        lGuid: Guid;
        i: Integer;
        lInt: Integer;
        FieldType: Text[30];
        tKey: array[7] of Text[250];
    begin
        ExMap.Reset();
        ExMap.SetRange("Report No.", ReportNo);
        if ExMap.FindSet() then begin
            repeat
                SwitchLanguage := false;
                if (ExMap."Source Table No." = ExMapHeader."Main Table No.") and
                   ((ExMap."Source Field No." = ExMapHeader."Main Field No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 2 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 3 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 4 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 5 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 6 No.") or
                   (ExMap."Source Field No." = ExMapHeader."Main Field 7 No.")) then
                    SwitchLanguage := true;

                if SwitchLanguage then
                    GlobalLanguage(1033)
                else
                    GlobalLanguage(1031);
                pColumnNo := ExMap.Position;

                if pHeadline then
                    EnterCell(pRowNo, pColumnNo, ExMap.Headline, true, false, false, 1, '')
                else
                    if ExMapHeader."Detail Table No." <> ExMap."Source Table No." then
                        case ExMap."Field Type" of
                            ExMap."Field Type"::Export:
                                begin
                                    RelatedToDetail := IsRelatedToDetail(ExMap);
                                    if not RelatedToDetail then
                                        if ExMap."Related to Position" <> 0 then begin
                                            TempExMap := ExMap;
                                            for i := 1 to ArrayLen(pKey) do
                                                tKey[i] := pKey[i];

                                            GetKeysForRefRec(tKey, TempExMap);
                                            RecRef.Open(ExMap."Source Table No.");
                                            if CompName <> '' then
                                                RecRef.ChangeCompany(CompName);
                                            RecRef.SetView(StrSubstNo(ExMap."View Formula", tKey[1], tKey[2], tKey[3], tKey[4], tKey[5], tKey[6], tKey[7], DateFilterText, PeriodFilterText));
                                        end else begin
                                            RecRef.Open(ExMap."Source Table No.");
                                            if CompName <> '' then
                                                RecRef.ChangeCompany(CompName);
                                            RecRef.SetView(StrSubstNo(ExMap."View Formula", pKey[1], pKey[2], pKey[3], pKey[4], pKey[5], pKey[6], pKey[7], '', DateFilterText, PeriodFilterText));
                                        end;
                                    if not RelatedToDetail then
                                        if not RecRef.IsEmpty then begin
                                            if ExMap."Find last Record" then
                                                RecRef.FindLast()
                                            else
                                                RecRef.FindFirst();
                                            if ExMap.Count then
                                                EnterCell(pRowNo, pColumnNo, Format(RecRef.Count()), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, IntFormatTxt)
                                            else begin
                                                FieldRef := RecRef.Field(ExMap."Source Field No.");
                                                FieldType := Format(FieldRef.Type);
                                                FieldClass := Format(FieldRef.Class);
                                                if FieldClass = 'FlowField' then begin
                                                    FieldRef.SetFilter(DateFilterText);
                                                    FieldRef.CalcField();
                                                end;
                                                if FieldType = 'Integer' then begin
                                                    if ExMap."Source Table No." <> ExMapHeader."Detail Table No." then
                                                        if ExMapHeader."Detail Table No." <> 0 then
                                                            FieldRef.CalcSum();
                                                    if ExMap."Change Sign" then begin
                                                        lInt := FieldRef.Value;
                                                        lInt := lInt * (-1);
                                                        EnterCell(pRowNo, pColumnNo, Format(lInt), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, IntFormatTxt);
                                                    end else
                                                        EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, IntFormatTxt);
                                                end;
                                                if FieldType = 'Decimal' then begin
                                                    if ExMap."Source Table No." <> ExMapHeader."Detail Table No." then
                                                        if FieldClass <> 'FlowField' then  // DAKO++
                                                            FieldRef.CalcSum();
                                                    if ExMap."Change Sign" then begin
                                                        lDec := FieldRef.Value;
                                                        lDec := lDec * (-1);
                                                        EnterCell(pRowNo, pColumnNo, Format(lDec), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, NumFormatTxt)
                                                    end else
                                                        EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, NumFormatTxt);
                                                end;
                                                if FieldType in ['Code', 'Text', 'Option'] then
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                                if FieldType = 'GUID' then begin
                                                    lGuid := FieldRef.Value;
                                                    EnterCell(pRowNo, pColumnNo, Format(lGuid), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                                end;
                                                if FieldType in ['Date', 'DateTime'] then
                                                    EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 2, '');
                                                if FieldType = 'Boolean' then begin
                                                    lBool := FieldRef.Value;
                                                    if ExMap."Change Sign" then
                                                        lBool := not lBool;
                                                    EnterCell(pRowNo, pColumnNo, Format(lBool), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                                end;
                                            end;
                                        end else
                                            pColumnNo += 1;
                                    RecRef.Close();
                                end;
                            ExMap."Field Type"::Input:

                                if ExMap."Source Field No." <> 0 then begin
                                    if ExMap."Related to Position" <> 0 then begin
                                        TempExMap := ExMap;
                                        for i := 1 to ArrayLen(pKey) do
                                            tKey[i] := pKey[i];

                                        GetKeysForRefRec(tKey, TempExMap);
                                        RecRef.Open(ExMap."Source Table No.");
                                        if CompName <> '' then
                                            RecRef.ChangeCompany(CompName);
                                        RecRef.SetView(StrSubstNo(ExMap."View Formula", tKey[1], tKey[2], tKey[3], tKey[4], tKey[5], tKey[6], tKey[7], DateFilterText, PeriodFilterText));
                                    end else begin
                                        RecRef.Open(ExMap."Source Table No.");
                                        if CompName <> '' then
                                            RecRef.ChangeCompany(CompName);
                                        RecRef.SetView(StrSubstNo(ExMap."View Formula", pKey[1], pKey[2], pKey[3], pKey[4], pKey[5], pKey[6], pKey[7], '', DateFilterText, PeriodFilterText));
                                    end;
                                    if not RecRef.IsEmpty then begin
                                        if ExMap."Find last Record" then
                                            RecRef.FindLast()
                                        else
                                            RecRef.FindFirst();
                                        FieldRef := RecRef.Field(ExMap."Source Field No.");
                                        FieldType := Format(FieldRef.Type);
                                        FieldClass := Format(FieldRef.Class);
                                        if FieldClass = 'FlowField' then
                                            FieldRef.CalcField();
                                        if FieldType = 'Integer' then begin
                                            if ExMap."Source Table No." <> ExMapHeader."Detail Table No." then
                                                FieldRef.CalcSum();
                                            if ExMap."Change Sign" then begin
                                                lInt := FieldRef.Value;
                                                lInt := lInt * (-1);
                                                EnterCell(pRowNo, pColumnNo, Format(lInt), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, IntFormatTxt);
                                            end else
                                                EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, IntFormatTxt);
                                        end;
                                        if FieldType = 'Decimal' then begin
                                            if ExMap."Source Table No." <> ExMapHeader."Detail Table No." then
                                                FieldRef.CalcSum();
                                            if ExMap."Change Sign" then begin
                                                lDec := FieldRef.Value;
                                                lDec := lDec * (-1);
                                                EnterCell(pRowNo, pColumnNo, Format(lDec), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, NumFormatTxt)
                                            end else
                                                EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, NumFormatTxt);
                                        end;
                                        if FieldType in ['Code', 'Text', 'Option'] then
                                            EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                        if FieldType = 'GUID' then begin
                                            lGuid := FieldRef.Value;
                                            EnterCell(pRowNo, pColumnNo, Format(lGuid), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                        end;
                                        if FieldType in ['Date', 'DateTime'] then
                                            EnterCell(pRowNo, pColumnNo, Format(FieldRef.Value), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 2, '');
                                        if FieldType = 'Boolean' then begin
                                            lBool := FieldRef.Value;
                                            if ExMap."Change Sign" then
                                                lBool := not lBool;
                                            EnterCell(pRowNo, pColumnNo, Format(lBool), ExMap.Bold, ExMap.Itallic, ExMap.Underline, 1, '');
                                        end;
                                    end else
                                        pColumnNo += 1;
                                    RecRef.Close();
                                end else
                                    EnterCell(pRowNo, pColumnNo, '', ExMap.Bold, ExMap.Itallic, ExMap.Underline, 0, '');

                            ExMap."Field Type"::Formula:

                                EnterFormula(pRowNo, pColumnNo, Format(StrSubstNo(ExMap.Formula, pRowNo)), ExMap.Bold, ExMap.Underline, NumFormatTxt);
                        end; //CASE
            until (ExMap.Next() = 0);
            exit(true);
        end;
        exit(false);
    end;

    local procedure IsRelatedToDetail(pExMap: Record "HISExcel Mapping"): Boolean
    var
        lExMap: Record "HISExcel Mapping";

    begin
        lExMap.SetRange("Report No.", pExMap."Report No.");
        lExMap.SetRange(Position, pExMap."Related to Position");
        if lExMap.FindFirst() then
            exit(lExMap."Source Table No." = ExMapHeader."Detail Table No.")
        else
            exit(false);
    end;

    local procedure SetHeadlines()
    var
        lKey: array[7] of Text[250];
    begin
        if not IsImport then begin
            IsHeadline := true;
            EnterCellMapped(Row, NextColumn, lKey);
            IsHeadline := false;
        end;
    end;

    local procedure WriteFieldsRelatedToDetail(pRecRef: RecordRef; pExMap: Record "HISExcel Mapping"; pRowNo: Integer)
    var
        lExMap: Record "HISExcel Mapping";
        lRecRef: RecordRef;
        lFieldRef: FieldRef;
        lBool: Boolean;
        lDec: Decimal;
        lColNo: Integer;
        lInt: Integer;
        lFieldType: Text[50];
        tKey1: Text[250];
        tKey2: Text[250];
        tKey3: Text[250];
        tKey4: Text[250];
        tKey5: Text[250];
        tKey6: Text[250];
        tKey7: Text[250];
    begin
        lExMap.SetRange("Report No.", pExMap."Report No.");
        lExMap.SetRange("Related to Position", pExMap.Position);
        if lExMap.FindSet() then
            repeat
                GetKeyValuesForDetail(pRecRef.RecordId, tKey1, tKey2, tKey3, tKey4, tKey5, tKey6, tKey7, lExMap);
                lColNo := lExMap.Position;
                lRecRef.Open(lExMap."Source Table No.");
                if CompName <> '' then
                    lRecRef.ChangeCompany(CompName);
                lRecRef.SetView(StrSubstNo(lExMap."View Formula", tKey1, tKey2, tKey3, tKey4, tKey5, DateFilterText, PeriodFilterText));
                //lRecRef.SETRECFILTER;
                if not (lExMap."Detail Total") and not (lExMap."Find first Record") and not (lExMap."Find last Record") then
                    if lRecRef.Count <> 1 then
                        Error('zu viele Datensätze im Filter %1', lRecRef.GetFilters);
                if lRecRef.FindFirst() then begin
                    if lExMap."Find last Record" then
                        lRecRef.FindLast();
                    lFieldRef := lRecRef.Field(lExMap."Source Field No.");
                    FieldClass := Format(lFieldRef.Class);
                    if FieldClass = 'FlowField' then
                        lFieldRef.CalcField();
                    if lExMap."Detail Total" then
                        lFieldRef.CalcSum();
                    lFieldType := Format(lFieldRef.Type);
                    if lFieldType = 'Integer' then
                        if lExMap."Change Sign" then begin
                            lInt := lFieldRef.Value;
                            lInt := lInt * (-1);
                            EnterCell(pRowNo, lColNo, Format(lInt), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 0, IntFormatTxt);
                        end else
                            EnterCell(pRowNo, lColNo, Format(lFieldRef.Value), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 0, IntFormatTxt);
                    if lFieldType = 'Decimal' then
                        if lExMap."Change Sign" then begin
                            lDec := lFieldRef.Value;
                            lDec := lDec * (-1);
                            EnterCell(pRowNo, lColNo, Format(lDec), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 0, NumFormatTxt)
                        end else
                            EnterCell(pRowNo, lColNo, Format(lFieldRef.Value), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 0, NumFormatTxt);
                    if lFieldType in ['Code', 'Text', 'Option'] then
                        EnterCell(pRowNo, lColNo, Format(lFieldRef.Value), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 1, '');
                    if lFieldType in ['Date', 'DateTime'] then
                        EnterCell(pRowNo, lColNo, Format(lFieldRef.Value), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 2, '');
                    if lFieldType = 'Boolean' then begin
                        lBool := lFieldRef.Value;
                        if lExMap."Change Sign" then
                            lBool := not lBool;
                        EnterCell(pRowNo, lColNo, Format(lBool), lExMap.Bold, lExMap.Itallic, lExMap.Underline, 2, '');
                    end;
                end;
                lRecRef.Close();
            until lExMap.Next() = 0;
    end;

    local procedure WriteFormula(pExMap: Record "HISExcel Mapping"; pRowNo: Integer; pMainRowNo: Integer; pBeginRowNo: Integer; pEndRowNo: Integer)
    var
        lExMap: Record "HISExcel Mapping";
        lColNo: Integer;
        SumLbl: Label 'SUM(%1%2:%3%4)';
    begin
        lExMap.SetRange("Report No.", pExMap."Report No.");
        lExMap.SetRange("Field Type", lExMap."Field Type"::Formula);
        lExMap.SetRange("Source Table No.", pExMap."Source Table No.");
        if lExMap.FindSet() then
            repeat
                lColNo := lExMap.Position;
                EnterFormula(pRowNo, lColNo, Format(StrSubstNo(lExMap.Formula, pRowNo, pMainRowNo)), lExMap.Bold, lExMap.Underline, NumFormatTxt);
                if (pMainRowNo = pRowNo - 1) and (pBeginRowNo <> 0) then
                    if lExMap."Add Totals" then begin
                        lColNo -= 1;
                        EnterFormula(pMainRowNo, lColNo, StrSubstNo(SumLbl, GetxColID(lColNo), pBeginRowNo, GetxColID(lColNo), pEndRowNo), true, false, NumFormatTxt);
                    end;
            until lExMap.Next() = 0;
    end;

    local procedure WriteKeys(pRow: Integer; pRecID: RecordId)
    var
        lColumn: Integer;
    begin
        lColumn := RecIDCol;
        EnterCell(pRow, lColumn, Format(pRecID), false, false, false, 0, '');
    end;

    local procedure ShowExcelBufferPreview(): Boolean
    var
        ExcelBufferPreview: Page "HISExcel Buffer Preview";
    begin
        ExcelBufferPreview.SetExcelBuffer(TempExcelBuf);
        ExcelBufferPreview.LookupMode(true);
        exit(ExcelBufferPreview.RunModal() = Action::LookupOK);
    end;

    local procedure ConvertDec(CurrValAsText: Text; Separator: Text[1]) ConvertedString: Text
    var
        SeparatorCount: Decimal;
        i: Integer;
    begin
        ConvertedString := CurrValAsText;
        //SeparatorCount := StrLen(CurrValAsText) - StrLen(ConvertStr(CurrValAsText, Separator, ''));
        SeparatorCount := 0;
        for i := 1 to StrLen(CurrValAsText) do
            if CurrValAsText[i] = '.' then
                SeparatorCount += 1;

        if SeparatorCount > 0 then
            if SeparatorCount > 1 then
                // Mehr als ein Punkt deutet auf Tausendertrennzeichen hin
                ConvertedString := ConvertStr(CurrValAsText, '.', '')
            else
                // Ein Punkt deutet auf Dezimaltrennzeichen hin
                ConvertedString := ConvertStr(CurrValAsText, '.', ',');
    end;
    //end;
}
