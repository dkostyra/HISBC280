query 50611 "HISPSP Lines Per Effort Range"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     51           created
    //                         97           Add Datefilter Column, Starting Date

    Caption = 'PSP Lines Per Effort Range';

    elements
    {
        dataitem(PSA_Job_PSP_Line; "KVSPSAJobPSPLine")
        {
            DataItemTableFilter = Active = CONST(true), Type = CONST("Work Package");
            column(Job_No; "Job No.")
            {
            }
            column(Effort_Range_Code; "HISEffort Range Code")
            {
                ColumnFilter = Effort_Range_Code = FILTER(<> '');
            }
            filter(JobNoFilter; "Job No.")
            {
            }
            filter(DateFilter; "Date Filter")
            {
            }
            filter(StartingDateFilter; "Starting Date")
            {
            }
            column(Sum_Quantity; Quantity)
            {
                Method = Sum;
            }
            column(Sum_PSP_Total_Cost_with_Oh_LCY; "HISPSPTotalCost with Oh (LCY)")
            {
                Method = Sum;
            }
            column(Sum_Usage_Quantity_Base; "Usage Quantity (Base)")
            {
                Method = Sum;
            }
            column(Sum_Usg_Total_Cost_with_Oh_LCY; "HISUsgTotal Cost with Oh (LCY)")
            {
                Method = Sum;
            }
        }
    }
}

