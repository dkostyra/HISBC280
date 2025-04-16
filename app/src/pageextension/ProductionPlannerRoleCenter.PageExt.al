pageextension 50268 HISProductionPlannerRoleCenter extends "Production Planner Role Center"
{
    layout
    {
        addlast(rolecenter)
        {
            part(HISAWFToDoActivities; "aWF - To-do Activities")
            {
                ApplicationArea = All;
            }
        }
    }
}
