tableextension 50084 "HISSales Line Archive" extends "Sales Line Archive"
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
