page 50104 "HISHKNHR ManagementRoleCenter"
{
    Caption = 'Role Center';
    PageType = RoleCenter;
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(rolecenter)
        {
            group(FirstActivitiesGroup)
            {
                ShowCaption = false;
                part(HKNHRManagementActivities; HISHKNHRManagementActivities) { }
                part(CockpitOpenEntriesTime9TVX; CockpitOpenEntriesTime9TVX)
                {
                    Caption = 'TempVision-Cockpit Open Entries Time';
                }
            }
            group(SecondActivityGroup)
            {
                ShowCaption = false;
                part(aWFToDoActivities; "aWF - To-do Activities") { }
                part(LastMonthJobTimeWebCalendar; "KVSPSAJob Time Web Calendar")
                {
                    SubPageView = SORTING(Number)
                                  WHERE(Number = CONST(-1));
                }
                part(CurrentMonthJobTimeWebCalendar; "KVSPSAJob Time Web Calendar")
                {
                    SubPageView = SORTING(Number)
                                  WHERE(Number = CONST(0));
                }
                systempart(MyNotes; MyNotes) { }
            }
        }
    }
}