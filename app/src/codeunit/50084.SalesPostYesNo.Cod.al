codeunit 50084 HISSalesPostYesNo
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", OnAfterConfirmPost, '', false, false)]
    local procedure CheckPrintingAndAdvance(var SalesHeader: Record "Sales Header")
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        SalesLine: Record "Sales Line";
        HISManagement: Codeunit "HIS Management";
        NoPlanEntryNoErr: Label 'Please assign Field %1.';
    begin
        if not (SalesHeader."Document Type" in [Enum::"Sales Document Type"::Order, Enum::"Sales Document Type"::"Return Order"]) then
            HISManagement.CheckSalesLinePrinting(SalesHeader);

        if SalesHeader."KVSADVAdvance Document Type" <> SalesHeader."KVSADVAdvance Document Type"::AdvInvoice then
            exit;

        SalesReceivablesSetup.Get();
        if not SalesReceivablesSetup."HISAdvance Entry mandatory" then
            exit;

        if not AreSalesLinesWithoutAdvancePlanningEntryExisting(SalesHeader) then
            Error(NoPlanEntryNoErr, SalesLine.FieldCaption("KVSADVEntry No. Planning Entry"));
    end;

    local procedure AreSalesLinesWithoutAdvancePlanningEntryExisting(SalesHeader: Record "Sales Header"): Boolean;
    var
        SalesLine: Record "Sales Line";
    begin
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange("KVSADVEntry No. Planning Entry", 0);
        SalesLine.SetFilter(Type, '<>%1', Enum::"Sales Line Type"::" ");
        SalesLine.SetFilter("No.", '<>%1', '');
        exit(SalesLine.IsEmpty());
    end;
}