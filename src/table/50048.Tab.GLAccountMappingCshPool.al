table 50048 "HISG/L Account Mapping CshPool"
{

    fields
    {
        field(1; "G/L Account Request"; Code[20])
        {
            Caption = 'G/L Account Request';
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account"."No.";
        }
        field(2; "G/L Account Liability"; Code[20])
        {
            Caption = 'G/L Account Liability';
            DataClassification = ToBeClassified;
            TableRelation = "G/L Account"."No.";
        }
        field(3; "G/L Account Request Name"; Text[100])
        {
            CalcFormula = Lookup ("G/L Account".Name WHERE ("No." = FIELD ("G/L Account Request")));
            Caption = 'G/L Account Request Name';
            FieldClass = FlowField;
        }
        field(4; "G/L Account Liability Name"; Text[100])
        {
            CalcFormula = Lookup ("G/L Account".Name WHERE ("No." = FIELD ("G/L Account Liability")));
            Caption = 'G/L Account Liability Name';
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

    fieldgroups
    {
    }
}

