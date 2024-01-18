page 50100 "HISHR Job Time Role Center"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     81           Created
    //                         237          added <aWF - To-do Activities>

    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control50005)
            {
                ShowCaption = false;
                part(Control50004; "HR Job Time Activities")
                {
                }
                systempart(Control50003; MyNotes)
                {
                }
            }
            group(Control50002)
            {
                ShowCaption = false;
                part(LastMonth; "Job Time Web Calendar")
                {
                    SubPageView = SORTING (Number)
                                  WHERE (Number = CONST (-1));
                }
                part(CurrentMonth; "Job Time Web Calendar")
                {
                    SubPageView = SORTING (Number)
                                  WHERE (Number = CONST (0));
                }
                part(Control50007; "aWF - To-do Activities")
                {
                }
            }
        }
    }

    actions
    {
    }
}

