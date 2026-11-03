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
        field(50001; "HISDescription 2"; Text[50])
        {
            Caption = 'Description 2';
            FieldClass = FlowField;
            CalcFormula = lookup(Item."Description 2" where("No." = field("Asset No.")));
            Editable = false;
        }
    }
}