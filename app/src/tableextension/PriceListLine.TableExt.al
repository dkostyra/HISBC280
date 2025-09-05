tableextension 50049 HISPriceListLine extends "Price List Line"
{
    fields
    {
        modify("Cost Factor")
        {
            trigger OnAfterValidate()
            begin
                Rec.TestField("Cost Factor", 0)
            end;
        }
        field(50000; "HISPrice imported"; Boolean)
        {
            Caption = 'Price imported';
        }
    }
}