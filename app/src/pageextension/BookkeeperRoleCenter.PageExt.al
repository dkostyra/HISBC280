pageextension 50152 "HISBookkeeper Role Center" extends "Bookkeeper Role Center"
{
    layout
    {
        addfirst(rolecenter)
        {
            part(HISAWFToDoActivities; "aWF - To-do Activities")
            {
                ApplicationArea = All;
            }
        }
    }
}
