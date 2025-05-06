codeunit 50104 InvProfileOffsettingEventSub
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Inventory Profile Offsetting", OnMaintainPlanningLineOnBeforeReqLineInsert, '', false, false)]
    local procedure OnMaintainPlanningLineOnBeforeReqLineInsert(var RequisitionLine: Record "Requisition Line"; var SupplyInvtProfile: Record "Inventory Profile"; PlanToDate: Date; CurrentForecast: Code[10]; NewPhase: Option " ","Line Created","Routing Created",Exploded,Obsolete; Direction: Option Forward,Backward; DemandInvtProfile: Record "Inventory Profile"; ExcludeForecastBefore: Date)
    var
        TransferLine: Record "Transfer Line";
        JobBudgetLine: Record "KVSPSA Job Budget Line";
        StockkeepingUnit: Record "Stockkeeping Unit";
    begin
        if DemandInvtProfile."Source Type" <> Database::"Transfer Line" then
            exit;
        StockkeepingUnit.SetRange("Location Code", RequisitionLine."Location Code");
        StockkeepingUnit.SetRange("Item No.", RequisitionLine."No.");
        StockkeepingUnit.SetRange("Variant Code", RequisitionLine."Variant Code");
        if not StockkeepingUnit.FindFirst() then
            exit;
        if StockkeepingUnit."Reordering Policy" <> StockkeepingUnit."Reordering Policy"::Order then
            exit;

        TransferLine.SetRange("Document No.", DemandInvtProfile."Source ID");
        TransferLine.SetRange("Line No.", DemandInvtProfile."Source Ref. No.");
        TransferLine.SetLoadFields("KVSPSAJob No.", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", "KVSPSABudget Line No.");
        if not TransferLine.FindFirst() then
            exit;

        if TransferLine."KVSPSAJob No." = '' then
            exit;
        if not GetJobBudgetLineFromTransferLine(JobBudgetLine, TransferLine) then
            exit;

        RequisitionLine."KVSPSAJob No." := TransferLine."KVSPSAJob No.";
        RequisitionLine."KVSPSAWork Package Code" := TransferLine."KVSPSAWork Package Code";
        RequisitionLine."KVSPSAPhase Code" := TransferLine."KVSPSAPhase Code";
        RequisitionLine."KVSPSATask Code" := TransferLine."KVSPSATask Code";
        RequisitionLine."KVSPSAStep Code" := TransferLine."KVSPSAStep Code";
        RequisitionLine."KVSPSABudget Line No." := TransferLine."KVSPSABudget Line No.";
        RequisitionLine."KVSPSATo-Do No." := JobBudgetLine."To-Do No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Inventory Profile Offsetting", OnTransShptTransLineToProfileOnAfterInventoryProfileInsert, '', false, false)]
    local procedure SetJobFieldsOnTransShptTransLineToProfileOnAfterInventoryProfileInsert(var InventoryProfile: Record "Inventory Profile"; var TransferLine: Record "Transfer Line")
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        if TransferLine."KVSPSAJob No." = '' then
            exit;
        if not GetJobBudgetLineFromTransferLine(JobBudgetLine, TransferLine) then
            exit;

        InventoryProfile."KVSPSAJob No." := TransferLine."KVSPSAJob No.";
        InventoryProfile."KVSPSAWork Package Code" := TransferLine."KVSPSAWork Package Code";
        InventoryProfile."KVSPSAPhase Code" := TransferLine."KVSPSAPhase Code";
        InventoryProfile."KVSPSATask Code" := TransferLine."KVSPSATask Code";
        InventoryProfile."KVSPSAStep Code" := TransferLine."KVSPSAStep Code";
        InventoryProfile."KVSPSABudget Line No." := TransferLine."KVSPSABudget Line No.";
        InventoryProfile."KVSPSATo-Do No." := JobBudgetLine."To-Do No.";
        InventoryProfile.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAInventProfileOffsetting, KVSPSAOnAfterTransferJobInfoOnAfterTransferAttributes, '', false, false)]
    local procedure SetJobFieldsOnAfterTransferAttributes(var FromInventoryProfile: Record "Inventory Profile"; var ToInventoryProfile: Record "Inventory Profile")
    begin
        if FromInventoryProfile."KVSPSAJob No." = '' then
            exit;
        if ToInventoryProfile."KVSPSAJob No." <> '' then
            exit;
        if FromInventoryProfile."Source Type" <> Database::"Transfer Line" then
            exit;
        ToInventoryProfile."KVSPSAJob No." := FromInventoryProfile."KVSPSAJob No.";
        ToInventoryProfile."KVSPSAWork Package Code" := FromInventoryProfile."KVSPSAWork Package Code";
        ToInventoryProfile."KVSPSAPhase Code" := FromInventoryProfile."KVSPSAPhase Code";
        ToInventoryProfile."KVSPSATask Code" := FromInventoryProfile."KVSPSATask Code";
        ToInventoryProfile."KVSPSAStep Code" := FromInventoryProfile."KVSPSAStep Code";
        ToInventoryProfile."KVSPSABudget Line No." := FromInventoryProfile."KVSPSABudget Line No.";
        ToInventoryProfile."KVSPSATo-Do No." := FromInventoryProfile."KVSPSATo-Do No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Prod. Order Line-Reserve", OnAfterTransferInventoryProfileFromProdOrderLine, '', false, false)]
    local procedure SetJobFieldsOnAfterTransferInventoryProfileFromProdOrderLine(var InventoryProfile: Record "Inventory Profile"; ProdOrderLine: Record "Prod. Order Line")
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        if ProdOrderLine."KVSPSAJob No." = '' then
            exit;
        if not GetJobBudgetLineFromProdOrderLine(JobBudgetLine, ProdOrderLine) then
            exit;

        InventoryProfile."KVSPSAJob No." := ProdOrderLine."KVSPSAJob No.";
        InventoryProfile."KVSPSAWork Package Code" := ProdOrderLine."KVSPSAWork Package Code";
        InventoryProfile."KVSPSAPhase Code" := ProdOrderLine.KVSPSAPhaseCode;
        InventoryProfile."KVSPSATask Code" := ProdOrderLine.KVSPSATaskCode;
        InventoryProfile."KVSPSAStep Code" := ProdOrderLine.KVSPSAStepCode;
        InventoryProfile."KVSPSABudget Line No." := ProdOrderLine."KVSPSAJob Budget Line No.";
        InventoryProfile."KVSPSATo-Do No." := JobBudgetLine."To-Do No.";
    end;

    local procedure GetJobBudgetLineFromTransferLine(var JobBudgetLine: Record "KVSPSA Job Budget Line"; TransferLine: Record "Transfer Line"): Boolean
    begin
        JobBudgetLine.SetRange("Job No.", TransferLine."KVSPSAJob No.");
        JobBudgetLine.SetRange("Work Package Code", TransferLine."KVSPSAWork Package Code");
        JobBudgetLine.SetRange("Phase Code", TransferLine."KVSPSAPhase Code");
        JobBudgetLine.SetRange("Task Code", TransferLine."KVSPSATask Code");
        JobBudgetLine.SetRange("Step Code", TransferLine."KVSPSAStep Code");
        JobBudgetLine.SetRange("Line No.", TransferLine."KVSPSABudget Line No.");
        if JobBudgetLine.FindFirst() then
            exit(true)
        else
            exit(false);
    end;

    local procedure GetJobBudgetLineFromProdOrderLine(var JobBudgetLine: Record "KVSPSA Job Budget Line"; ProdOrderLine: Record "Prod. Order Line"): Boolean
    begin
        JobBudgetLine.SetRange("Job No.", ProdOrderLine."KVSPSAJob No.");
        JobBudgetLine.SetRange("Work Package Code", ProdOrderLine."KVSPSAWork Package Code");
        JobBudgetLine.SetRange("Phase Code", ProdOrderLine.KVSPSAPhaseCode);
        JobBudgetLine.SetRange("Task Code", ProdOrderLine.KVSPSATaskCode);
        JobBudgetLine.SetRange("Step Code", ProdOrderLine.KVSPSAStepCode);
        JobBudgetLine.SetRange("Line No.", ProdOrderLine."KVSPSAJob Budget Line No.");
        if JobBudgetLine.FindFirst() then
            exit(true)
        else
            exit(false);
    end;
}