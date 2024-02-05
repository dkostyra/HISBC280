#pragma implicitwith disable
pageextension 50142 HISpageextension50142 extends "Posted Phys. Invt. Order"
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
                Description = 'HIS New';
                Visible = false;
                ApplicationArea = All;
            }
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                Description = 'HIS New';
                DrillDown = false;
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

