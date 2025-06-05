tableextension 50046 "HISPost Code" extends "Post Code"
{
    LookupPageId = 50095;
    fields
    {
        field(50000; "HISFederal Region Code"; Code[20])
        {
            Caption = 'Federal Region Code';
            DataClassification = CustomerContent;
            TableRelation = "HISFederal Region".Code;
        }
        field(50001; "HISFederal Region Name"; Text[100])
        {
            Caption = 'Federal Region Name';
            FieldClass = FlowField;
            CalcFormula = lookup("HISFederal Region".Name where(Code = FIELD("HISFederal Region Code")));

        }
    }
}
