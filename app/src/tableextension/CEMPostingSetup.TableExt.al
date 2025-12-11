tableextension 50104 HISCEMPostingSetup extends "CEM Posting Setup"
{
    fields
    {
        field(50000; "HISPay Type"; Code[20])
        {
            Caption = 'Pay Type';
            DataClassification = CustomerContent;
        }
        field(50001; "HISPay Type taxable"; Code[20])
        {
            Caption = 'Pay Type taxable';
            DataClassification = CustomerContent;
        }
    }
}