tableextension 50010 HISProdOrderLine extends "Prod. Order Line"
{
    fields
    {
        field(50000; "HISKVSPSATo-Do No."; Code[20])
        {
            Caption = 'To-Do No.';
            DataClassification = CustomerContent;
        }
    }
}