page 50104 "HISHKNHR ManagementRoleCenter"
{
    ApplicationArea = All;
    Caption = 'Role Center';
    PageType = RoleCenter;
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
                    SubPageView = sorting(Number)
                                  where(Number = const(-1));
                }
                part(CurrentMonthJobTimeWebCalendar; "KVSPSAJob Time Web Calendar")
                {
                    SubPageView = sorting(Number)
                                  where(Number = const(0));
                }
                systempart(MyNotes; MyNotes) { }
            }
        }
    }
}