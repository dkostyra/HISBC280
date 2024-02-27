tableextension 50007 "HISCust.Ledger Entry" extends "Cust. Ledger Entry"
{
    // #1..121
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-04  stw     195          New Field 90000 "Job No. Filter" (Code20)
    fields
    {
        field(50000; "HISDue Date adjusted"; Date)
        {
            Caption = 'Due Date adjusted';
            DataClassification = CustomerContent;
            Description = 'HIS';
        }
    }
}
