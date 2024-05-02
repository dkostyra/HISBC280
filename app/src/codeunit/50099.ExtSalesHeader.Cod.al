codeunit 50099 HISExtSalesHeader
{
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

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnBeforeSalesLineInsert, '', false, false)]
    local procedure SetAdditionalFieldsOnBeforeSalesLineInsert(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        if SalesLine.IsTemporary then
            exit;
        if SalesLine.Type = SalesLine.Type::" " then
            exit;
        SalesLine."HISCustomer Reference" := TempSalesLine."HISCustomer Reference";

        // HIS445.DAKO++
        // TODO : Kuma Advance
        // SalesLine."Entry No. Advance Entry" := TempSalesLine."Entry No. Advance Entry";
        // SalesLine."Entry No. Planning Entry" := TempSalesLine."Entry No. Planning Entry";
        // if (SalesLine."Entry No. Planning Entry" <> 0) or (SalesLine."Entry No. Advance Entry" <> 0) then begin
        //     SalesLine.Description := TempSalesLine.Description;
        //     SalesLine."Description 2" := TempSalesLine."Description 2";
        // end;
        // HIS445.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnRecreateSalesLinesOnBeforeConfirm, '', false, false)]
    local procedure HISSetCheckAdvOnRecreateSalesLinesOnBeforeConfirm(var SalesHeader: Record "Sales Header")
    var
        HISSingleInstanceMgt: Codeunit HISSingleInstanceManagement;
    begin
        if SalesHeader.IsTemporary then
            exit;
        HISSingleInstanceMgt.SetCheckAdvOnRecreateSalesLines(true);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", OnAfterRecreateSalesLines, '', false, false)]
    local procedure HISSetCheckAdvOnAfterRecreateSalesLines(var SalesHeader: Record "Sales Header")
    var
        HISSingleInstanceMgt: Codeunit HISSingleInstanceManagement;
    begin
        if SalesHeader.IsTemporary then
            exit;
        HISSingleInstanceMgt.SetCheckAdvOnRecreateSalesLines(false);
    end;


}
