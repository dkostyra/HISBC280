table 50044 "HISUser Responsibility"
{
    Caption = 'User Responsibility';
    DataClassification = CustomerContent;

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
        field(3; "Responsibility Center Name"; Text[100])
        {
            CalcFormula = lookup("Responsibility Center".Name where(Code = field("Responsibility Center")));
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
}
