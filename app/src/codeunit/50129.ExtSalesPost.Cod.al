codeunit 50129 "HISExt. Sales-Post"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSASalesPost, KVSPSAOnBeforePostJobJnlForSalesLine, '', false, false)]
    local procedure CheckJobClosingInvoiceUserAllowance(SalesLine: Record "Sales Line")
    var
        Job: Record Job;
        UserSetup: Record "User Setup";
    begin
        if SalesLine."Job No." = '' then
            exit;

        Job.Get(SalesLine."Job No.");
        if not Job."KVSPSAClosing Invoice created" then
            exit;

        UserSetup.Get(UserId());
        UserSetup.TestField("HISEdit Job Sales Correction", true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", OnBeforeConfirmSalesPost, '', false, false)]
    local procedure HIS_OnBeforeConfSalesPost(var SalesHeader: Record "Sales Header"; var HideDialog: Boolean; var IsHandled: Boolean; var DefaultOption: Integer; var PostAndSend: Boolean)
    var
        HisMgt: Codeunit "HIS Management";
    begin
        HisMgt.CheckSalesAmtwithPSP(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnBeforePostSalesDoc, '', false, false)]
    local procedure HIS_OnBeforeSalesPost(var Sender: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var HideProgressWindow: Boolean)
    var
        AuditHeader: Record "HISAudit Header";
    begin
        AuditHeader.SetRange("Document Type", AuditHeader."Document Type"::"Sales Invoice");
        AuditHeader.SetRange("Document No.", SalesHeader."No.");
        AuditHeader.SetRange(Mandatory, true);
        AuditHeader.SetRange(Status, AuditHeader.Status::Open);
        if AuditHeader.FindLast() then
            AuditHeader.TestField(Status, AuditHeader.Status::Released);
    end;

}
