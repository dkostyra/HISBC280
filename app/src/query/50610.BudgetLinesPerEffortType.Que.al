query 50610 HISBudgetLinesPerEffortType
{
    Caption = 'Budget Lines Per Effort Type';

    elements
    {
        dataitem(PSA_Job_Budget_Line; "KVSPSA Job Budget Line")
        {
            DataItemTableFilter = Active = const(true);
            column(Job_No; "Job No.") { }
            column(Effort_Type_Code; HISEffortTypeCode)
            {
                ColumnFilter = Effort_Type_Code = filter(<> '');
            }
            filter(JobNoFilter; "Job No.") { }
            filter(DateFilter; "Date Filter") { }
            filter(StartingDateFilter; "Starting Date") { }
            column(Sum_Quantity_Base; "Quantity (Base)") { Method = Sum; }
            column(Sum_BudgetTotalCostWithOhL1LCY; HISBudgetTotalCostWithOhL1LCY) { Method = Sum; }
            column(Sum_BudgetTotalCostWithOhL2LCY; HISBudgetTotalCostWithOhL2LCY) { Method = Sum; }
            column(Sum_Usage_Qty_Base; "Usage Qty. (Base)") { Method = Sum; }
            column(Sum_UsageTotalCostWithOhL1LCY; HISUsageTotalCostWithOhL1LCY) { Method = Sum; }
            column(Sum_UsageTotalCostWithOhL2LCY; HISUsageTotalCostWithOhL2LCY) { Method = Sum; }
        }
    }
}
