#pragma implicitwith disable
pageextension 50141 "HISPhysInventoryRecordingList" extends "Phys. Inventory Recording List"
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
            ApplicationArea = All;
            Description = 'HIS Visble FALSE';
            Visible = false;
        }
        modify("Person Recorded")
        {
            ApplicationArea = All;
            Description = 'HIS Visible FALSE';
            Visible = false;
        }
        addafter(Description)
        {
            field("HISLocation Code"; Rec."Location Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Person Recorded")
        {
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISRecording Resource Name"; Rec."HISRecording Resource Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
        }
    }
}

#pragma implicitwith restore
