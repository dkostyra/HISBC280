query 50000 HISPSPFieldsTotals
{
    Caption = 'WBS Field Totals with HIS Fields';

    elements
    {
        dataitem(PSA_Job_PSP_Line; KVSPSAJobPSPLine)
        {
            DataItemTableFilter =
                Type = const("Work Package");

            filter(Job_No; "Job No.") { }
            filter(Job_Budget_Name; "Job Budget Name") { }
            filter(Version_No; "Version No.") { }
            filter(Line_No; "Line No.") { }
            filter(Date_Filter; "Date Filter") { }
            column(HIS_Sum_PSPTotalCostWithOhLCY; HISPSPTotalCostWithOhLCY) { Method = Sum; }
            column(HIS_Sum_BudgetTotalCostWithOhLCY; HISBudgetTotalCostWithOhLCY) { Method = Sum; }
            column(HIS_Sum_UsageTotalCostWithOhLCY; HISUsageTotalCostWithOhLCY) { Method = Sum; }
            column(HIS_Sum_FCTotalCostWithOverheadLCY; HISFCTotalCostWithOverheadLCY) { Method = Sum; }
            column(HIS_Sum_QuantityFC; HISQuantityFC) { Method = Sum; }
            column(HIS_Sum_TotalCostLCYFC; HISTotalCostLCYFC) { Method = Sum; }
            column(HIS_Sum_CommitmentWithOHLvl1LCY; HISCommitmentWithOHLvl1LCY) { Method = Sum; }
            column(HIS_Sum_CommitmentWithOHLvl2LCY; HISCommitmentWithOHLvl2LCY) { Method = Sum; }
        }
    }
}