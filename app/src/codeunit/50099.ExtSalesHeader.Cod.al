codeunit 50099 HISExtSalesHeader
{

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeSalesLineInsert, '', false, false)]
    local procedure SetAdditionalFieldsOnBeforeSalesLineInsert(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        if SalesLine.IsTemporary then
            exit;
        if SalesLine.Type = SalesLine.Type::" " then
            exit;
        SalesLine."HISCustomer Reference" := TempSalesLine."HISCustomer Reference";

        SalesLine."KVSADVEntry No. Advance Entry" := TempSalesLine."KVSADVEntry No. Advance Entry";
        SalesLine."KVSADVEntry No. Planning Entry" := TempSalesLine."KVSADVEntry No. Planning Entry";
        if (SalesLine."KVSADVEntry No. Planning Entry" <> 0) or
            (SalesLine."KVSADVEntry No. Advance Entry" <> 0)
        then begin
            SalesLine.Description := TempSalesLine.Description;
            SalesLine."Description 2" := TempSalesLine."Description 2";
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterUpdateSellToCust, '', false, false)]
    local procedure SetHISCompanyContactNoOnAfterUpdateSellToCust(var SalesHeader: Record "Sales Header"; Contact: Record Contact)
    begin
        if SalesHeader.IsTemporary then
            exit;
        if Contact.Type = Contact.Type::Company then
            SalesHeader."HISCompany Contact No." := Contact."No."
        else
            SalesHeader."HISCompany Contact No." := Contact."Company No.";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterValidateEvent, KVSKBASalesOrderType, false, false)]
    local procedure ValidateGSGOrderTypeOnAfterValidateSalesOrderTypeInSalesHeader(var Rec: Record "Sales Header")
    var
        SalesOrderType: Record KVSKBASalesOrderType;
    begin
        SalesOrderType.Get(Rec.KVSKBASalesOrderType);
        Rec.Validate(GSG_OrderType, SalesOrderType.HISHandymanOrderType);
    end;
}
