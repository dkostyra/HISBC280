tableextension 50089 "HISProd.Order Component" extends "Prod. Order Component"
{
    fields
    {
        field(50000; "HISTotal Net Weight"; Decimal)
        {
            Caption = 'Total Net Weight';
            DataClassification = CustomerContent;

            Editable = false;
        }
    }
}
