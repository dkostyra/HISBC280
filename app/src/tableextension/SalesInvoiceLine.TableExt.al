tableextension 50026 HISSalesInvoiceLine extends "Sales Invoice Line"
{
    fields
    {
        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            TableRelation = "HISCustomer Reference"."Customer Reference No.";
        }
    }
}
