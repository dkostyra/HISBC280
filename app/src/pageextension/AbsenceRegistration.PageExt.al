pageextension 50121 "HISAbsence Registration" extends "Absence Registration"
{
    actions
    {
        addfirst(Processing)
        {
            action(HISEditReplacementBy)
            {
                ApplicationArea = All;
                Caption = 'Edit Replacement by';
                Image = Replan;
                RunObject = page "HISaWF - Time of Absence Edit";
                RunPageLink = "Employee Code" = field("Employee No.");
                RunPageView = sorting("Employee Code");
            }
        }
    }
}
