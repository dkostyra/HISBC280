codeunit 50074 HISExtReleaseSalesDocument
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnBeforeCheckCustomerCreated, '', false, false)]
    local procedure CheckCustomerReferenceBeforeCheckCustomerCreated(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        HISManagementLoc: Codeunit HISManagement;
    begin
        HISManagementLoc.CheckCustomerReference(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnBeforeReleaseSalesDoc, '', false, false)]
    local procedure CheckSalesAmountwithPSP(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        HISManagementLoc: Codeunit HISManagement;
    begin
        HISManagementLoc.CheckSalesAmtwithPSP(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", OnCodeOnAfterCheck, '', false, false)]
    local procedure CheckSalesLinePrintingCodeOnAfterCheck(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var LinesWereModified: Boolean)
    var
        HISManagementLoc: Codeunit HISManagement;
    begin
        HISManagementLoc.CheckSalesLinePrinting(SalesHeader);
    end;
}
