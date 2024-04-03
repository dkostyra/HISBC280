codeunit 50052 HISPurchaseQuotePage
{
    [EventSubscriber(ObjectType::Page, Page::"Purchase Quote", OnAfterValidateShipToOptions, '', false, false)]
    local procedure ClearAllFields(ShipToOptions: Option; var PurchaseHeader: Record "Purchase Header")
    var
        CopyOfShipToOptions: Option "Default (Company Address)",Location,"Custom Address";
    begin
        IF ShipToOptions = CopyOfShipToOptions::"Custom Address" THEN
            ClearFieldsOnValidateShippingOption(PurchaseHeader);
    end;

    local procedure ClearFieldsOnValidateShippingOption(PurchaseHeader: REcord "Purchase Header")
    var
        KeepShippingAddressQst: Label 'Do you want to keep then existing Shipping Address?';
    begin
        if (PurchaseHeader."Ship-to Name" = '') and
           (PurchaseHeader."Ship-to Address" = '') and
           (PurchaseHeader."Ship-to Contact" = '')
        then
            exit;

        if Confirm(KeepShippingAddressQst, true) then
            exit;

        PurchaseHeader."Ship-to Name" := '';
        PurchaseHeader."Ship-to Name 2" := '';
        PurchaseHeader."Ship-to Address" := '';
        PurchaseHeader."Ship-to Address 2" := '';
        PurchaseHeader."Ship-to Post Code" := '';
        PurchaseHeader."Ship-to City" := '';
        PurchaseHeader."Ship-to Country/Region Code" := '';
        PurchaseHeader."Ship-to County" := '';
        PurchaseHeader."Ship-to Contact" := '';
    end;
}