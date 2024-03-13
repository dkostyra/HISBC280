pageextension 50134 "HISCatalog Item Setup" extends "Catalog Item Setup"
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
            field("HISItem Nos."; Rec."HISItem Nos.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}
