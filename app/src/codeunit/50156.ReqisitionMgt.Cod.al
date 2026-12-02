codeunit 50156 HISReqisitionMgt
{
    [EventSubscriber(ObjectType::Report, Report::KVSPSACreateRequistionFromPSP, KVSPSAOnAfterCreateRequisitionLineForBudgetLine, '', false, false)]
    local procedure TransferAdditionalFieldsForBudgetLine(KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line"; var RequisitionLine: Record "Requisition Line")
    begin
        RequisitionLine."HISShip-to Customer No." := KVSPSAJobBudgetLine."HISShip-to Customer No.";
        RequisitionLine."HISShip-to Customer Address" := KVSPSAJobBudgetLine."HISShip-to Customer Address";
        RequisitionLine."HISShip-to Vendor No." := KVSPSAJobBudgetLine."HISShip-to Vendor No.";
        RequisitionLine."HISShip-to Vendor Address" := KVSPSAJobBudgetLine."HISShip-to Vendor Address";
        RequisitionLine."HISShip-to Job Address" := KVSPSAJobBudgetLine."HISShip-to Job Address";
        RequisitionLine."HISCustomer Reference" := KVSPSAJobBudgetLine."HISCustomer Reference";
        RequisitionLine."KVSPSATo-Do No." := KVSPSAJobBudgetLine."To-Do No.";
        RequisitionLine.Validate("Variant Code", KVSPSAJobBudgetLine."Variant Code");
        if KVSPSAJobBudgetLine."HISRequested Receipt Date" <> 0D then
            RequisitionLine.Validate("HISRequested Receipt Date", KVSPSAJobBudgetLine."HISRequested Receipt Date");

        RequisitionLine.Validate("HISShipment Method Code", KVSPSAJobBudgetLine.HISShipmentMethodCode);
        if KVSPSAJobBudgetLine.Description <> '' then begin
            RequisitionLine.Description := KVSPSAJobBudgetLine.Description;
            RequisitionLine."Description 2" := KVSPSAJobBudgetLine."Description 2";
        end;
        if KVSPSAJobBudgetLine."HISVendor Item No." <> '' then
            RequisitionLine."Vendor Item No." := KVSPSAJobBudgetLine."HISVendor Item No.";
        if KVSPSAJobBudgetLine."Unit Cost (LCY)" <> 0 then
            RequisitionLine.Validate("Direct Unit Cost", KVSPSAJobBudgetLine."Direct Unit Cost (LCY)");
        RequisitionLine.Modify();
    end;
}
