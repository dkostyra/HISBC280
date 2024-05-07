codeunit 50101 "HISExt. Sales Line"
{
    var
        DimensionManagement: Codeunit DimensionManagement;

    local procedure GetFAPostingDim(var SalesLineVar: Record "Sales Line")
    var
        FAPostingDimLoc: Record "HISFA Posting Type Dimensions";
    begin
        if SalesLineVar.Type = SalesLineVar.Type::"Fixed Asset" then
            FAPostingDimLoc.AssignFAPostingDim(FAPostingDimLoc."FA Posting Type"::Disposal,
              false, SalesLineVar."Dimension Set ID");
        DimensionManagement.UpdateGlobalDimFromDimSetID(SalesLineVar."Dimension Set ID", SalesLineVar."Shortcut Dimension 1 Code", SalesLineVar."Shortcut Dimension 2 Code");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "No.", false, false)]
    local procedure GetFAPostingDimAfterValidateNo(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    begin
        if Rec."No." = '' then
            exit;

        GetFAPostingDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnBeforeInsertEvent, '', false, false)]
    local procedure GetFAPostingDimBeforeInsertSalesLine(var Rec: Record "Sales Line"; RunTrigger: Boolean)
    begin
        if not RunTrigger then
            exit;

        GetFAPostingDim(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateNoOnCopyFromTempSalesLine, '', false, false)]
    local procedure KeepAdvanceEntryNoOnValidateNoOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        // TODO : KUMA Advance
        // HIS445.DAKO++
        // SalesLine."Entry No. Advance Entry" := TempSalesLine."Entry No. Advance Entry";
        // SalesLine."Entry No. Planning Entry" := TempSalesLine."Entry No. Planning Entry";
        // HIS445.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateTypeOnCopyFromTempSalesLine, '', false, false)]
    local procedure KeepAdvanceEntryNoOnValidateTypeOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        // HIS445.DAKO++
        // TODO : KUMA Advance
        // SalesLine."Entry No. Advance Entry" := TempSalesLine."Entry No. Advance Entry";
        // SalesLine."Entry No. Planning Entry" := TempSalesLine."Entry No. Planning Entry";
        // HIS445.DAKO--
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBASalesLib, OnBeforeCheckPrintLineInTabSalesLine, '', false, false)]
    local procedure SkipPrintLineCheckOnBeforeCheckPrintLineInTabSalesLine(var IsHandled: Boolean)
    var
        SalesSetup: Record "Sales & Receivables Setup";
    begin
        SalesSetup.SetLoadFields(HISAllownottoprintSalesLines);
        SalesSetup.Get();
        if SalesSetup.HISAllownottoprintSalesLines then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "KVSPSATo-Do No.", false, false)]
    local procedure TransferCustomerReferenceNoOnAfterValidateToDoNoInSalesLine(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        if Rec.IsTemporary then
            exit;

        JobBudgetLine.SetCurrentKey("To-Do No.", Active);
        JobBudgetLine.SetRange("Job No.", Rec."Job No.");
        JobBudgetLine.SetRange("To-Do No.", Rec."KVSPSATo-Do No.");
        JobBudgetLine.SetRange(Active, true);
        JobBudgetLine.SetLoadFields("HISCustomer Reference");
        if JobBudgetLine.FindLast() then
            Rec."HISCustomer Reference" := JobBudgetLine."HISCustomer Reference";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "Job No.", false, false)]
    local procedure ValidateProdCommGrpCodeOnAfterValidateJobNoInSalesLine(var Rec: Record "Sales Line"; var xRec: Record "Sales Line"; CurrFieldNo: Integer)
    var
        Job: Record Job;
        SalesSetup: Record "Sales & Receivables Setup";
        UserSetup: Record "User Setup";
    begin
        if Rec.IsTemporary then
            exit;

        SalesSetup.Get();
        if SalesSetup."HISUse Job Commission Grp." then
            if Rec."Job No." <> xRec."Job No." then begin
                Job.Get(Rec."Job No.");
                Rec.Validate(KVSKBAProductCommGrpCode, Job."HISProduct Comm. Grp. Code");
            end;
    end;
}
