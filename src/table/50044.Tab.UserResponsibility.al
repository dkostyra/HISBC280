table 50044 "HISUser Responsibility"
{
    Caption = 'User Responsibility';

    fields
    {
        field(1; "User ID"; Code[50])
        {
            Caption = 'User ID';
            DataClassification = EndUserIdentifiableInformation;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(2; "Responsibility Center"; Code[10])
        {
            Caption = 'Responsibility Center';
            TableRelation = "Responsibility Center".Code;
        }
        field(3; "Responsibility Center Name"; Text[50])
        {
            CalcFormula = Lookup ("Responsibility Center".Name WHERE (Code = FIELD ("Responsibility Center")));
            Caption = 'Responsibility Center Name';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "User ID", "Responsibility Center")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

