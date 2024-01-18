tableextension 50050 HIStableextension50050 extends "Reminder Level"
{
    // #1..12
    // 
    // 002 2023-04-14 DAKO  HIS         New Fields "Alternative Headline", "Alternative Contact"
    fields
    {
        field(50000; "HISAlternative Headline"; Text[50])
        {
            Caption = 'Alternative Headline';
            DataClassification = ToBeClassified;
        }
        field(50001; "HISAlternative Salesperson"; Code[20])
        {
            Caption = 'Alternative Contact';
            DataClassification = ToBeClassified;
            TableRelation = "Salesperson/Purchaser".Code;
        }
    }
}

