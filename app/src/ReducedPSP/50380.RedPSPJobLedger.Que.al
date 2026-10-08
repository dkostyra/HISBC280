query 50380 HISRedPSPJobLedger
{
    Caption = 'Reduced WBS Job Ledger Entries';
    Description = 'HOER83-101';
    QueryType = Normal;
    DataAccessIntent = ReadOnly;

    elements
    {
        dataitem(JobLedgerEntry; "Job Ledger Entry")
        {
            DataItemTableFilter = "Entry Type" = filter(Usage | Sale);

            filter(Job_No; "KVSPSAJob No.") { }
            filter(Posting_Date; "Posting Date") { }
            column(Work_Package_Code; "KVSPSAWork Package Code") { }
            column(Phase_Code; "KVSPSAPhase Code") { }
            column(Task_Code; "KVSPSATask Code") { }
            column(Step_Code; "KVSPSAStep Code") { }
            column(Entry_Type; "Entry Type") { }
            column(From_Job_Adjustment; "KVSPSAFrom Job Adjustment") { }
            column(Quantity_Base; "Quantity (Base)") { Method = Sum; }
            column(Invoicing_Quantity; "KVSPSAInvoicing Quantity") { Method = Sum; }
            column(Total_Cost_LCY; "Total Cost (LCY)") { Method = Sum; }
            column(Total_Price_LCY; "Total Price (LCY)") { Method = Sum; }
            column(Line_Amount_LCY; "Line Amount (LCY)") { Method = Sum; }
            column(Line_Discount_Amount_LCY; "Line Discount Amount (LCY)") { Method = Sum; }
        }
    }
}
