pageextension 50174 "ItemLedgerEntries" extends "Item Ledger Entries"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."HISDescription 2")
            {
                ApplicationArea = All;
            }
        }
        addafter("Item No.")
        {
            field("Common Item No."; Rec."HISCommon Item No.")
            {
                ApplicationArea = All;
            }
        }
    }
}