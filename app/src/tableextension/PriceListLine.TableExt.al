tableextension 50049 HISPriceListLine extends "Price list line"
{
    fields
    {
        modify("Cost Factor")
        {
            trigger OnAfterValidate()
            begin
                Rec.Testfield("Cost Factor", 0)
            end;
        }
    }
}