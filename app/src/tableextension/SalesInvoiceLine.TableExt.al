tableextension 50026 "HISSales Invoice Line" extends "Sales Invoice Line"
{
    fields
    {
        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            Description = 'HIS126.DAKO';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";
        }

    }
}
