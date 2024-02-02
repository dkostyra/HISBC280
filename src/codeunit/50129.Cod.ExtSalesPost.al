codeunit 50129 "HISExt. Sales-Post"
{
    // HIS.DAKO  2022-10-27  New EventSubscriber "HIS_OnRunOnBeforeFinalizePosting" On CU80 Sales-Post


    trigger OnRun()
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnRunOnBeforeFinalizePosting', '', false, false)]
    local procedure HIS_OnRunOnBeforeFinalizePosting(var SalesHeader: Record "Sales Header"; var SalesShipmentHeader: Record "Sales Shipment Header"; var SalesInvoiceHeader: Record "Sales Invoice Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header"; var ReturnReceiptHeader: Record "Return Receipt Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; CommitIsSuppressed: Boolean)
    var
        lSalesLine: Record "Sales Line";
        lSalesInvLine: Record "Sales Invoice Line";
        lSalesCrMemoLine: Record "Sales Cr.Memo Line";
        AdvancePlanVar: Record "KVSADVAdvance Planning Entry";
    begin
        // Updates References in AdvancePlan
        exit; // !!!
        lSalesLine.SetRange("Document Type", SalesHeader."Document Type");
        lSalesLine.SetRange("Document No.", SalesHeader."No.");
        lSalesLine.SetFilter("KVSADVEntry No. Planning Entry", '<>%1', 0);
        if not lSalesLine.FindSet then
            exit;
        repeat
            if AdvancePlanVar.Get(lSalesLine."KVSADVEntry No. Planning Entry") then begin
                if lSalesLine."Document Type" = lSalesLine."Document Type"::Invoice then begin
                    AdvancePlanVar."Advance Invoice No." := SalesInvoiceHeader."No.";
                    AdvancePlanVar.Modify;
                end;
                if lSalesLine."Document Type" = lSalesLine."Document Type"::"Credit Memo" then begin
                    AdvancePlanVar."Advance Credit Memo No." := SalesCrMemoHeader."No.";
                    AdvancePlanVar.Modify;
                end;
            end;
        until lSalesLine.Next = 0;
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnAfterPostSalesDoc', '', false, false)]
    local procedure HIS_OnAfterPostSalesDoc(var SalesHeader: Record "Sales Header"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; SalesShptHdrNo: Code[20]; RetRcpHdrNo: Code[20]; SalesInvHdrNo: Code[20]; SalesCrMemoHdrNo: Code[20]; CommitIsSuppressed: Boolean; InvtPickPutaway: Boolean)
    var
        lSalesLine: Record "Sales Line";
        lSalesInvLine: Record "Sales Invoice Line";
        lSalesCrMemoLine: Record "Sales Cr.Memo Line";
        AdvancePlanVar: Record "KVSADVAdvance Planning Entry";
    begin
        if SalesInvHdrNo <> '' then begin
            lSalesInvLine.SetRange("Document No.", SalesInvHdrNo);
            lSalesInvLine.SetFilter("KVSADVEntry No. Planning Entry", '<>%1', 0);
            lSalesInvLine.SetFilter(Quantity, '<>%1', 0);

            if lSalesInvLine.FindSet then begin
                repeat
                    if AdvancePlanVar.Get(lSalesInvLine."KVSADVEntry No. Planning Entry") then begin
                        AdvancePlanVar."Advance Invoice No." := SalesInvHdrNo;
                        AdvancePlanVar.Modify;
                    end;

                until lSalesLine.Next = 0;
            end;
        end;
        if SalesCrMemoHdrNo <> '' then begin
            lSalesCrMemoLine.SetRange("Document No.", SalesCrMemoHdrNo);
            lSalesCrMemoLine.SetFilter("KVSADVEntry No. Planning Entry", '<>%1', 0);
            lSalesCrMemoLine.SetFilter(Quantity, '<>%1', 0);
            if lSalesCrMemoLine.FindSet then begin
                repeat
                    if AdvancePlanVar.Get(lSalesCrMemoLine."KVSADVEntry No. Planning Entry") then begin
                        AdvancePlanVar."Advance Credit Memo No." := SalesCrMemoHdrNo;
                        AdvancePlanVar.Modify;
                    end;
                until lSalesCrMemoLine.Next = 0;
            end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, 80, 'OnBeforePostSalesDoc', '', false, false)]
    local procedure HIS_OnBeforeSalesPost(var Sender: Codeunit "Sales-Post"; var SalesHeader: Record "Sales Header"; CommitIsSuppressed: Boolean; PreviewMode: Boolean; var HideProgressWindow: Boolean)
    var
        AuditHeader: Record "HISAudit Header";
    begin
        AuditHeader.SetRange("Document Type", AuditHeader."Document Type"::"Sales Invoice");
        AuditHeader.SetRange("Document No.", SalesHeader."No.");
        AuditHeader.SetRange(Mandatory, true);
        AuditHeader.SetRange(Status, AuditHeader.Status::Open);
        if AuditHeader.FindLast then
            AuditHeader.TestField(Status, AuditHeader.Status::Released);
    end;

    [EventSubscriber(ObjectType::Codeunit, 81, 'OnBeforeConfirmSalesPost', '', false, false)]
    local procedure HIS_OnBeforeConfSalesPost(var SalesHeader: Record "Sales Header"; var HideDialog: Boolean; var IsHandled: Boolean; var DefaultOption: Integer; var PostAndSend: Boolean)
    var
        HisMgt: Codeunit "HIS Management";
    begin
        // HIS.DAKO++
        HisMgt.CheckSalesAmtwithPSP(SalesHeader);
        // HIS.DAKO--
    end;
}

