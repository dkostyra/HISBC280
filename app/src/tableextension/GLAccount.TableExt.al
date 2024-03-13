tableextension 50004 "HISG/L Account" extends "G/L Account"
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