page 50611 "HISEffort Types"
{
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
    SourceTable = "Effort Type";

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
                field("Effort Source"; "Effort Source")
                {
                }
                field(Sequence; Sequence)
                {
                }
                field("Print Amount Only"; "Print Amount Only")
                {
                    ToolTip = 'Is used mainly for the purpose of hiding the travel costs quantities/prices.';
                }
                field("Use Diff. in Rem Budget"; "Use Diff. in Rem Budget")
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

