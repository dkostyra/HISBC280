codeunit 50074 "HISExt. Release Sales Document"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS110  2020-08-13  DAKO    KT1281       Check SalesLine Printing
    // 002 HIS126  2020-10-13  DAKO    KT1296       Check Customer Reference


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 414, 'OnBeforeCheckCustomerCreated', '', false, false)]
    local procedure CheckCustomerReferenceBeforeCheckCustomerCreated(var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    var
        HISManagementLoc: Codeunit "HIS Management";
    begin
        // HIS126.DAKO++
        HISManagementLoc.CheckCustomerReference(SalesHeader);
        // HIS126.DAKO--
    end;

    [EventSubscriber(ObjectType::Codeunit, 414, 'OnCodeOnAfterCheck', '', false, false)]
    local procedure CheckSalesLinePrintingCodeOnAfterCheck(SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line"; var LinesWereModified: Boolean)
    var
        HISManagementLoc: Codeunit "HIS Management";
    begin
        // HIS110.DAKO++
        HISManagementLoc.CheckSalesLinePrinting(SalesHeader);
        // HIS110.DAKO--
    end;

    [EventSubscriber(ObjectType::Codeunit, 414, 'OnBeforeReleaseSalesDoc', '', false, false)]
    [Scope('Internal')]
    procedure CheckSalesAmountwithPSP(var SalesHeader: Record "Sales Header"; PreviewMode: Boolean)
    var
        HISManagementLoc: Codeunit "HIS Management";
    begin
        // HIS.DAKO++
        HISManagementLoc.CheckSalesAmtwithPSP(SalesHeader);
        // HIS.DAKO--
    end;
}

