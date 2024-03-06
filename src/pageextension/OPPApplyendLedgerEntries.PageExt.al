pageextension 50628 "HISOPPApplyendLedgerEntries" extends "OPP Apply Vend. Ledger Entries"
{
    // #1..9
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS099  2020-07-27  DAKO    100057295    New Field "Purchases (LCY)"
    layout
    {
        addafter("Entry No.")
        {
            field("HISPurchase (LCY)"; Rec."Purchase (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Editable = false;
                //StyleExpr = ColouredLineStyleExpr;
            }
        }
    }
}
