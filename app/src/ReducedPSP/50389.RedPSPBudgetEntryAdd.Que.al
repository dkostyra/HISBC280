query 50389 HISRedPSPBudgetEntryAdd
{
    Caption = 'Reduced WBS Budget Entry Overheads';
    Description = 'HOER83-101';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(JobBudgetEntryAdd; HISJobBudgetEntryAdd)
        {
            DataItemTableFilter = SalesBudget = const(false);

            filter(Job_No; JobNo) { }
            filter(Job_Budget_Name; JobBudgetName) { }
            filter(Version_No; VersionNo) { }
            column(PSP_Line_No; PSPLineNo) { }
            column(Overhead_Level_1_LCY; OverheadLevel1LCY) { Method = Sum; }
            column(Overhead_Level_2_LCY; OverheadLevel2LCY) { Method = Sum; }
            column(Administration_Overhead_LCY; AdministrationOverheadLCY) { Method = Sum; }
            column(Sales_Overhead_LCY; SalesOverheadLCY) { Method = Sum; }
            column(Risk_Overhead_LCY; RiskOverheadLCY) { Method = Sum; }
            column(Interest_Overhead_LCY; InterestOverheadLCY) { Method = Sum; }
            column(Total_Cost_With_Oh_L1_LCY; TotalCostWithOhL1LCY) { Method = Sum; }
            column(Total_Cost_With_Oh_L2_LCY; TotalCostWithOhL2LCY) { Method = Sum; }
        }
    }
}
