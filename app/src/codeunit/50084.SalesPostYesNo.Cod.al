codeunit 50084 HISSalesPostYesNo
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", OnAfterConfirmPost, '', false, false)]
    local procedure CheckPrintingAndAdvance(var SalesHeader: Record "Sales Header")
    var
        SalesReceivablesSetup: Record "Sales & Receivables Setup";
        AdvanceManagement: Codeunit HISAdvanceManagement;
        HISManagement: Codeunit "HIS Management";
        NoPlanEntryNoMsg: Label 'Please assign Field Entry No. Planning Entry.';
    begin
        if not (SalesHeader."Document Type" in [Enum::"Sales Document Type"::Order, Enum::"Sales Document Type"::"Return Order"]) then
            HISManagement.CheckSalesLinePrinting(SalesHeader);

        if SalesHeader."KVSADVAdvance Document Type" = SalesHeader."KVSADVAdvance Document Type"::AdvInvoice then begin
            SalesReceivablesSetup.Get();
            if SalesReceivablesSetup."HISAdvance Entry mandatory" then
                if not AdvanceManagement.CheckPlanEntryNo(SalesHeader) then begin
                    Message(NoPlanEntryNoMsg);
                    exit;
                end;
        end;
    end;
}