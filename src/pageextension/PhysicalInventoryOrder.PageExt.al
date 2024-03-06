#pragma implicitwith disable
pageextension 50138 "HISPhysical Inventory Order" extends "Physical Inventory Order"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS098  2020-07-27  DAKO    100056876    Person Responsible VISIBLE = FALSE
    // 002 HIS098  2020-08-19  DAKO    100056876    New Field "Responsible Resource No.", "Responsible Resource Name"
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
