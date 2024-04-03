tableextension 50050 "HISReminder Level" extends "Reminder Level"
{
    fields
    {
        field(50000; "HISAlternative Headline"; Text[50])
        {
            Caption = 'Alternative Headline';
            DataClassification = CustomerContent;
        }
        field(50001; "HISAlternative Salesperson"; Code[20])
        {
            Caption = 'Alternative Contact';
            DataClassification = CustomerContent;
            TableRelation = "Salesperson/Purchaser".Code;
        }
    }
}
