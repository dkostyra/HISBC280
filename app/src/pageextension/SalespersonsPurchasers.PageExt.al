pageextension 50003 "HISSalespersons/Purchasers" extends "Salespersons/Purchasers"
{
    layout
    {
        addafter("Phone No.")
        {
            field("HISE-Mail"; Rec."E-Mail")
            {
                ApplicationArea = All;
            }
            field(HISBlocked; Rec.Blocked)
            {
                ApplicationArea = All;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetRange(Blocked, false);
    end;
}

