pageextension 50174 HISItemLedgerEntries extends "Item Ledger Entries"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2") { ApplicationArea = All; }
        }
        addafter("Item No.")
        {
            field("HISCommon Item No."; Rec."HISCommon Item No.") { ApplicationArea = All; }
        }
    }
}