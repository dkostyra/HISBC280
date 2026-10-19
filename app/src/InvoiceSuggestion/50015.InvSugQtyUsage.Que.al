// HOER83-102: Usage quantities of a job, grouped like the filters of the FlowField "Qty. Usage" of the invoice suggestion line.
// Read once per job by HISInvoiceSuggestionMgt instead of one FlowField calculation per line.
query 50015 HISInvSugQtyUsage
{
    Caption = 'Invoice Suggestion Usage Quantities';
    Description = 'HOER83-102';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(JobLedgerEntry; "Job Ledger Entry")
        {
            DataItemTableFilter = "Entry Type" = const(Usage);

            filter(Job_No; "Job No.") { }
            column(Work_Package_Code; "KVSPSAWork Package Code") { }
            column(Phase_Code; "KVSPSAPhase Code") { }
            column(Task_Code; "KVSPSATask Code") { }
            column(Step_Code; "KVSPSAStep Code") { }
            column(To_Do_No; "KVSPSATo-Do No.19") { }
            column(Budget_Line_No; "KVSPSABudget Line No.") { }
            column(Quantity; Quantity) { Method = Sum; }
        }
    }
}
