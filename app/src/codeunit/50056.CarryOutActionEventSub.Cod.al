codeunit 50056 HISCarryOutActionEventSub
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Carry Out Action", OnInsertProdOrderLineOnAfterProdOrderLineInsert, '', false, false)]
    local procedure InsertBudgetLineFieldsOnInsertProdOrderLineOnAfterProdOrderLineInsert(var ProdOrderLine: Record "Prod. Order Line"; var RequisitionLine: Record "Requisition Line")
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        ProdOrderLine.Validate("KVSPSAJob No.", RequisitionLine."KVSPSAJob No.");

        if not GetJobBudgetLine(JobBudgetLine, RequisitionLine) then
            exit;
        ProdOrderLine."HISKVSPSATo-Do No." := JobBudgetLine."To-Do No.";
    end;

    local procedure GetJobBudgetLine(var JobBudgetLine: Record "KVSPSA Job Budget Line"; var RequisitionLine: Record "Requisition Line"): Boolean
    begin
        JobBudgetLine.SetRange("Job No.", RequisitionLine."KVSPSAJob No.");
        JobBudgetLine.SetRange("Work Package Code", RequisitionLine."KVSPSAWork Package Code");
        JobBudgetLine.SetRange("Phase Code", RequisitionLine."KVSPSAPhase Code");
        JobBudgetLine.SetRange("Task Code", RequisitionLine."KVSPSATask Code");
        JobBudgetLine.SetRange("Step Code", RequisitionLine."KVSPSAStep Code");
        JobBudgetLine.SetRange("Line No.", RequisitionLine."KVSPSABudget Line No.");
        if JobBudgetLine.FindFirst() then
            exit(true)
        else
            exit(false);
    end;
}