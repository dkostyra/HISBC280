query 50388 HISRedPSPPostedInvLedger
{
    Caption = 'Reduced WBS Posted Invoice Ledger Entries';
    Description = 'HOER83-101';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(PostedInvoiceLedgerEntry; KVSPSAPostedInvoiceLedgerEntry)
        {
            filter(Job_No; "Job No.") { }
            column(Work_Package_Code; "Work Package Code") { }
            column(Phase_Code; "Phase Code") { }
            column(Task_Code; "Task Code") { }
            column(Step_Code; "Step Code") { }
            column(Quantity; Quantity) { Method = Sum; }
            column(Invoicing_Quantity; "Invoicing Quantity") { Method = Sum; }
        }
    }
}
