#pragma implicitwith disable
page 50505 "HISJob Loss Reasons"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     153          Created

    Caption = 'Job Loss Reasons';
    PageType = List;
    SourceTable = "HISJob Loss Reason";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
            }
        }
        area(FactBoxes)
        {
            systempart(Control50005; Links)
            {
            }
            systempart(Control50006; Notes)
            {
            }
        }
    }
}

#pragma implicitwith restore
