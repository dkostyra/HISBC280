codeunit 50140 HISExtendJobPSPUsageLine
{
    // TODO PSA 24.2
    // [EventSubscriber(ObjectType::Page, Page::"KVSPSA Job PSP Usage Line", KVSPSAOnAfterTransferTotalsInSumLines, '', false, false)]
    local procedure KVSPSAOnAfterTransferTotalsInSumLines(var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobPSPLine.HISCommitmentWithOHLvl1LCY := JobPSPLine."HISSubtotalCommit w OH L1(LCY)";
        JobPSPLine.HISPSPTotalCostWithOhLCY := JobPSPLine.HISSubtPSPTotalCostwOhLCY;
        JobPSPLine.HISBudgetTotalCostWithOhLCY := JobPSPLine.HISSubtBudgTotalCostwOhLCY;
        JobPSPLine.HISUsageTotalCostWithOhLCY := JobPSPLine.HISSubtUsgTotalCostwOhLCY;
        JobPSPLine.HISFCTotalCostWithOverheadLCY := JobPSPLine.HISSubtFCTotalCostwOhLCY;
        JobPSPLine.HISQuantityFC := JobPSPLine.HISSubtotalQuantityFC;
        JobPSPLine.HISTotalCostLCYFC := JobPSPLine.HISSubtotalTotalCostLCYFC;
    end;

    // TODO PSA 24.2
    // [EventSubscriber(ObjectType::Page, Page::"KVSPSA Job PSP Usage Line", KVSPSAOnAfterFilledTempWBSLineOnCalcWithDateFilter, '', false, false)]
    local procedure KVSPSAOnAfterFilledTempWBSLineOnCalcWithDateFilter(var TempBufferJobPSPLine: Record KVSPSAJobPSPLine temporary; var JobPSPLine: Record KVSPSAJobPSPLine);
    begin
        TempBufferJobPSPLine."HISSubtotalCommit w OH L1(LCY)" := JobPSPLine.HISCommitmentWithOHLvl1LCY;
    end;
}
