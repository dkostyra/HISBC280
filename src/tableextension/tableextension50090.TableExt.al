tableextension 50090 HIStableextension50090 extends "Fixed Asset"
{
    fields
    {
        field(71151; "HISStart Group"; Boolean)
        {
            Caption = 'Start Group';
            DataClassification = CustomerContent;
            Description = 'GL';
        }
        field(71152; "HISEnd Group"; Boolean)
        {
            Caption = 'End Group';
            DataClassification = CustomerContent;
            Description = 'GL';
        }
    }
}
