#pragma implicitwith disable
pageextension 50144 "HISPostedPhysInvtRecording" extends "Posted Phys. Invt. Recording"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS098  2020-08-19  DAKO    100056876    New Fields "Responsible Resource No.", "Responsible Resource Name", Recording Resource No.", "Recorded Resource Name"
    layout
    {
        addafter("Allow Recording Without Order")
        {
            field("HISResponsible Resource No."; Rec."HISResponsible Resource No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
            field("HISRecording Resource No."; Rec."HISRecording Resource No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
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
