pageextension 50301 HISCEMPostingSetup extends "CEM Posting Setup"
{
    layout
    {
        addlast(Lines)
        {
            field("HISPay Type"; Rec."HISPay Type")
            {
                ApplicationArea = All;
            }
            field("HISPay Type taxable"; Rec."HISPay Type taxable")
            {
                ApplicationArea = All;
            }
        }
    }
}