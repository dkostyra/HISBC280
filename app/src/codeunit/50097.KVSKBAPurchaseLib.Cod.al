codeunit 50097 HISKVSKBAPurchaseLib
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAPurchaseLib, OnAfterSetAssignedUserID, '', false, false)]
    local procedure ClearAssignedUserIDOnAfterSetAssignedUserID(var PurchaseHeader: Record "Purchase Header")
    var
        PurchSetup: Record "Purchases & Payables Setup";
    begin
        PurchSetup.SetLoadFields(HISSetPurchaserinPurchDoc);
        PurchSetup.Get();
        if not PurchSetup.HISSetPurchaserinPurchDoc then
            PurchaseHeader."Assigned User ID" := '';
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAPurchPriceCalcLib, OnBeforeSetFilterPurchLineToSumUpQty, '', false, false)]
    local procedure FilterOnDescriptionsOnBeforeSetFilterPurchLineToSumUpQty(CurrentPurchaseLine: Record "Purchase Line"; var PurchaseLine: Record "Purchase Line")
    begin
        PurchaseLine.SetRange(Description, CurrentPurchaseLine.Description);
        PurchaseLine.SetRange("Description 2", CurrentPurchaseLine."Description 2");
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSPSACreatePurchaseDocFromPSP, KVSPSAOnBeforeModifyCreatedPurchaseHeader, '', false, false)]
    local procedure HISPSAOnBeforeModifyCreatedPurchaseHeader(var PurchaseHeader: Record "Purchase Header"; Job: Record Job; GlobalCreateJobPurchParameters: Record KVSPSACreateJobPurchParameters temporary)
    begin
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSPSACreatePurchaseDocFromPSP, KVSPSAOnAfterCopyPSAJobBudgetLineToPurchLine, '', false, false)]
    local procedure HISPSAOnAfterCopyPSAJobBudgetLineToPurchLine(var PurchaseLine: Record "Purchase Line"; JobBudgetLine: record "KVSPSA Job Budget Line")
    var
        PurchaseHeader: Record "Purchase Header";
    begin
        if not PurchaseHeader.GET(PurchaseLine."Document Type", PurchaseLine."Document No.") then
            exit;
        PurchaseLine."HISCustomer Reference" := JobBudgetLine."HISCustomer Reference";

        if JobBudgetLine.HISShipmentMethodCode <> '' then
            PurchaseHeader.Validate("Shipment Method Code", JobBudgetLine.HISShipmentMethodCode);

        if JobBudgetLine."HISShip-to Vendor No." <> '' then begin
            PurchaseHeader.VALIDATE("HISShip-to Vendor No.", JobBudgetLine."HISShip-to Vendor No.");
            if JobBudgetLine."HISShip-to Vendor Address" <> '' then
                PurchaseHeader.Validate("HISShip-to Vendor Address Code", JobBudgetLine."HISShip-to Vendor Address");
        end else
            if JobBudgetLine."HISShip-to Customer No." <> '' then begin
                PurchaseHeader.VALIDATE("HISShip-to Customer No.", JobBudgetLine."HISShip-to Customer No.");
                if JobBudgetLine."HISShip-to Customer Address" <> '' then
                    PurchaseHeader.Validate("HISShip-toCustomerAddress Code", JobBudgetLine."HISShip-to Customer Address");

            end;
        PurchaseHeader.Modify();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnAfterValidateEvent, "KVSPSATo-Do No.", false, false)]
    local procedure TransferCustomerReferenceNoOnAfterValidateToDoNoInPurchLine(var Rec: Record "Purchase Line"; var xRec: Record "Purchase Line"; CurrFieldNo: Integer)
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        if Rec.IsTemporary then
            exit;

        JobBudgetLine.SetCurrentKey("To-Do No.", Active);
        JobBudgetLine.SetRange("Job No.", Rec."Job No.");
        JobBudgetLine.SetRange("To-Do No.", Rec."KVSPSATo-Do No.");
        JobBudgetLine.SetRange(Active, true);
        JobBudgetLine.SetLoadFields("HISCustomer Reference");
        if JobBudgetLine.FindLast() then
            Rec."HISCustomer Reference" := JobBudgetLine."HISCustomer Reference";
    end;
}
