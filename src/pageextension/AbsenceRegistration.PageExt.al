pageextension 50121 "HISAbsence Registration" extends "Absence Registration"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Date        Dev   ToDo       Description
    // ---------------------------------------------------------------
    // 001 2021-06-18  DAKO  200049412  New PageAction "Edit Replacement by"
    actions
    {
        addfirst(Processing)
        {
            action("HISEdit Replacement by")
            {
                ApplicationArea = All;
                Caption = 'Edit Replacement by';
                Description = 'HIS New';
                Image = Replan;
                RunObject = page "HISaWF - Time of Absence Edit";
                RunPageLink = "Employee Code" = field("Employee No.");
                RunPageView = sorting("Employee Code");
            }
        }
    }
}
