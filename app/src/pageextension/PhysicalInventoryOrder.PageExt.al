pageextension 50138 "HISPhysical Inventory Order" extends "Physical Inventory Order"
{
    layout
    {
        modify("Person Responsible")
        {
            Visible = false;
        }
        addafter("Shortcut Dimension 2 Code")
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

