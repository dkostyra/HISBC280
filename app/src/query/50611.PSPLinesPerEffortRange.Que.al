query 50611 HISPSPLinesPerEffortRange
{
    Caption = 'PSP Lines Per Effort Range';

    elements
    {
        dataitem(PSA_Job_PSP_Line; KVSPSAJobPSPLine)
        {
            DataItemTableFilter = Active = const(true), Type = const("Work Package");
            column(Job_No; "Job No.") { }
            column(Effort_Range_Code; "HISEffort Range Code")
            {
                ColumnFilter = Effort_Range_Code = filter(<> '');
            }
            filter(JobNoFilter; "Job No.") { }
            filter(DateFilter; "Date Filter") { }
            filter(StartingDateFilter; "Starting Date") { }
            column(Sum_Quantity; Quantity)
            {
                Method = Sum;
            }
            column(Sum_PSP_Total_Cost_with_Oh_LCY; HISPSPTotalCostWithOhLCY)
            {
                Method = Sum;
            }
            column(Sum_Usage_Quantity_Base; "Usage Quantity (Base)")
            {
                Method = Sum;
            }
            column(Sum_Usg_Total_Cost_with_Oh_LCY; HISUsageTotalCostWithOhLCY)
            {
                Method = Sum;
            }
        }
    }
}
