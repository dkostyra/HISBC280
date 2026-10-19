query 50007 HISRedPSPTimeLedger
{
    Caption = 'Reduced WBS Time Ledger Entries';
    Description = 'HOER83-101';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(JobTimeLedgerEntry; KVSPSAJobTimeLedgerEntry)
        {
            DataItemTableFilter = "Transfered into Job" = const(false), "Correction of Entry No." = const(0);

            filter(Job_No; "Job No.") { }
            filter(Posting_Date; "Posting Date") { }
            column(Work_Package_Code; "Work Package Code") { }
            column(Phase_Code; "Phase Code") { }
            column(Task_Code; "Task Code") { }
            column(Step_Code; "Step Code") { }
            column(Quantity_Base; "Quantity (Base)") { Method = Sum; }
            column(Total_Cost_LCY; "Total Cost (LCY)") { Method = Sum; }
        }
    }
}
