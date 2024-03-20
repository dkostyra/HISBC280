codeunit 50043 HISExtendHRCockpit
{
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnInitExistingEmployee, '', false, false)]
    local procedure FillSalesPerson(var HRCockpit: Record "KVSPSAHR Cockpit")
    var
        SalespersonPurchaser: Record "Salesperson/Purchaser";
    begin
        IF SalespersonPurchaser.GET(HRCockpit."Salesperson Code") THEN
            HRCockpit."HISE-Mail Purchaser/Salespers." := SalespersonPurchaser."E-Mail";
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAHR Cockpit", KVSPSAOnBeforeHandleConfirm, '', false, false)]
    local procedure DeleteAfterSAPInsert(var HRCockpit: Record "KVSPSAHR Cockpit"; var Confirmed: Boolean; var IsHandled: Boolean)
    begin
        if not HRCockpit.GetInsertFromSAP() then
            exit;

        confirmed := true;
        IsHandled := true;
    end;

}