codeunit 50086 HISReqWkshMakeOrder
{
    local procedure TransferAddressCodes(RequisitionLine: Record "Requisition Line"; var OrderPurchaseHeader: Record "Purchase Header"): Boolean;
    begin
        OrderPurchaseHeader.Validate("KVSPSAJob No.", RequisitionLine."KVSPSAJob No.");
        if (RequisitionLine."HISShip-to Customer No." = '') and
            (RequisitionLine."HISShip-to Vendor No." = '')
        then
            exit(false);

        if RequisitionLine."HISShip-to Customer No." <> '' then begin
            OrderPurchaseHeader.Validate("HISShip-to Customer No.", RequisitionLine."HISShip-to Customer No.");
            if RequisitionLine."HISShip-to Customer Address" <> '' then
                OrderPurchaseHeader.Validate("HISShip-toCustomerAddress Code", RequisitionLine."HISShip-to Customer Address");
        end;
        if RequisitionLine."HISShip-to Vendor No." <> '' then begin
            OrderPurchaseHeader.Validate("HISShip-to Vendor No.", RequisitionLine."HISShip-to Vendor No.");
            if RequisitionLine."HISShip-to Vendor Address" <> '' then
                OrderPurchaseHeader.Validate("HISShip-to Vendor Address Code", RequisitionLine."HISShip-to Vendor Address");
        end;
        exit(true);
    end;

    local procedure TransferFieldsToPurchaseHeader(pReqLine: Record "Requisition Line"; var pPurchOrderLine: Record "Purchase Line"; var pPurchOrderHeader: Record "Purchase Header");
    begin
        if (pPurchOrderLine."Variant Code" = '') and (pReqLine."Variant Code" <> '') then
            pPurchOrderLine.Validate("Variant Code", pReqLine."Variant Code");
        pPurchOrderLine."HISCustomer Reference" := pReqLine."HISCustomer Reference";
        if (pPurchOrderHeader."HISCustomer Reference" = '') and (pReqLine."HISCustomer Reference" <> '') then begin
            pPurchOrderHeader."HISCustomer Reference" := pReqLine."HISCustomer Reference";
            pPurchOrderHeader.Modify();
        end;
        pPurchOrderLine."HISCauser of Demand" := pReqLine."HISCauser of Demand";
        if pReqLine."HISShipment Method Code" <> '' then begin
            pPurchOrderHeader."Shipment Method Code" := pReqLine."HISShipment Method Code";
            pPurchOrderHeader.Modify();
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", OnBeforeCheckInsertFinalizePurchaseOrderHeader, '', false, false)]
    local procedure CheckShippingFieldsBeforeCheckInsertFinalizePurchaseOrderHeader(var PurchaseHeader: Record "Purchase Header"; RequisitionLine: Record "Requisition Line"; var CheckInsert: Boolean)
    begin
        if CheckInsert then
            exit;

        CheckInsert :=
            (PurchaseHeader."HISShip-to Vendor No." <> RequisitionLine."HISShip-to Vendor No.") or
            (PurchaseHeader."HISShip-to Vendor Address Code" <> RequisitionLine."HISShip-to Vendor Address") or
            (PurchaseHeader."HISShip-to Customer No." <> RequisitionLine."HISShip-to Customer No.") or
            (PurchaseHeader."HISShip-toCustomerAddress Code" <> RequisitionLine."HISShip-to Customer Address")
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", OnBeforeSetReqLineSortingKey, '', false, false)]
    local procedure SetMySorting(var RequisitionLine: Record "Requisition Line"; var IsHandled: Boolean)
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
    begin
        if IsHandled then
            exit;

        PurchasesPayablesSetup.Get();

        IsHandled := true;
        if PurchasesPayablesSetup."HISReq. create Order per Job" then
            RequisitionLine.SetCurrentKey(
                "Worksheet Template Name", "Journal Batch Name", "KVSPSAJob No.", "Vendor No.",
                "Sell-to Customer No.", "Ship-to Code", "Order Address Code", "HISShip-to Vendor No.", "HISShip-to Vendor Address",
                "HISShip-to Customer No.", "HISShip-to Customer Address", "Currency Code", "Ref. Order Type", "Ref. Order Status", "Ref. Order No.",
                "Location Code", "Transfer-from Code")
        else
            RequisitionLine.SetCurrentKey(
                "Worksheet Template Name", "Journal Batch Name", "Vendor No.",
                "Sell-to Customer No.", "Ship-to Code", "Order Address Code", "HISShip-to Vendor No.", "HISShip-to Vendor Address",
                "HISShip-to Customer No.", "HISShip-to Customer Address", "Currency Code", "Ref. Order Type", "Ref. Order Status", "Ref. Order No.",
                "Location Code", "Transfer-from Code");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", OnFinalizeOrderHeaderOnAfterSetFiltersForNonRecurringReqLine, '', false, false)]
    local procedure SetShippingFieldsFilter(var RequisitionLine: Record "Requisition Line"; PurchaseHeader: Record "Purchase Header")
    begin
        RequisitionLine.SetRange("HISShip-to Customer No.", PurchaseHeader."HISShip-to Customer No.");
        RequisitionLine.SetRange("HISShip-to Customer Address", PurchaseHeader."HISShip-toCustomerAddress Code");
        RequisitionLine.SetRange("HISShip-to Vendor No.", PurchaseHeader."HISShip-to Vendor No.");
        RequisitionLine.SetRange("HISShip-to Vendor Address", PurchaseHeader."HISShip-to Vendor Address Code");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", OnBeforePurchOrderLineInsert, '', false, false)]
    local procedure TransferFieldsToPurchaseHeaderBeforePurchOrderLineInsert(var PurchOrderHeader: Record "Purchase Header"; var PurchOrderLine: Record "Purchase Line"; var ReqLine: Record "Requisition Line")
    begin
        TransferFieldsToPurchaseHeader(ReqLine, PurchOrderLine, PurchOrderHeader);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Req. Wksh.-Make Order", OnBeforeUpdateShipToOrLocationCode, '', false, false)]
    local procedure TransferHISAddressesBeforeUpdateShipToOrLocationCode(var PurchOrderHeader: Record "Purchase Header"; var RequisitionLine: Record "Requisition Line"; var IsHandled: Boolean)
    begin
        if RequisitionLine."Ship-to Code" <> '' then
            exit;
        if TransferAddressCodes(RequisitionLine, PurchOrderHeader) then
            IsHandled := true;
    end;
}