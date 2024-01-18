codeunit 50063 "HISExt. Purch.-Get Receipt"
{
    // 001 HIS282  2021-06-15  DAKO  200052119  Transfer "Purchase Order Type"
    // 002 HIS359  2021-11-15  DAKO  200061357  Transfer "Location Code", "Purchaser Code"


    trigger OnRun()
    begin
    end;

    var
        UpdateDifferingValueQst: Label 'The Order Field %1 %2 is different to existing Value %3. Do you want to update Invoice Header?';

    [EventSubscriber(ObjectType::Codeunit, 74, 'OnBeforeTransferLineToPurchaseDoc', '', false, false)]
    local procedure UpdateSeveralFieldsFromOrderBeforeTransferLineToPurchaseDoc(var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchaseHeader: Record "Purchase Header"; var TransferLine: Boolean)
    var
        OrderPurchaseHeaderLoc: Record "Purchase Header";
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        //HIS359.DAKO++
        if not TransferLine then begin
            exit;
        end;

        if not OrderPurchaseHeaderLoc.Get(OrderPurchaseHeaderLoc."Document Type"::Order, PurchRcptHeader."Order No.") then begin
            exit;
        end;

        PurchSetup.Get;

        // Purchase Order Type
        if PurchaseHeader."Purchase Order Type" = '' then begin
            PurchaseHeader."Purchase Order Type" := OrderPurchaseHeaderLoc."Purchase Order Type";
        end else
            if PurchSetup."Get Rcpt. Lines Order Compare" then
                if OrderPurchaseHeaderLoc."Purchase Order Type" <> PurchaseHeader."Purchase Order Type" then
                    if Confirm(UpdateDifferingValueQst, true, OrderPurchaseHeaderLoc.FieldCaption("Purchase Order Type"), OrderPurchaseHeaderLoc."Purchase Order Type", PurchaseHeader."Purchase Order Type") then
                        PurchaseHeader."Purchase Order Type" := OrderPurchaseHeaderLoc."Purchase Order Type";

        // Location Code
        if PurchaseHeader."Location Code" = '' then begin
            PurchaseHeader."Location Code" := OrderPurchaseHeaderLoc."Location Code";
        end else
            if PurchSetup."Get Rcpt. Lines Order Compare" then
                if OrderPurchaseHeaderLoc."Location Code" <> PurchaseHeader."Location Code" then
                    if Confirm(UpdateDifferingValueQst, true, OrderPurchaseHeaderLoc.FieldCaption("Location Code"), OrderPurchaseHeaderLoc."Location Code", PurchaseHeader."Location Code") then
                        PurchaseHeader."Location Code" := OrderPurchaseHeaderLoc."Location Code";

        // Purchaser Code
        if PurchaseHeader."Purchaser Code" = '' then begin
            PurchaseHeader."Purchaser Code" := OrderPurchaseHeaderLoc."Purchaser Code";
        end else
            if PurchSetup."Get Rcpt. Lines Order Compare" then
                if OrderPurchaseHeaderLoc."Purchaser Code" <> PurchaseHeader."Purchaser Code" then
                    if Confirm(UpdateDifferingValueQst, true, OrderPurchaseHeaderLoc.FieldCaption("Purchaser Code"), OrderPurchaseHeaderLoc."Purchaser Code", PurchaseHeader."Purchaser Code") then
                        PurchaseHeader."Purchaser Code" := OrderPurchaseHeaderLoc."Purchaser Code";

        PurchaseHeader.Modify(false);
        //HIS359.DAKO--
    end;

    [EventSubscriber(ObjectType::Table, 121, 'OnAfterCopyFromPurchRcptLine', '', false, false)]
    local procedure CreateDCRelationShipAfterCopyFromPurchRcptLine(var PurchaseLine: Record "Purchase Line"; PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        CDCPurchaseLineRelationshipLoc: Record "CDC Purchase Line Relationship";
    begin
        //HIS359.DAKO++
        if PurchaseLine."Document Type" <> PurchaseLine."Document Type"::Invoice then begin
            CDCPurchaseLineRelationshipLoc.Init;
            CDCPurchaseLineRelationshipLoc."Document Type" := PurchaseLine."Document Type";
            CDCPurchaseLineRelationshipLoc."Document No." := PurchaseLine."Document No.";
            CDCPurchaseLineRelationshipLoc."Document Line No." := PurchaseLine."Line No.";
            CDCPurchaseLineRelationshipLoc."Related Document Type" := CDCPurchaseLineRelationshipLoc."Document Type"::Order;
            CDCPurchaseLineRelationshipLoc."Related Document No." := PurchRcptLine."Order No.";
            CDCPurchaseLineRelationshipLoc."Related Line No." := PurchRcptLine."Order Line No.";
            CDCPurchaseLineRelationshipLoc.Insert;
        end;
        //HIS359.DAKO--
    end;
}

