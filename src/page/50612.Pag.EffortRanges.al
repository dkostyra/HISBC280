page 50612 "HISEffort Ranges"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     51           created

    Caption = 'Effort Ranges';
    PageType = List;
    SourceTable = "Effort Range";

    layout
    {
        area(content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field(Sequence; Sequence)
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control50008; Links)
            {
            }
            systempart(Control50007; Notes)
            {
            }
        }
    }

    actions
    {
    }
}

