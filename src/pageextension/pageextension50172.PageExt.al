pageextension 50172 HISpageextension50172 extends "Performance Ledger Entries"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS316  2021-08-04  DAKO    200054046    New Field "Global Dimension 2 Code"
    layout
    {
        addafter("Global Dimension 1 Code")
        {
            field("HISGlobal Dimension 2 Code"; "Global Dimension 2 Code")
            {
                Description = 'KVS New';
            }
        }
    }
}

