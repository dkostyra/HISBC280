codeunit 50063 "HISExt. Purch.-Get Receipt"
{
    var
        UpdateDifferingValueQst: Label 'The Order Field %1 %2 is different to existing Value %3. Do you want to update Invoice Header?';

    [EventSubscriber(ObjectType::Table, Database::"Purch. Rcpt. Line", OnAfterCopyFromPurchRcptLine, '', false, false)]
    local procedure CreateDCRelationShipAfterCopyFromPurchRcptLine(var PurchaseLine: Record "Purchase Line"; PurchRcptLine: Record "Purch. Rcpt. Line")
    var
        CDCPurchaseLineRelationshipLoc: Record "CDC Purchase Line Relationship";
        HISConvertEnum: Codeunit HISConvertEnum;
    begin
        if PurchaseLine."Document Type" <> PurchaseLine."Document Type"::Invoice then begin
            CDCPurchaseLineRelationshipLoc.Init();
            //CDCPurchaseLineRelationshipLoc."Document Type" := HISConvertEnum.ConvertFromPurchDocTypeToDocCAptDocTypeOption(PurchaseLine."Document Type");
            CDCPurchaseLineRelationshipLoc."Document Type" := PurchaseLine."Document Type";
            CDCPurchaseLineRelationshipLoc."Document No." := PurchaseLine."Document No.";
            CDCPurchaseLineRelationshipLoc."Document Line No." := PurchaseLine."Line No.";
            CDCPurchaseLineRelationshipLoc."Related Document Type" := CDCPurchaseLineRelationshipLoc."Document Type"::Order;
            CDCPurchaseLineRelationshipLoc."Related Document No." := PurchRcptLine."Order No.";
            CDCPurchaseLineRelationshipLoc."Related Line No." := PurchRcptLine."Order Line No.";
            CDCPurchaseLineRelationshipLoc.Insert();
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Get Receipt", OnBeforeTransferLineToPurchaseDoc, '', false, false)]
    local procedure UpdateSeveralFieldsFromOrderBeforeTransferLineToPurchaseDoc(var PurchRcptHeader: Record "Purch. Rcpt. Header"; var PurchRcptLine: Record "Purch. Rcpt. Line"; var PurchaseHeader: Record "Purchase Header"; var TransferLine: Boolean)
    var
        OrderPurchaseHeaderLoc: Record "Purchase Header";
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        //HIS359.DAKO++
        if not TransferLine then
            exit;

        if not OrderPurchaseHeaderLoc.Get(OrderPurchaseHeaderLoc."Document Type"::Order, PurchRcptHeader."Order No.") then
            exit;

        PurchSetup.Get();

        // Purchase Order Type
        if PurchaseHeader.KVSKBAPurchaseOrderType = '' then
            PurchaseHeader.KVSKBAPurchaseOrderType := OrderPurchaseHeaderLoc.KVSKBAPurchaseOrderType
        else
            if PurchSetup.HISGetRcptLinesOrderCompare then
                if OrderPurchaseHeaderLoc.KVSKBAPurchaseOrderType <> PurchaseHeader.KVSKBAPurchaseOrderType then
                    if Confirm(UpdateDifferingValueQst, true, OrderPurchaseHeaderLoc.FieldCaption(KVSKBAPurchaseOrderType), OrderPurchaseHeaderLoc.KVSKBAPurchaseOrderType, PurchaseHeader.KVSKBAPurchaseOrderType) then
                        PurchaseHeader.KVSKBAPurchaseOrderType := OrderPurchaseHeaderLoc.KVSKBAPurchaseOrderType;

        // Location Code
        if PurchaseHeader."Location Code" = '' then
            PurchaseHeader."Location Code" := OrderPurchaseHeaderLoc."Location Code"
        else
            if PurchSetup.HISGetRcptLinesOrderCompare then
                if OrderPurchaseHeaderLoc."Location Code" <> PurchaseHeader."Location Code" then
                    if Confirm(UpdateDifferingValueQst, true, OrderPurchaseHeaderLoc.FieldCaption("Location Code"), OrderPurchaseHeaderLoc."Location Code", PurchaseHeader."Location Code") then
                        PurchaseHeader."Location Code" := OrderPurchaseHeaderLoc."Location Code";

        // Purchaser Code
        if PurchaseHeader."Purchaser Code" = '' then
            PurchaseHeader."Purchaser Code" := OrderPurchaseHeaderLoc."Purchaser Code"
        else
            if PurchSetup.HISGetRcptLinesOrderCompare then
                if OrderPurchaseHeaderLoc."Purchaser Code" <> PurchaseHeader."Purchaser Code" then
                    if Confirm(UpdateDifferingValueQst, true, OrderPurchaseHeaderLoc.FieldCaption("Purchaser Code"), OrderPurchaseHeaderLoc."Purchaser Code", PurchaseHeader."Purchaser Code") then
                        PurchaseHeader."Purchaser Code" := OrderPurchaseHeaderLoc."Purchaser Code";

        PurchaseHeader.Modify(false);
    end;
}
