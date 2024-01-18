page 50097 "HISJob Time Posting RC HBP"
{
    // ---------------------------------------------------------------
    // KUMAvision AG
    // Module : Project 700
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // mr Michael Romano
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 00  02.11.12    mr                created
    // 01  15.11.12    stw               Image on PostedItems Changed to FiledPosted
    // 02  28.11.13    mr                Outlook deleted like in Standard RCs
    // 003 2014-03-11  pko  395          modify for WebZDE
    // 004 2014-08-05  pko  532          add calendar addin for web client
    // 005 2014-11-25  mr                Calender addin set to visible=FALSE because of problems with Addin in NAV2015

    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control1900724708)
            {
                ShowCaption = false;
                part(Control5025864; "Job Time Activities HBP")
                {
                }
                systempart(Control5025860; MyNotes)
                {
                }
            }
            group(Control5025852)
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
            }
        }
    }

    actions
    {
    }
}

