pageextension 50121 HISpageextension50121 extends "Absence Registration"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Date        Dev   ToDo       Description
    // ---------------------------------------------------------------
    // 001 2021-06-18  DAKO  200049412  New PageAction "Edit Replacement by"
    actions
    {
        addfirst(processing)
        {
            action("HISEdit Replacement by")
            {
                Caption = 'Edit Replacement by';
                Description = 'HIS New';
                ApplicationArea = All;
                Image = Replan;
                RunObject = Page "HISaWF - Time of Absence Edit";
                RunPageLink = "Employee Code" = FIELD("Employee No.");
                RunPageView = SORTING("Employee Code");
            }
        }
    }
}

