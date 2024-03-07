pageextension 50152 "HISBookkeeper Role Center" extends "Bookkeeper Role Center"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS163  2020-12-09  DAKO    200042397    Agiles Workflow added
    layout
    {
        addfirst(Control1900724708)
        {
            part(Control50000; "aWF - To-do Activities")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}
