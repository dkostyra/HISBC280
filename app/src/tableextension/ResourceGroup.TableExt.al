tableextension 50036 "HISResource Group" extends "Resource Group"
{
    fields
    {
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            TableRelation = "HISEffort Type";
        }
    }
}
