tableextension 50093 "HISFA G/L Posting Buffer" extends "FA G/L Posting Buffer"
{
    fields
    {
        field(50000; "HISFA Posting Type Dim. Value"; Code[20])
        {
            Caption = 'FA Posting Type Dim. Value';
            DataClassification = CustomerContent;

        }
    }
}
