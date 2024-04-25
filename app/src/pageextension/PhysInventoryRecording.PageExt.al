pageextension 50140 "HISPhys. Inventory Recording" extends "Phys. Inventory Recording"
{
    layout
    {
        modify("Person Responsible")
        {
            Visible = false;
        }
        modify("Person Recorded")
        {
            Visible = false;
        }
        addafter("Person Recorded")
        {
            field("HISRecording Resource No."; Rec."HISRecording Resource No.")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("HISRecording Resource Name"; Rec."HISRecording Resource Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
        addafter("Allow Recording Without Order")
        {
            field("HISResponsible Resource No."; Rec."HISResponsible Resource No.")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    CurrPage.Update();
                end;
            }
            field("HISResponsible Resource Name"; Rec."HISResponsible Resource Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
}

