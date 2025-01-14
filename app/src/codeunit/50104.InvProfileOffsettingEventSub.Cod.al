codeunit 50104 InvProfileOffsettingEventSub
{
    [EventSubscriber(ObjectType::Table, Database::"Inventory Profile", OnAfterTransferFromInboundTransfer, '', false, false)]
    local procedure SetJobFieldsOnTransShptTransLineToProfileOnAfterInventoryProfileInsert(var InventoryProfile: Record "Inventory Profile"; TransLine: Record "Transfer Line")
    var
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    begin


        InventoryProfile."KVSPSAJob No." := TransLine."KVSPSAJob No.";
        InventoryProfile."KVSPSAWork Package Code" := TransLine."KVSPSAWork Package Code";
        InventoryProfile."KVSPSAPhase Code" := TransLine."KVSPSAPhase Code";
        InventoryProfile."KVSPSATask Code" := TransLine."KVSPSATask Code";
        InventoryProfile."KVSPSAStep Code" := TransLine."KVSPSAStep Code";
        InventoryProfile."KVSPSATo-Do No." := JobBudgetLine."To-Do No.";
        InventoryProfile."KVSPSABudget Line No." := TransLine."KVSPSABudget Line No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Inventory Profile Offsetting", OnMaintainPlanningLineOnBeforeReqLineInsert, '', true, false)]
    local procedure OnMaintainPlanningLineOnBeforeReqLineInsert(var RequisitionLine: Record "Requisition Line"; var SupplyInvtProfile: Record "Inventory Profile"; PlanToDate: Date; CurrentForecast: Code[10]; NewPhase: Option " ","Line Created","Routing Created",Exploded,Obsolete; Direction: Option Forward,Backward; DemandInvtProfile: Record "Inventory Profile"; ExcludeForecastBefore: Date)
    var
        TransferLine: Record "Transfer Line";
        JobBudgetLine: Record "KVSPSA Job Budget Line";
    // Entwicklung für Test auskommentiert
    // StockkeepingUnit: Record "Stockkeeping Unit";
    begin
        if DemandInvtProfile."Source Type" <> Database::"Transfer Line" then
            exit;
        // StockkeepingUnit.SetRange("Location Code", RequisitionLine."Location Code");
        // StockkeepingUnit.SetRange("Item No.", RequisitionLine."No.");
        // StockkeepingUnit.SetRange("Variant Code", RequisitionLine."Variant Code");
        // if not StockkeepingUnit.FindFirst() then
        //     exit;
        // if StockkeepingUnit."Reordering Policy" <> StockkeepingUnit."Reordering Policy"::Order then
        //     exit;

        TransferLine.SetRange("Document No.", DemandInvtProfile."Source ID");
        TransferLine.SetRange("Line No.", DemandInvtProfile."Source Ref. No.");
        TransferLine.SetLoadFields("KVSPSAJob No.", "KVSPSAWork Package Code", "KVSPSAPhase Code", "KVSPSATask Code", "KVSPSAStep Code", "KVSPSABudget Line No.");
        if not TransferLine.FindFirst() then
            exit;

        if TransferLine."KVSPSAJob No." = '' then
            exit;
        if not GetJobBudgetLine(JobBudgetLine, TransferLine) then
            exit;

        RequisitionLine."KVSPSAJob No." := TransferLine."KVSPSAJob No.";
        RequisitionLine."KVSPSAWork Package Code" := TransferLine."KVSPSAWork Package Code";
        RequisitionLine."KVSPSAPhase Code" := TransferLine."KVSPSAPhase Code";
        RequisitionLine."KVSPSATask Code" := TransferLine."KVSPSATask Code";
        RequisitionLine."KVSPSAStep Code" := TransferLine."KVSPSAStep Code";
        RequisitionLine."KVSPSABudget Line No." := TransferLine."KVSPSABudget Line No.";
        RequisitionLine."KVSPSATo-Do No." := JobBudgetLine."To-Do No.";
    end;

    local procedure GetJobBudgetLine(var JobBudgetLine: Record "KVSPSA Job Budget Line"; TransferLine: Record "Transfer Line"): Boolean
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
}