pageextension 50134 HISpageextension50134 extends "Catalog Item Setup"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS263  2021-05-18  DAKO    200050702    New Field "Item Nos."
    layout
    {
        addafter("No. Format Separator")
        {
            field("HISItem Nos."; rec."hisItem Nos.")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
        }
    }
}

