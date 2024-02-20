codeunit 50099 "HISExt. Sales Header"
{
    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnAfterUpdateSellToCust', '', false, false)]
    local procedure OnUpdateSellToCust(var SalesHeader: Record "Sales Header"; Contact: Record Contact)
    begin
        // HIS468.DAKO++
        if Contact.Type = Contact.Type::Company then
            SalesHeader."HISCompany Contact No." := Contact."No."
        else
            SalesHeader."HISCompany Contact No." := Contact."Company No.";
        // HIS468.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, Database::"Sales Header", 'OnBeforeSalesLineInsert', '', false, false)]
    local procedure OnCreateSalesLine(var SalesLine: Record "Sales Line"; var TempSalesLine: Record "Sales Line" temporary)
    begin
        if SalesLine.Type = SalesLine.Type::" " then
            exit;
        // HIS146.DAKO++
        SalesLine."HISCustomer Reference" := TempSalesLine."HISCustomer Reference";
        // HIS146.DAKO--
        // HIS445.DAKO++
        // ToDo : Advance
        // SalesLine."Entry No. Advance Entry" := TempSalesLine."Entry No. Advance Entry";
        // SalesLine."Entry No. Planning Entry" := TempSalesLine."Entry No. Planning Entry";
        // if (SalesLine."Entry No. Planning Entry" <> 0) or (SalesLine."Entry No. Advance Entry" <> 0) then begin
        //     SalesLine.Description := TempSalesLine.Description;
        //     SalesLine."Description 2" := TempSalesLine."Description 2";
        // end;
        // HIS445.DAKO--
    end;
}
