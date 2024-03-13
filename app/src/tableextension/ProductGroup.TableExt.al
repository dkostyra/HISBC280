tableextension 50096 "HISProduct Group" extends "Product Group"
{

    fields
    {
        field(50000; "HISItem Category Description"; Text[100])
        {
            CalcFormula = lookup("Item Category".Description where(Code = field("Item Category Code")));
            Caption = 'Item Category Description';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
