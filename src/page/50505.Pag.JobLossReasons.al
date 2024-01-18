page 50505 "HISJob Loss Reasons"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     153          Created

    Caption = 'Job Loss Reasons';
    PageType = List;
    SourceTable = "Job Loss Reason";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control50005; Links)
            {
            }
            systempart(Control50006; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

