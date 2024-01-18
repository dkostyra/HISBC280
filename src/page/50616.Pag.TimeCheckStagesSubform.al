page 50616 "HISTime Check Stages Subform"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     73           Created

    Caption = 'Lines';
    PageType = ListPart;
    ShowFilter = false;
    SourceTable = "Time Check Stage";

    layout
    {
        area(content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("From Minimum Working Time (H.)"; "From Minimum Working Time (H.)")
                {
                }
                field("Minimum Break (H.)"; "Minimum Break (H.)")
                {
                }
                field(Allowed; Allowed)
                {
                }
            }
        }
    }

    actions
    {
    }
}

