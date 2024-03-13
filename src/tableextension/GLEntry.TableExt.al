tableextension 50005 "HISG/L Entry" extends "G/L Entry"
{
    fields
    {
        field(50000; "HISFA Posting Type Dim. Value"; Code[20])
        {
            Caption = 'FA Posting Type Dim. Value';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50001; HISMark1; Text[30])
        {
            Caption = 'Mark1';
            DataClassification = CustomerContent;
            Editable = true;
        }
        field(50002; HISMark2; Text[30])
        {
            Caption = 'Mark2';
            DataClassification = CustomerContent;
            Editable = true;
        }
    }
}