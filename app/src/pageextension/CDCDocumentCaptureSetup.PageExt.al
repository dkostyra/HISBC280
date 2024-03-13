pageextension 50636 "HISCDC Document Capture Setup" extends "CDC Document Capture Setup"
{
    layout
    {
        addafter(Numbering)
        {
            group("HISKUMA-DC")
            {
                Caption = 'KUMA-DC';

                field("HISFieldmapping Guar. Cust."; Rec."HISFieldmapping Guar. Cust.")
                {
                    ApplicationArea = All;
                }
                field("HISFieldmapping Guar. Vend."; Rec."HISFieldmapping Guar. Vend.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

