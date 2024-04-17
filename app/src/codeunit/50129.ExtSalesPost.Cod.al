codeunit 50129 "HISExt. Sales-Post"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnRunOnBeforeFinalizePosting, '', false, false)]
    local procedure HIS_OnRunOnBeforeFinalizePosting(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var ReturnReceiptHeader: Record "Return Receipt Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; CommitIsSuppressed: Boolean)
    var
        AdvancePlanVar: Record "KVSADVAdvance Planning Entry";
        lSalesLine: Record "Sales Line";
    begin
        // Updates References in AdvancePlan
        exit; // !!!
        lSalesLine.SetRange("Document Type", SalesHeader."Document Type");
        lSalesLine.SetRange("Document No.", SalesHeader."No.");
        lSalesLine.SetFilter("KVSADVEntry No. Planning Entry", '<>%1', 0);
        if not lSalesLine.FindSet() then
            exit;
        repeat
            if AdvancePlanVar.Get(lSalesLine."KVSADVEntry No. Planning Entry") then begin
                if lSalesLine."Document Type" = lSalesLine."Document Type"::Invoice then begin
                    AdvancePlanVar."Advance Invoice No." := SalesInvoiceHeader."No.";
                    AdvancePlanVar.Modify();
                end;
                if lSalesLine."Document Type" = lSalesLine."Document Type"::"Credit Memo" then begin
                    AdvancePlanVar."HISAdvance Credit Memo No." := SalesCrMemoHeader."No.";
                    AdvancePlanVar.Modify();
                end;
            end;
        until lSalesLine.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", OnAfterPostSalesDoc, '', false, false)]
    local procedure HIS_OnAfterPostSalesDoc(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20]; CommitIsSuppressed: Boolean; InvtPickPutaway: Boolean)
    var
        AdvancePlanVar: Record "KVSADVAdvance Planning Entry";
        lSalesCrMemoLine: Record "Sales Cr.Memo Line";
        lSalesInvLine: Record "Sales Invoice Line";
        lSalesLine: Record "Sales Line";
    begin
        if SalesInvHdrNo <> '' then begin
            lSalesInvLine.SetRange("Document No.", SalesInvHdrNo);
            lSalesInvLine.SetFilter("KVSADVEntry No. Planning Entry", '<>%1', 0);
            lSalesInvLine.SetFilter(Quantity, '<>%1', 0);

            if lSalesInvLine.FindSet() then
                repeat
                    if AdvancePlanVar.Get(lSalesInvLine."KVSADVEntry No. Planning Entry") then begin
                        AdvancePlanVar."Advance Invoice No." := SalesInvHdrNo;
                        AdvancePlanVar.Modify();
                    end;
                until lSalesLine.Next() = 0;
        end;
        if SalesCrMemoHdrNo <> '' then begin
            lSalesCrMemoLine.SetRange("Document No.", SalesCrMemoHdrNo);
            lSalesCrMemoLine.SetFilter("KVSADVEntry No. Planning Entry", '<>%1', 0);
            lSalesCrMemoLine.SetFilter(Quantity, '<>%1', 0);
            if lSalesCrMemoLine.FindSet() then
                repeat
                    if AdvancePlanVar.Get(lSalesCrMemoLine."KVSADVEntry No. Planning Entry") then begin
                        AdvancePlanVar."HISAdvance Credit Memo No." := SalesCrMemoHdrNo;
                        AdvancePlanVar.Modify();
                    end;
                until lSalesCrMemoLine.Next() = 0;
        end;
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

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post (Yes/No)", OnBeforeConfirmSalesPost, '', false, false)]
    local procedure HIS_OnBeforeConfSalesPost(var SalesHeader: Record "Sales Header"; var HideDialog: Boolean; var IsHandled: Boolean; var DefaultOption: Integer; var PostAndSend: Boolean)
    var
        HisMgt: Codeunit "HIS Management";
    begin
        HisMgt.CheckSalesAmtwithPSP(SalesHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSASalesPost, KVSPSAOnBeforePostJobJnlForSalesLine, '', false, false)]
    local procedure CheckJobClosingInvoiceUserAllowance(SalesLine: Record "Sales Line")
    var
        Job: Record Job;
        UserSetup: Record "User Setup";
    begin
        if SalesLine."Job No." = '' then
            exit;

        Job.GET(SalesLine."Job No.");
        if not Job."KVSPSAClosing Invoice created" then
            exit;

        UserSetup.GET(USERID());
        UserSetup.TESTFIELD("HISEdit Job Sales Correction", TRUE);
    end;
}
