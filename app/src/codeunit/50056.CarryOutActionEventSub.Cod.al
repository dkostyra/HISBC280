codeunit 50056 HISCarryOutActionEventSub
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Carry Out Action", OnInsertProdOrderOnAfterProdOrderInsert, '', false, false)]
    local procedure InsertJobFieldsOnAfterProdOderInsertInCarryOutAction(var ProdOrder: Record "Production Order"; ReqLine: Record "Requisition Line")
    begin
        ProdOrder."KVSPSAJob No." := ReqLine."KVSPSAJob No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Carry Out Action", OnInsertProdOrderLineWithReqLine, '', false, false)]
    local procedure InsertBudgetLineFieldsOnInsertProdOrderLineWithReqLine(var ProdOrderLine: Record "Prod. Order Line"; var RequisitionLine: Record "Requisition Line")
    var
    begin
        ProdOrderLine."KVSPSAJob No." := RequisitionLine."KVSPSAJob No.";
        ProdOrderLine."KVSPSAWork Package Code" := RequisitionLine."KVSPSAWork Package Code";
        ProdOrderLine.KVSPSAPhaseCode := RequisitionLine."KVSPSAPhase Code";
        ProdOrderLine.KVSPSATaskCode := RequisitionLine."KVSPSATask Code";
        ProdOrderLine.KVSPSAStepCode := RequisitionLine."KVSPSAStep Code";
        ProdOrderLine."KVSPSAJob Budget Line No." := RequisitionLine."KVSPSABudget Line No.";
        ProdOrderLine."HISKVSPSATo-Do No." := RequisitionLine."KVSPSATo-Do No.";
    end;
}