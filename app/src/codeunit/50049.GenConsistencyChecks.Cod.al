codeunit 50049 "HISGenConsistencyChecks"
{
    var
        GLSetup: Record "General Ledger Setup";
        HasGotGLSetup: Boolean;
        GLSetupShortcutDimCode: array[8] of Code[20];
        C_DimInconsistencyErr: Label 'In Table %1 the Global Dimension %2 differs from the value from the Dimension Set.';
        C_DimInconsistencyMissingDimErr: Label 'There is an inconsistancy with dimensions. Dimension %2 is filled in %1, but is missing in the dimension set %3.';
        C_DimInconsistencyMissingSetErr: Label 'There is an inconsistancy with dimensions. If there is a dimension 1 or 2, the dimension set id must exist. Record Reference for Devs (this is a development error): %1.';
        TwoParTok: Label '%1 %2', Locked = true;

    local procedure CheckGlobalDim(DimensionSetID: Integer; GlobalDimensionValue1: Code[20]; GlobalDimensionValue2: Code[20]; RecordReferenceAsText: Text)
    begin
        GetGLSetup();

        if (GlobalDimensionValue1 <> '') or
           (GlobalDimensionValue2 <> '')
        then
            if DimensionSetID = 0 then
                Error(C_DimInconsistencyMissingSetErr, RecordReferenceAsText);

        CheckGlobalDimValue(DimensionSetID, 1, GlobalDimensionValue1, RecordReferenceAsText);
        CheckGlobalDimValue(DimensionSetID, 2, GlobalDimensionValue2, RecordReferenceAsText);
    end;

    local procedure CheckGlobalDimPurchaseDocument(var PurchaseHeader: Record "Purchase Header")
    var
        PurchaseLine: Record "Purchase Line";
    begin
        CheckGlobalDim(PurchaseHeader."Dimension Set ID", PurchaseHeader."Shortcut Dimension 1 Code", PurchaseHeader."Shortcut Dimension 2 Code", StrSubstNo(TwoParTok, PurchaseHeader.TableCaption, PurchaseHeader.GetPosition(true)));

        PurchaseLine.Reset();
        PurchaseLine.SetRange("Document Type", PurchaseHeader."Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseHeader."No.");
        if PurchaseLine.FindSet(false) then
            repeat
                CheckGlobalDim(
                  PurchaseLine."Dimension Set ID", PurchaseLine."Shortcut Dimension 1 Code", PurchaseLine."Shortcut Dimension 2 Code",
                  StrSubstNo(TwoParTok, PurchaseLine.TableCaption, PurchaseLine.GetPosition(true)));
            until PurchaseLine.Next() = 0;
    end;

    local procedure CheckGlobalDimSalesDocument(var SalesHeader: Record "Sales Header")
    var
        SalesLine: Record "Sales Line";
    begin
        CheckGlobalDim(SalesHeader."Dimension Set ID", SalesHeader."Shortcut Dimension 1 Code", SalesHeader."Shortcut Dimension 2 Code", StrSubstNo(TwoParTok, SalesHeader.TableCaption, SalesHeader.GetPosition(true)));

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        if SalesLine.FindSet(false) then
            repeat
                CheckGlobalDim(SalesLine."Dimension Set ID", SalesLine."Shortcut Dimension 1 Code", SalesLine."Shortcut Dimension 2 Code", StrSubstNo(TwoParTok, SalesLine.TableCaption, SalesLine.GetPosition(true)));
            until SalesLine.Next() = 0;
    end;

    local procedure CheckGlobalDimValue(DimensionSetID: Integer; GlobalDimensionNo: Integer; DimensionValue: Code[20]; RecordReferenceAsText: Text)
    var
        DimensionSetEntry: Record "Dimension Set Entry";
    begin
        if DimensionValue <> '' then begin
            if GLSetupShortcutDimCode[GlobalDimensionNo] = '' then
                case GlobalDimensionNo of
                    1:
                        GLSetup.TestField("Global Dimension 1 Code");
                    2:
                        GLSetup.TestField("Global Dimension 2 Code");
                end;
            if not DimensionSetEntry.Get(DimensionSetID, GLSetupShortcutDimCode[GlobalDimensionNo]) then
                Error(C_DimInconsistencyMissingDimErr, RecordReferenceAsText, GLSetupShortcutDimCode[GlobalDimensionNo], DimensionSetID);
            if DimensionSetEntry."Dimension Value Code" <> DimensionValue then
                Error(C_DimInconsistencyErr, RecordReferenceAsText, GlobalDimensionNo);
        end else
            if DimensionSetEntry.Get(DimensionSetID, GLSetupShortcutDimCode[GlobalDimensionNo]) then
                Error(C_DimInconsistencyErr, RecordReferenceAsText, GlobalDimensionNo);
    end;

    local procedure GetGLSetup()
    begin
        if not HasGotGLSetup then begin
            GLSetup.Get();
            GLSetupShortcutDimCode[1] := GLSetup."Shortcut Dimension 1 Code";
            GLSetupShortcutDimCode[2] := GLSetup."Shortcut Dimension 2 Code";
            GLSetupShortcutDimCode[3] := GLSetup."Shortcut Dimension 3 Code";
            GLSetupShortcutDimCode[4] := GLSetup."Shortcut Dimension 4 Code";
            GLSetupShortcutDimCode[5] := GLSetup."Shortcut Dimension 5 Code";
            GLSetupShortcutDimCode[6] := GLSetup."Shortcut Dimension 6 Code";
            GLSetupShortcutDimCode[7] := GLSetup."Shortcut Dimension 7 Code";
            GLSetupShortcutDimCode[8] := GLSetup."Shortcut Dimension 8 Code";
            HasGotGLSetup := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"FA Jnl.-Check Line", OnAfterCheckFAJnlLine, '', false, false)]
    local procedure CheckGlobalDimAfterCheckFAJnlLine(var FAJnlLine: Record "FA Journal Line")
    begin
        CheckGlobalDim(FAJnlLine."Dimension Set ID", FAJnlLine."Shortcut Dimension 1 Code", FAJnlLine."Shortcut Dimension 2 Code", StrSubstNo(TwoParTok, FAJnlLine.TableCaption, FAJnlLine.GetPosition(true)));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", OnAfterCheckReqWkshLine, '', false, false)]
    local procedure CheckGlobalDimAfterCheckReqWkshLine(var RequisitionLine: Record "Requisition Line"; CommitIsSuppressed: Boolean)
    begin
        CheckGlobalDim(RequisitionLine."Dimension Set ID", RequisitionLine."Shortcut Dimension 1 Code", RequisitionLine."Shortcut Dimension 2 Code", StrSubstNo(TwoParTok, RequisitionLine.TableCaption, RequisitionLine.GetPosition(true)));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterCheckSalesDoc, '', false, false)]
    local procedure CheckGlobalDimAfterCheckSalesDocCU80(SalesHeader: Record "Sales Header")
    begin
        CheckGlobalDimSalesDocument(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Jnl.-Check Line", OnBeforeCheckDim, '', false, false)]
    local procedure CheckGlobalDimBeforeCheckDimInJobJnlLine(var JobJnlLine: Record "Job Journal Line")
    begin
        CheckGlobalDim(JobJnlLine."Dimension Set ID", JobJnlLine."Shortcut Dimension 1 Code", JobJnlLine."Shortcut Dimension 2 Code", StrSubstNo(TwoParTok, JobJnlLine.TableCaption, JobJnlLine.GetPosition(true)));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"FinChrgMemo-Issue", OnBeforeIssueFinChargeMemo, '', false, false)]
    local procedure CheckGlobalDimBeforeIssueFinChargeMemo(var FinChargeMemoHeader: Record "Finance Charge Memo Header")
    begin
        CheckGlobalDim(FinChargeMemoHeader."Dimension Set ID", FinChargeMemoHeader."Shortcut Dimension 1 Code", FinChargeMemoHeader."Shortcut Dimension 2 Code", StrSubstNo(TwoParTok, FinChargeMemoHeader.TableCaption, FinChargeMemoHeader.GetPosition(true)));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Item Jnl.-Check Line", OnAfterCheckItemJnlLine, '', false, false)]
    local procedure CheckGlobalDimInItemJnlLineAfterCheckItemJnlLine(var ItemJnlLine: Record "Item Journal Line")
    begin
        CheckGlobalDim(ItemJnlLine."Dimension Set ID", ItemJnlLine."Shortcut Dimension 1 Code", ItemJnlLine."Shortcut Dimension 2 Code", StrSubstNo(TwoParTok, ItemJnlLine.TableCaption, ItemJnlLine.GetPosition(true)));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Res. Jnl.-Check Line", OnAfterRunCheck, '', false, false)]
    local procedure CheckGlobalDimInResJnlLineAfterCheckItemJnlLine(var ResJournalLine: Record "Res. Journal Line")
    begin
        CheckGlobalDim(ResJournalLine."Dimension Set ID", ResJournalLine."Shortcut Dimension 1 Code", ResJournalLine."Shortcut Dimension 2 Code", StrSubstNo(TwoParTok, ResJournalLine.TableCaption, ResJournalLine.GetPosition(true)));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Check Line", OnBeforeCheckDimensions, '', false, false)]
    local procedure CheckGlobalDimOnCheckDimCheckGenJnlLine(var GenJnlLine: Record "Gen. Journal Line"; var CheckDone: Boolean)
    begin
        CheckGlobalDim(GenJnlLine."Dimension Set ID", GenJnlLine."Shortcut Dimension 1 Code", GenJnlLine."Shortcut Dimension 2 Code", StrSubstNo(TwoParTok, GenJnlLine.TableCaption, GenJnlLine.GetPosition(true)));
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Header", OnCheckPurchasePostRestrictions, '', false, false)]
    local procedure CheckGlobalDimOnPostPurchaseHeader(var Sender: Record "Purchase Header")
    begin
        CheckGlobalDimPurchaseDocument(Sender);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnCheckSalesPostRestrictions, '', false, false)]
    local procedure CheckGlobalDimOnPostSalesHeader(var Sender: Record "Sales Header")
    begin
        CheckGlobalDimSalesDocument(Sender);
    end;
}
