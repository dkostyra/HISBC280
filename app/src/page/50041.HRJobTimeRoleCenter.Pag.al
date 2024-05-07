page 50041 "HISHR Job Time Role Center"
{
    ApplicationArea = All;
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
                    SubPageView = sorting(Number)
                                  where(Number = const(-1));
                }
                part(CurrentMonth; "KVSPSAJob Time Web Calendar")
                {
                    SubPageView = sorting(Number)
                                  where(Number = const(0));
                }
                part(Control50007; "aWF - To-do Activities") { }
            }
        }
    }
}
