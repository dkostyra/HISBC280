query 50014 HISRedPSPBudgetLineCalc
{
    Caption = 'Reduced WBS Budget Line Calculation';
    Description = 'HOER83-101';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(JobBudgetLine; "KVSPSA Job Budget Line")
        {
            filter(Job_No; "Job No.") { }
            filter(Job_Budget_Name; "Job Budget Name") { }
            filter(Version_No; "Version No.") { }
            column(PSP_Line_No; "PSP Line No.") { }
            column(Calc_Cost_Amount; "HISCalc. Cost Amount") { Method = Sum; }
        }
    }
}
