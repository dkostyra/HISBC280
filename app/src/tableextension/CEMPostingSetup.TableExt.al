tableextension 50104 HISCEMPostingSetup extends "CEM Posting Setup"
{
    fields
    {
        field(50000; "HISPay Type"; Code[20])
        {
            Caption = 'Pay Type';
            DataClassification = CustomerContent;
        }
    }
}