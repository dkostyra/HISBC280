pageextension 50152 HISBookkeeperRoleCenter extends "Bookkeeper Role Center"
{
    layout
    {
        addfirst(rolecenter)
        {
            part(HISAWFToDoActivities; "aWF - To-do Activities") { ApplicationArea = All; }
        }
    }
}
