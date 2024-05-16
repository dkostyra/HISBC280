codeunit 50043 HISExtendHRCockpit
{
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnBeforeConfirmAfterSuccessfulTransfer, '', false, false)]
    local procedure DeleteAfterSAPInsert(var HRCockpit: Record "KVSPSAHR Cockpit"; var Confirmed: Boolean; var IsHandled: Boolean)
    begin
        if not HRCockpit.GetInsertFromSAP() then
            exit;

        Confirmed := true;
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnInitExistingEmployee, '', false, false)]
    local procedure FillSalesPerson(var HRCockpit: Record "KVSPSAHR Cockpit")
    var
        SalespersonPurchaser: Record "Salesperson/Purchaser";
    begin
        if SalespersonPurchaser.Get(HRCockpit."Salesperson Code") then
            HRCockpit."HISE-Mail Purchaser/Salespers." := SalespersonPurchaser."E-Mail";
    end;
}