pageextension 50328 HISpageextension50328 extends "CRK Detailed Ledger Entries"
{
    layout
    {
        addafter("Employee No.")
        {
            field("HISBranch No."; "Branch No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter("Liable To Tax")
        {
            field(HISCertifiable; Certifiable)
            {
                ApplicationArea = All;
            }
        }
        addafter("Dimension Set ID")
        {
            field("HISStaff Car"; "Staff Car")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISStaff Car Description"; "Staff Car Description")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISDrive Type"; "Drive Type")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISKilometers; Kilometers)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISTachometer Departure"; "Tachometer Departure")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISTachometer Arrival"; "Tachometer Arrival")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}

