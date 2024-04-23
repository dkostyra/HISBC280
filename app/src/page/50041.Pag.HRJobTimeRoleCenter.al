
page 50041 "HISHR Job Time Role Center"
{
    Caption = 'Role Center';
    PageType = RoleCenter;
    layout
    {
        area(rolecenter)
        {
            group(Control50005)
            {
                ShowCaption = false;
                part(Control50004; "HISHR Job Time Activities") { }
                systempart(Control50003; MyNotes) { }
            }
            group(Control50002)
            {
                ShowCaption = false;
                part(LastMonth; "KVSPSAJob Time Web Calendar")
                {
                    SubPageView = SORTING(Number)
                                  WHERE(Number = CONST(-1));
                }
                part(CurrentMonth; "KVSPSAJob Time Web Calendar")
                {
                    SubPageView = SORTING(Number)
                                  WHERE(Number = CONST(0));
                }
                part(Control50007; "aWF - To-do Activities") { }
            }
        }
    }

    actions
    {
    }
}

