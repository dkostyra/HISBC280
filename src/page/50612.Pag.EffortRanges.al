#pragma implicitwith disable
page 50612 "HISEffort Ranges"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     51           created

    Caption = 'Effort Ranges';
    PageType = List;
    SourceTable = "HISEffort Range";

    layout
    {
        area(Content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field(Sequence; Rec.Sequence) { }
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
