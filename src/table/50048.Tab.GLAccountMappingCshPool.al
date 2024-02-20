table 50048 "HISG/L Account Mapping CshPool"
{
    Caption = 'HISG/L Account Mapping CshPool';
    DataClassification = CustomerContent;
    fields
    {
        field(1; "G/L Account Request"; Code[20])
        {
            Caption = 'G/L Account Request';
            TableRelation = "G/L Account"."No.";
        }
        field(2; "G/L Account Liability"; Code[20])
        {
            Caption = 'G/L Account Liability';
            TableRelation = "G/L Account"."No.";
        }
        field(3; "G/L Account Request Name"; Text[100])
        {
            CalcFormula = lookup("G/L Account".Name where("No." = field("G/L Account Request")));
            Caption = 'G/L Account Request Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "G/L Account Liability Name"; Text[100])
        {
            CalcFormula = lookup("G/L Account".Name where("No." = field("G/L Account Liability")));
            Caption = 'G/L Account Liability Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "G/L Account Request")
        {
            Clustered = true;
        }
    }
}
