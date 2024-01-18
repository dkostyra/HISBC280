pageextension 50167 HISpageextension50167 extends "Released Production Orders"
{
    // #1..6
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS204  2021-02-09  DAKO    200043574    New Field "Description 2"
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; "Description 2")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
    }
}

