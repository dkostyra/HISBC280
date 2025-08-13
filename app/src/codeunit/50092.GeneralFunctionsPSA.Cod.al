codeunit 50092 HISGeneralFunctionsPSA
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAGeneral Functions PSA", KVSPSAOnBeforeCalcUsageFieldSubtotalJobPSPLineModify, '', false, false)]
    local procedure CalcForecastSubTotals(var JobPSPLine: Record KVSPSAJobPSPLine)
    var
        HISPSPBudgetFieldsTotal: Query HISPSPFieldsTotals;
        DateFilterText: Text;
    begin
        if not (JobPSPLine.Type in [JobPSPLine.Type::"End-Total", JobPSPLine.Type::"Heading-Sum"]) then
            exit;
        if JobPSPLine.Totaling = '' then
            exit;

        Clear(HISPSPBudgetFieldsTotal);
        HISPSPBudgetFieldsTotal.SetFilter(Job_No, JobPSPLine."Job No.");
        HISPSPBudgetFieldsTotal.SetFilter(Job_Budget_Name, JobPSPLine."Job Budget Name");
        HISPSPBudgetFieldsTotal.SetFilter(Version_No, JobPSPLine."Version No.");
        HISPSPBudgetFieldsTotal.SetFilter(Line_No, JobPSPLine.Totaling);
        DateFilterText := JobPSPLine.GetFilter("Date Filter");
        if DateFilterText <> '' then
            HISPSPBudgetFieldsTotal.SetFilter(Date_Filter, DateFilterText);
        HISPSPBudgetFieldsTotal.Open();
        HISPSPBudgetFieldsTotal.Read();
        JobPSPLine.HISSubtPSPTotalCostwOhL1LCY := HISPSPBudgetFieldsTotal.HIS_Sum_PSPTotalCostWithOhL1LCY;
        JobPSPLine.HISSubtPSPTotalCostwOhL2LCY := HISPSPBudgetFieldsTotal.HIS_Sum_PSPTotalCostWithOhL2LCY;
        JobPSPLine.HISSubtBudgTotalCostwOhL1LCY := HISPSPBudgetFieldsTotal.HIS_Sum_BudgetTotalCostWithOhL1LCY;
        JobPSPLine.HISSubtBudgTotalCostwOhL2LCY := HISPSPBudgetFieldsTotal.HIS_Sum_BudgetTotalCostWithOhL2LCY;
        JobPSPLine.HISSubtUsgTotalCostwOhL1LCY := HISPSPBudgetFieldsTotal.HIS_Sum_UsageTotalCostWithOhL1LCY;
        JobPSPLine.HISSubtUsgTotalCostwOhL2LCY := HISPSPBudgetFieldsTotal.HIS_Sum_UsageTotalCostWithOhL2LCY;
        JobPSPLine.HISSubtFCTotalCostwOhL1LCY := HISPSPBudgetFieldsTotal.HIS_Sum_FCTotalCostWithOverheadLevel1LCY;
        JobPSPLine.HISSubtFCTotalCostwOhL2LCY := HISPSPBudgetFieldsTotal.HIS_Sum_FCTotalCostWithOverheadLevel2LCY;
        JobPSPLine.HISSubtotalQuantityFC := HISPSPBudgetFieldsTotal.HIS_Sum_QuantityFC;
        JobPSPLine.HISSubtotalTotalCostLCYFC := HISPSPBudgetFieldsTotal.HIS_Sum_TotalCostLCYFC;
        JobPSPLine.HISSubtotalCommitWithOHL1LCY := HISPSPBudgetFieldsTotal.HIS_Sum_CommitmentWithOHLvl1LCY;
        JobPSPLine.HISSubtotalCommitwithOHL2LCY := HISPSPBudgetFieldsTotal.HIS_Sum_CommitmentWithOHLvl2LCY;
        HISPSPBudgetFieldsTotal.Close();

        if JobPSPLine.HISSubtotalTotalCostLCYFC <> 0 then
            JobPSPLine."Job Progress %" := Round(JobPSPLine."Subtotal Total Cost (Usage)" / JobPSPLine.HISSubtotalTotalCostLCYFC * 100, 0.01);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAGeneral Functions PSA", KVSPSAOnBeforeTestBlocked, '', false, false)]
    local procedure CheckPrintingAndAdvance(TestJobBudgetName: Code[10]; TestJobNo: Code[20]; TestLineNo: Integer; TestVersion: Code[20]; var IsHandled: Boolean)
    var
        Job: Record Job;
        JobBudgetName: Record "KVSPSA Job Budget Name";
        JobPSPHeader: Record KVSPSAJobPSPHeader;
        JobPSPLine: Record KVSPSAJobPSPLine;
        JobBlockedErr: Label 'Project %1 is blocked.', Comment = '%1 = ';
    begin
        HISOnCheckPrintingAndAdvanceJobBlocked(Job, IsHandled);
        if IsHandled then
            exit;
        if Job.Get(TestJobNo) then
            if (Job."KVSPSABlocked (User)" = Job."KVSPSABlocked (User)"::All) or  // Problem: auch gesperrt, wenn mit Pflichtfeldprfung gearbeitet wird.
                ((Job.Blocked = Job.Blocked::All) and
                (Job."KVSPSABlocked By" <> Job."KVSPSABlocked By"::"Checking Mandatory Fields"))
            then
                Error(JobBlockedErr, Job."No.");

        if JobBudgetName.Get(TestJobBudgetName) then
            JobBudgetName.TestField(Blocked, false);

        if TestVersion <> '' then begin
            if JobPSPHeader.Get(TestJobNo, TestJobBudgetName, TestVersion) then
                JobPSPHeader.TestField(Blocked, false);

            if TestLineNo <> 0 then
                if JobPSPLine.Get(TestJobNo, TestJobBudgetName, TestVersion, TestLineNo) then
                    JobPSPLine.TestField(Blocked, false);
        end;
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAGeneral Functions PSA", KVSPSAOnAfterInitPSPLineUsageFields, '', false, false)]
    local procedure InitSubTotalFields(var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobPSPLine.HISSubtPSPTotalCostwOhL1LCY := 0;
        JobPSPLine.HISSubtPSPTotalCostwOhL2LCY := 0;
        JobPSPLine.HISSubtBudgTotalCostwOhL1LCY := 0;
        JobPSPLine.HISSubtBudgTotalCostwOhL2LCY := 0;
        JobPSPLine.HISSubtUsgTotalCostwOhL1LCY := 0;
        JobPSPLine.HISSubtUsgTotalCostwOhL2LCY := 0;
        JobPSPLine.HISSubtFCTotalCostwOhL1LCY := 0;
        JobPSPLine.HISSubtFCTotalCostwOhL2LCY := 0;
        JobPSPLine.HISSubtotalQuantityFC := 0;
        JobPSPLine.HISSubtotalTotalCostLCYFC := 0;
        JobPSPLine.HISSubtotalCommitWithOHL1LCY := 0;
        JobPSPLine.HISSubtotalCommitwithOHL2LCY := 0;
    end;

    [IntegrationEvent(true, false)]
    local procedure HISOnCheckPrintingAndAdvanceJobBlocked(Job: Record Job; var IsHandled: Boolean)
    begin
    end;
}