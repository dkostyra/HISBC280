tableextension 50116 "HISFA Posting Group" extends "FA Posting Group"
{
    fields
    {
        field(50000; "HISG/L Account Name"; Text[100])
        {
            CalcFormula = lookup("G/L Account".Name where("No." = field(Code)));
            Caption = 'G/L Account Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
