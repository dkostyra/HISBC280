query 50381 HISRedPSPBudgetEntry
{
    Caption = 'Reduced WBS Job Budget Entries';
    Description = 'HOER83-101';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(JobBudgetEntry; "KVSPSA Job Budget Entry")
        {
            filter(Job_No; "Job No.") { }
            filter(Job_Budget_Name; "Job Budget Name") { }
            filter(Version_No; "Version No.") { }
            filter(Date_Filter; Date) { }
            column(PSP_Line_No; "PSP Line No.") { }
            column(Sales_Budget; "Sales Budget") { }
            column(Quantity_Base; "Quantity (Base)") { Method = Sum; }
            column(Total_Cost_LCY; "Total Cost (LCY)") { Method = Sum; }
            column(Total_Price_LCY; "Total Price (LCY)") { Method = Sum; }
        }
    }
}
