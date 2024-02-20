codeunit 50074 "HISExt. Release Sales Document"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnBeforeCheckCustomerCreated', '', false, false)]
    local procedure CheckCustomerReferenceBeforeCheckCustomerCreated(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        HISManagementLoc: Codeunit "HIS Management";
    begin
        // HIS126.DAKO++
        HISManagementLoc.CheckCustomerReference(SalesHeader);
        // HIS126.DAKO--
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnCodeOnAfterCheck', '', false, false)]
    local procedure CheckSalesLinePrintingCodeOnAfterCheck(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var LinesWereModified: Boolean)
    var
        HISManagementLoc: Codeunit "HIS Management";
    begin
        // HIS110.DAKO++
        HISManagementLoc.CheckSalesLinePrinting(SalesHeader);
        // HIS110.DAKO--
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Release Sales Document", 'OnBeforeReleaseSalesDoc', '', false, false)]
    internal procedure CheckSalesAmountwithPSP(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        HISManagementLoc: Codeunit "HIS Management";
    begin
        // HIS.DAKO++
        HISManagementLoc.CheckSalesAmtwithPSP(SalesHeader);
        // HIS.DAKO--
    end;
}
