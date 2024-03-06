#pragma implicitwith disable
pageextension 50142 "HISPosted Phys. Invt. Order" extends "Posted Phys. Invt. Order"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS098  2020-08-19  DAKO    100056876    New Field "Responsible Resource No.", "Responsible Resource Name"
    //                                              Person Responsible Visible FALSE
    layout
    {
        modify("Person Responsible")
        {
            Description = 'HIS Visible FALSE';
            Visible = false;
        }
        addafter("Shortcut Dimension 2 Code")
        {
            field("HISResponsible Resource No."; Rec."HISResponsible Resource No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
        }
    }
}

#pragma implicitwith restore
