tableextension 50007 "HISCust.Ledger Entry" extends "Cust. Ledger Entry"
{
    fields
    {
        field(50000; "HISDue Date adjusted"; Date)
        {
            Caption = 'Due Date adjusted';
            DataClassification = CustomerContent;
            Editable = true;
        }
    }
}
