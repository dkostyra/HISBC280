page 50104 "HKN HR Management Role Center"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     154          Created
    //                         183          PagePart added: TempVision Open Entries Time
    // 
    // HIS.DAKO 2022-10-28     GoLive       New Page aWF - To-do Activities

    Caption = 'Role Center';
    PageType = RoleCenter;

    layout
    {
        area(rolecenter)
        {
            group(Control50005)
            {
                ShowCaption = false;
                part(Control50004; "HKN HR Management Activities")
                {
                }
                part("TempVision Open Entries Time"; "CockpitOpenEntriesTime/TM")
                {
                    Caption = 'TempVision-Cockpit Open Entries Time';
                }
            }
            group(Control50002)
            {
                ShowCaption = false;
                part(Control50009; "aWF - To-do Activities")
                {
                }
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
                systempart(Control50003; MyNotes)
                {
                }
            }
        }
    }

    actions
    {
    }
}

