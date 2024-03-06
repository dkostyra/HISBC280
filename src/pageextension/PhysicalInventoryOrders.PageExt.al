#pragma implicitwith disable
pageextension 50139 "HISPhysical Inventory Orders" extends "Physical Inventory Orders"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS098  2020-08-19  DAKO    100056876    New Field "Responsible Resource Name",
    //                                              Person Responsible visible FALSE
    // 002 HIS132  2020-10-05  DAKO                 New Field "Location Code"
    layout
    {
        modify("Person Responsible")
        {
            Description = 'HIS Visible FALSE';
            Visible = false;
        }
        addafter("Posting Date")
        {
            field("HISLocation Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Person Responsible")
        {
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
