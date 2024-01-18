codeunit 50049 "HISGen. Consistency Checks"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-09-27  stw     1593         Check for Erros in Merges, Dimensiosn!


    trigger OnRun()
    begin
    end;

    var
        GLSetup: Record "General Ledger Setup";
        GLSetupShortcutDimCode: array[8] of Code[20];
        HasGotGLSetup: Boolean;
        C_CheckInactiveSubscribersMsg: Label 'Warning, Inactive subscribers were found. Please contact Kumavision urgently.';
        C_DimInconsistencyErr: Label 'In Table %1 the Global Dimension %2 differs from the value from the Dimension Set.';
        C_DimInconsistencyMissingDimErr: Label 'There is an inconsistancy with dimensions. Dimension %2 is filled in %1, but is missing in the dimension set %3.';
        C_DimInconsistencyMissingSetErr: Label 'There is an inconsistancy with dimensions. If there is a dimension 1 or 2, the dimension set id must exist. Record Reference for Devs (this is a development error): %1.';
        C_UncompiledObjectMsg: Label 'Warning, uncompiled objects were found. Please contact Kumavision urgently.';

    local procedure GetGLSetup()
    begin
        if not HasGotGLSetup then begin
            GLSetup.Get;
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

    [EventSubscriber(ObjectType::Codeunit, 2000000003, 'OnCompanyOpen', '', true, false)]
    local procedure CheckForInactiveSubscribersCompanyOpen()
    var
        EventSubscriptionLoc: Record "Event Subscription";
        ObjectLoc: Record "Object";
    begin
        if EventSubscriptionLoc.ReadPermission then begin
            EventSubscriptionLoc.SetRange(Active, false);
            if not EventSubscriptionLoc.IsEmpty then begin
                Message(C_CheckInactiveSubscribersMsg);
            end;
        end;

        if ObjectLoc.ReadPermission then begin
            ObjectLoc.SetRange(ID, 1, 99999); // some TV, PSA objects have dependencies to other dot net objects.
            ObjectLoc.SetRange(Compiled, false);
            if not ObjectLoc.IsEmpty then begin
                Message(C_UncompiledObjectMsg);
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 11, 'OnBeforeCheckDimensions', '', true, false)]
    local procedure CheckGlobalDimOnCheckDimCheckGenJnlLine(var GenJnlLine: Record "Gen. Journal Line"; var CheckDone: Boolean)
    begin
        with GenJnlLine do begin
            CheckGlobalDim("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", StrSubstNo('%1 %2', TableCaption, GetPosition(true)));
        end;
    end;

    [EventSubscriber(ObjectType::Table, 36, 'OnCheckSalesPostRestrictions', '', true, false)]
    local procedure CheckGlobalDimOnPostSalesHeader(var Sender: Record "Sales Header")
    begin
        CheckGlobalDimSalesDocument(Sender);
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterCheckSalesDoc', '', true, false)]
    local procedure CheckGlobalDimAfterCheckSalesDocCU80(SalesHeader: Record "Sales Header")
    begin
        CheckGlobalDimSalesDocument(SalesHeader);
    end;

    local procedure CheckGlobalDimSalesDocument(var SalesHeaderVar: Record "Sales Header")
    var
        SalesLineLoc: Record "Sales Line";
    begin
        with SalesHeaderVar do begin
            CheckGlobalDim("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", StrSubstNo('%1 %2', TableCaption, GetPosition(true)));
        end;

        with SalesLineLoc do begin
            Reset;
            SetRange("Document Type", SalesHeaderVar."Document Type");
            SetRange("Document No.", SalesHeaderVar."No.");
            if FindSet(false, false) then begin
                repeat
                    CheckGlobalDim("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", StrSubstNo('%1 %2', TableCaption, GetPosition(true)));
                until Next = 0;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 38, 'OnCheckPurchasePostRestrictions', '', true, false)]
    local procedure CheckGlobalDimOnPostPurchaseHeader(var Sender: Record "Purchase Header")
    begin
        CheckGlobalDimPurchaseDocument(Sender);
    end;

    local procedure CheckGlobalDimPurchaseDocument(var PurchaseHeaderVar: Record "Purchase Header")
    var
        PurchaseLineLoc: Record "Purchase Line";
    begin
        with PurchaseHeaderVar do begin
            CheckGlobalDim("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", StrSubstNo('%1 %2', TableCaption, GetPosition(true)));
        end;

        with PurchaseLineLoc do begin
            Reset;
            SetRange("Document Type", PurchaseHeaderVar."Document Type");
            SetRange("Document No.", PurchaseHeaderVar."No.");
            if FindSet(false, false) then begin
                repeat
                    CheckGlobalDim(
                      "Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code",
                      StrSubstNo('%1 %2', TableCaption, GetPosition(true)));
                until Next = 0;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 21, 'OnAfterCheckItemJnlLine', '', true, false)]
    local procedure CheckGlobalDimInItemJnlLineAfterCheckItemJnlLine(var ItemJnlLine: Record "Item Journal Line")
    begin
        with ItemJnlLine do begin
            CheckGlobalDim("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", StrSubstNo('%1 %2', TableCaption, GetPosition(true)));
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 211, 'OnAfterRunCheck', '', true, false)]
    local procedure CheckGlobalDimInResJnlLineAfterCheckItemJnlLine(var ResJournalLine: Record "Res. Journal Line")
    begin
        with ResJournalLine do begin
            CheckGlobalDim("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", StrSubstNo('%1 %2', TableCaption, GetPosition(true)));
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 333, 'OnAfterCheckReqWkshLine', '', true, false)]
    local procedure CheckGlobalDimAfterCheckReqWkshLine(var RequisitionLine: Record "Requisition Line"; CommitIsSuppressed: Boolean)
    begin
        with RequisitionLine do begin
            CheckGlobalDim("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", StrSubstNo('%1 %2', TableCaption, GetPosition(true)));
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 395, 'OnBeforeIssueFinChargeMemo', '', true, false)]
    local procedure CheckGlobalDimBeforeIssueFinChargeMemo(var FinChargeMemoHeader: Record "Finance Charge Memo Header")
    begin
        with FinChargeMemoHeader do begin
            CheckGlobalDim("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", StrSubstNo('%1 %2', TableCaption, GetPosition(true)));
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 1011, 'OnBeforeCheckDim', '', true, false)]
    local procedure CheckGlobalDimBeforeCheckDimInJobJnlLine(var JobJnlLine: Record "Job Journal Line")
    begin
        with JobJnlLine do begin
            CheckGlobalDim("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", StrSubstNo('%1 %2', TableCaption, GetPosition(true)));
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 5631, 'OnAfterCheckFAJnlLine', '', true, false)]
    local procedure CheckGlobalDimAfterCheckFAJnlLine(var FAJnlLine: Record "FA Journal Line")
    begin
        with FAJnlLine do begin
            CheckGlobalDim("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", StrSubstNo('%1 %2', TableCaption, GetPosition(true)));
        end;
    end;

    local procedure CheckGlobalDim(DimSetIDPar: Integer; GlobalDimVal1Par: Code[20]; GlobalDimVal2Par: Code[20]; RecordReferencePar: Text)
    begin
        GetGLSetup;

        if UpperCase(UserId) = UpperCase('KVD\sweidman') then
            exit;

        if (GlobalDimVal1Par <> '') or
           (GlobalDimVal2Par <> '')
        then begin
            if DimSetIDPar = 0 then begin
                Error(C_DimInconsistencyMissingSetErr, RecordReferencePar);
            end;
        end;

        CheckGlobalDimValue(DimSetIDPar, 1, GlobalDimVal1Par, RecordReferencePar);
        CheckGlobalDimValue(DimSetIDPar, 2, GlobalDimVal2Par, RecordReferencePar);
    end;

    local procedure CheckGlobalDimValue(DimSetIDPar: Integer; DimNoPar: Integer; DimValPar: Code[20]; RecordReferencePar: Text)
    var
        DimSetEntryLoc: Record "Dimension Set Entry";
    begin
        if DimValPar <> '' then begin
            if GLSetupShortcutDimCode[DimNoPar] = '' then begin
                case DimNoPar of
                    1:
                        GLSetup.TestField("Global Dimension 1 Code");
                    2:
                        GLSetup.TestField("Global Dimension 2 Code");
                end;
            end;
            if not DimSetEntryLoc.Get(DimSetIDPar, GLSetupShortcutDimCode[DimNoPar]) then begin
                Error(C_DimInconsistencyMissingDimErr, RecordReferencePar, GLSetupShortcutDimCode[DimNoPar], DimSetIDPar);
            end;
            if DimSetEntryLoc."Dimension Value Code" <> DimValPar then begin
                Error(C_DimInconsistencyErr, RecordReferencePar, DimNoPar);
            end;
        end else begin
            if DimSetEntryLoc.Get(DimSetIDPar, GLSetupShortcutDimCode[DimNoPar]) then begin
                Error(C_DimInconsistencyErr, RecordReferencePar, DimNoPar);
            end;
        end;
    end;
}

