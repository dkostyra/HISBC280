#pragma implicitwith disable
pageextension 50141 HISpageextension50141 extends "Phys. Inventory Recording List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS098  2020-08-19  DAKO    100056876    New Field "Responsible Resource Name", "Recording Resource Name"
    //                                              Person Responsible, Person Recorded Visible FALSE
    // 002 HIS132  2020-10-05  DAKO                 New Field "Location Code"
    layout
    {
        modify("Person Responsible")
        {
            Description = 'HIS Visble FALSE';
            Visible = false;
            ApplicationArea = All;
        }
        modify("Person Recorded")
        {
            Description = 'HIS Visible FALSE';
            Visible = false;
            ApplicationArea = All;
        }
        addafter(Description)
        {
            field("HISLocation Code"; Rec."Location Code")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
        }
        addafter("Person Recorded")
        {
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                Description = 'HIS New';
                DrillDown = false;
                ApplicationArea = All;
            }
            field("HISRecording Resource Name"; Rec."HISRecording Resource Name")
            {
                Description = 'HIS New';
                DrillDown = false;
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

