pageextension 50151 "HISAccountingManagerRoleCenter" extends "Accounting Manager Role Center"
{
    layout
    {
        addafter(Control99)
        {
            part(HISAWFToDoActivities; "aWF - To-do Activities")
            {
                ApplicationArea = All;
            }
        }
    }
}
