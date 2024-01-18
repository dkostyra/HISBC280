pageextension 50170 HISpageextension50170 extends "Cost Account Ledger Entries"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS412  2022-03-21  DAKO    200069622    New Field "Global Dimension 2 Code"
    layout
    {
        addafter("Global Dimension 1 Code")
        {
            field("HISGlobal Dimension 2 Code"; "Global Dimension 2 Code")
            {
                Description = 'HIS';
            }
        }
    }
}

