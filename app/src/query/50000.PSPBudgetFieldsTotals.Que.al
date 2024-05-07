query 50000 HISPSPBudgetFieldsTotals
{
    Caption = 'WBS Budget Field Totals with HIS Fields';
    Description = 'copy of Query 5025850, with HIS Fields extended';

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
            column(KVS_Sum_PSP_Total_Cost_wOh_LCY; HISPSPTotalCostWithOhLCY)
            {
                Method = Sum;
            }
            column(KVS_Sum_Budg_Total_Cost_wO_LCY; HISBudgetTotalCostWithOhLCY)
            {
                Method = Sum;
            }
            column(KVS_Sum_Usg_Total_Cost_wOh_LCY; HISUsageTotalCostWithOhLCY)
            {
                Method = Sum;
            }
            column(KVS_Sum_FC_Total_Cost_wOh_LCY; HISFCTotalCostWithOverheadLCY)
            {
                Method = Sum;
            }
            column(KVS_Sum_Quantity_FC; HISQuantityFC)
            {
                Method = Sum;
            }
            column(KVS_Sum_Total_Cost_LCY_FC; HISTotalCostLCYFC)
            {
                Method = Sum;
            }
        }
    }
}