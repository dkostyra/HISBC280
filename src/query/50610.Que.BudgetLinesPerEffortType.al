query 50610 "Budget Lines Per Effort Type"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-19  stw     51           created
    //                         97           Add Datefilter Column, Colum Starting Date

    Caption = 'Budget Lines Per Effort Type';

    elements
    {
        dataitem(PSA_Job_Budget_Line; "KVSPSA Job Budget Line")
        {
            DataItemTableFilter = Active = CONST(true);
            column(Job_No; "Job No.")
            {
            }
            column(Effort_Type_Code; "HISEffort Type Code")
            {
                ColumnFilter = Effort_Type_Code = FILTER(<> '');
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
            column(Sum_Quantity_Base; "Quantity (Base)")
            {
                Method = Sum;
            }
            column(Sum_Budget_Total_Cost_w_Oh_LCY; "HISBudgetTotalCost w Oh (LCY)")
            {
                Method = Sum;
            }
            column(Sum_Usage_Qty_Base; "Usage Qty. (Base)")
            {
                Method = Sum;
            }
            column(Sum_Usg_Total_Cost_with_Oh_LCY; "HISUsgTotalCost with Oh. (LCY)")
            {
                Method = Sum;
            }
        }
    }
}

