tableextension 50118 HISBinContent extends "Bin Content"
{
    fields
    {
        field(50000; "HISItem Description"; Text[100])
        {
            Caption = 'Item Description';
            FieldClass = FlowField;
            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Editable = false;

        }

    }
}
