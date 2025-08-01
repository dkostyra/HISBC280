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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterPostSalesDoc, '', false, false)]
    local procedure "Sales-Post_OnAfterPostSalesDoc"(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20]; CommitIsSuppressed: Boolean; InvtPickPutaway: Boolean; var CustLedgerEntry: Record "Cust. Ledger Entry"; WhseShip: Boolean; WhseReceiv: Boolean; PreviewMode: Boolean)
    var
        SalesOrderPalletLine: Record "HISJob Shipment Pallet Line";
        ShipmentPalletLine: Record "HISJob Shipment Pallet Line";
    begin
        SalesOrderPalletLine.Setrange("Document Type", ShipmentPalletLine."Document Type"::"Sales Order");
        SalesOrderPalletLine.Setrange("Document No.", SalesHeader."No.");
        if SalesOrderPalletLine.FindSet() then
            repeat
                ShipmentPalletLine.Init();
                ShipmentPalletLine.TransferFields(SalesOrderPalletLine);
                ShipmentPalletLine."Document Type" := ShipmentPalletLine."Document Type"::"Sales Shipment";
                ShipmentPalletLine."Document No." := SalesShptHdrNo;
                ShipmentPalletLine.Insert(true);
            until SalesOrderPalletLine.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterDeleteAfterPosting, '', false, false)]
    local procedure "Sales-Post_OnAfterDeleteAfterPosting"(SalesHeader: Record "Sales Header"; SalesInvoiceHeader: Record "Sales Invoice Header"; SalesCrMemoHeader: Record "Sales Cr.Memo Header"; CommitIsSuppressed: Boolean)
    var
        SalesHeaderDeleted: Record "Sales Header";
        SalesOrderPalletLine: Record "HISJob Shipment Pallet Line";
    begin
        if not (SalesHeaderDeleted.get(SalesHeader."Document Type", SalesHeader."No.")) then begin
            SalesOrderPalletLine.setrange("Document Type", SalesOrderPalletLine."Document Type"::"Sales Order");
            SalesOrderPalletLine.setrange("Document No.", SalesHeader."No.");
            SalesOrderPalletLine.DeleteAll();
        end;
    end;
}
