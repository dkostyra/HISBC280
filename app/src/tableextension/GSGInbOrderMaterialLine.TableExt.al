tableextension 50072 "HISGSGInbOrderMaterialLine" extends "GSG Inb. Order Material Line"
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