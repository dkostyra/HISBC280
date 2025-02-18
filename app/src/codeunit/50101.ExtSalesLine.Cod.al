codeunit 50101 HISExtSalesLine
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateNoOnCopyFromTempSalesLine, '', false, false)]
    local procedure KeepAdvanceEntryNoOnValidateNoOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        SalesLine."KVSADVEntry No. Advance Entry" := TempSalesLine."KVSADVEntry No. Advance Entry";
        SalesLine."KVSADVEntry No. Planning Entry" := TempSalesLine."KVSADVEntry No. Planning Entry";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnValidateTypeOnCopyFromTempSalesLine, '', false, false)]
    local procedure KeepAdvanceEntryNoOnValidateTypeOnCopyFromTempSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        SalesLine."KVSADVEntry No. Advance Entry" := TempSalesLine."KVSADVEntry No. Advance Entry";
        SalesLine."KVSADVEntry No. Planning Entry" := TempSalesLine."KVSADVEntry No. Planning Entry";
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

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterValidateEvent, "Type", false, false)]

    local procedure ValidateFontStyleOnValidateType(var Rec: Record "Sales Line"; var xRec: Record "Sales Line")
    var
        CompanyInformation: Record "Company Information";
    begin
        CompanyInformation.Get();
        if CompanyInformation.HISMasterDocLayoutVariant <> enum::HISMasterDocLayoutVariant::Warnsysteme then
            exit;
        if rec.Type in [enum::"Sales Line Type"::KVSKBABundle, enum::"Sales Line Type"::KVSKBAEndSubtotalBundle, enum::"Sales Line Type"::KVSKBASubtotal] then
            rec.KVSKBAFontStyle := enum::KVSKBAFontStyle::Bold;

    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Line", OnAfterInitType, '', false, false)]
    local procedure InitFontTypeOnAfterInitType(var SalesLine: Record "Sales Line"; xSalesLine: Record "Sales Line")
    var
        CompanyInformation: Record "Company Information";
    begin
        CompanyInformation.Get();
        if CompanyInformation.HISMasterDocLayoutVariant <> enum::HISMasterDocLayoutVariant::Warnsysteme then
            exit;
        if SalesLine.Type in [enum::"Sales Line Type"::KVSKBABundle, enum::"Sales Line Type"::KVSKBAEndSubtotalBundle, enum::"Sales Line Type"::KVSKBASubtotal] then
            SalesLine.KVSKBAFontStyle := enum::KVSKBAFontStyle::Bold;
    end;
}
