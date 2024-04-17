pageextension 50009 "HISCustomer List" extends "Customer List"
{
    layout
    {
        addafter("Country/Region Code")
        {
            field(HISCounty; Rec.County)
            {
                ApplicationArea = All;
            }
        }
        addafter("Payments (LCY)")
        {
            field(HISAddress; Rec.Address)
            {
                ApplicationArea = All;

            }
            field("HISAddress 2"; Rec."Address 2")
            {
                ApplicationArea = All;

            }
            field("HISE-Mail"; Rec."E-Mail")
            {
                ApplicationArea = All;

            }
            field("HISName 2"; Rec."Name 2")
            {
                ApplicationArea = All;

            }
            field(HISCity; Rec.City)
            {
                ApplicationArea = All;

            }
            field(HISBalance; Rec.Balance)
            {
                ApplicationArea = All;

            }
            field("HISVAT Registration No."; Rec."VAT Registration No.")
            {
                ApplicationArea = All;

            }
        }
    }
}

