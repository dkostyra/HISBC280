codeunit 50140 HISExtendJobPSPUsageLine
{
    [EventSubscriber(ObjectType::Page, Page::"KVSPSA Job PSP Usage Line", KVSPSAOnAfterFilledTempWBSLineOnCalcWithDateFilter, '', false, false)]
    local procedure KVSPSAOnAfterFilledTempWBSLineOnCalcWithDateFilter(var TempBufferJobPSPLine: Record KVSPSAJobPSPLine temporary; var JobPSPLine: Record KVSPSAJobPSPLine);
    begin
        TempBufferJobPSPLine.HISSubtotalCommitWithOHL1LCY := JobPSPLine.HISCommitmentWithOHLvl1LCY;
    end;

    [EventSubscriber(ObjectType::Page, Page::"KVSPSA Job PSP Usage Line", KVSPSAOnAfterTransferTotalsInSumLines, '', false, false)]
    local procedure KVSPSAOnAfterTransferTotalsInSumLines(var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobPSPLine.HISCommitmentWithOHLvl1LCY := JobPSPLine.HISSubtotalCommitWithOHL1LCY;
        JobPSPLine.HISPSPTotalCostWithOhL1LCY := JobPSPLine.HISSubtPSPTotalCostwOhL1LCY;
        JobPSPLine.HISPSPTotalCostWithOhL2LCY := JobPSPLine.HISSubtPSPTotalCostwOhL2LCY;
        JobPSPLine.HISBudgetTotalCostWithOhL1LCY := JobPSPLine.HISSubtBudgTotalCostwOhL1LCY;
        JobPSPLine.HISBudgetTotalCostWithOhL2LCY := JobPSPLine.HISSubtBudgTotalCostwOhL2LCY;
        JobPSPLine.HISUsageTotalCostWithOhL1LCY := JobPSPLine.HISSubtUsgTotalCostwOhL1LCY;
        JobPSPLine.HISUsageTotalCostWithOhL2LCY := JobPSPLine.HISSubtUsgTotalCostwOhL2LCY;
        JobPSPLine.HISFCTotalCostWithOhL1LCY := JobPSPLine.HISSubtFCTotalCostwOhL1LCY;
        JobPSPLine.HISFCTotalCostWithOhL2LCY := JobPSPLine.HISSubtFCTotalCostwOhL2LCY;
        JobPSPLine.HISQuantityFC := JobPSPLine.HISSubtotalQuantityFC;
        JobPSPLine.HISTotalCostLCYFC := JobPSPLine.HISSubtotalTotalCostLCYFC;
    end;
}
