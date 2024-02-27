tableextension 50035 "HISIncoming Documents Setup" extends "Incoming Documents Setup"
{
    fields
    {
        field(50000; "HISCSV Port KWP"; Code[20])
        {
            Caption = 'CSV Port KWP';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "OPP CSV Port".Code;
        }
    }
}
