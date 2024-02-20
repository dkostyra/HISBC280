#pragma implicitwith disable
page 50611 "HISEffort Types"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     51           created
    //                         181          Add New Field Print Amount Only
    //                         517          New field Use Diff. in Rem Budget Boolean

    Caption = 'Effort Types';
    PageType = List;
    SourceTable = "HISEffort Type";

    layout
    {
        area(Content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field("Effort Source"; Rec."Effort Source") { }
                field(Sequence; Rec.Sequence) { }
                field("Print Amount Only"; Rec."Print Amount Only")
                {
                    ToolTip = 'Is used mainly for the purpose of hiding the travel costs quantities/prices.';
                }
                field("Use Diff. in Rem Budget"; Rec."Use Diff. in Rem Budget") { }
            }
        }
        area(FactBoxes)
        {
            systempart(Control50008; Links)
            {
            }
            systempart(Control50007; Notes)
            {
            }
        }
    }
}

#pragma implicitwith restore
