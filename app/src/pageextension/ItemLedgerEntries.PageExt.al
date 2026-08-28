pageextension 50174 HISItemLedgerEntries extends "Item Ledger Entries"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."HISDescription 2") { ApplicationArea = All; }
        }
        addafter("Item No.")
        {
            field("HISCommon Item No."; Rec."HISCommon Item No.") { ApplicationArea = All; }
        }
        addafter("Job Task No.")
        {
            field("HISTo-Do No."; Rec."HISTo-Do No.") { ApplicationArea = All; }
        }
    }
}