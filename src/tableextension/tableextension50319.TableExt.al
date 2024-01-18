tableextension 50319 HIStableextension50319 extends "Target Object/T"
{
    fields
    {
        field(6; HISHide; Boolean)
        {
            Caption = 'Hide';
        }
        field(69; "HISOvertime Release TA No."; Code[10])
        {
            Caption = 'Overtime Release TA No.';
            TableRelation = "Time Account/T"."No.";
        }
    }
}

