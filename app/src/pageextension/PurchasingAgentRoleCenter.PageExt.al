pageextension 50153 "HISPurchasingAgentRoleCenter" extends "Purchasing Agent Role Center"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS161  2020-12-08  DAKO    HIS161       <aWF - To-do Activities> added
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
