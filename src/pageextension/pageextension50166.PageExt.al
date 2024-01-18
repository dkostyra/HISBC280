pageextension 50166 HISpageextension50166 extends "Firm Planned Prod. Orders"
{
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

