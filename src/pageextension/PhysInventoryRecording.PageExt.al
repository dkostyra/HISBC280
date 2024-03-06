#pragma implicitwith disable
pageextension 50140 "HISPhys. Inventory Recording" extends "Phys. Inventory Recording"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS098  2020-08-19  DAKO    100056876    New Field "Responsible Resource No.", "Responsible Resource Name", "Recording Resource No.", "Recording Resource Name"
    // 001 HIS098  2020-08-19  DAKO    100056876    Person Responsible, Person Recorded VISIBLE = FALSE
    layout
    {
        modify("Person Responsible")
        {
            Description = 'HIS Visible FALSE';
            Visible = false;
        }
        modify("Person Recorded")
        {
            Description = 'HIS Visible FALSE';
            Visible = false;
        }
        addafter("Person Recorded")
        {
            field("HISRecording Resource No."; Rec."HISRecording Resource No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';

                trigger OnValidate()
                begin
                    // HIS098.DAKO++
                    CurrPage.Update();
                    // HIS098.DAKO--
                end;
            }
            field("HISRecording Resource Name"; Rec."HISRecording Resource Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
        }
        addafter("Allow Recording Without Order")
        {
            field("HISResponsible Resource No."; Rec."HISResponsible Resource No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';

                trigger OnValidate()
                begin
                    // HIS098.DAKO++
                    CurrPage.Update();
                    // HIS098.DAKO--
                end;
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
