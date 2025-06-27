tableextension 50070 "HISGSGInbOrderSalaryCode" extends "GSG Inbound Order Salarycode"
{
    fields
    {
        field(50000; HISProcessed; Boolean)
        {
            Caption = 'Processed';
            Editable = false;
            DataClassification = CustomerContent;
        }
    }
}