query 50013 HISRedPSPJobLedgerEntryAdd
{
    Caption = 'Reduced WBS Job Ledger Entry Overheads';
    Description = 'HOER83-101';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(JobLedgerEntryAdd; HISJobLedgerEntryAdd)
        {
            DataItemTableFilter = EntryType = const(Usage), ADVDepositCode = const('');

            filter(Job_No; JobNo) { }
            filter(Posting_Date; PostingDate) { }
            column(Work_Package_Code; WorkPackageCode) { }
            column(Phase_Code; PhaseCode) { }
            column(Task_Code; TaskCode) { }
            column(Step_Code; StepCode) { }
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
