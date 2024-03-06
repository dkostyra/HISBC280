#pragma implicitwith disable
pageextension 50180 "HISKVSPSAJob-TimeLedgerEntries" extends "KVSPSAJob-Time Ledger Entries"
{
    // #1..45
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS352  2021-11-04  DAKO    200054843    New Fields "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code"
    layout
    {
        addafter(Comments)
        {
            field("HISShortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISShortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
        }
    }
}

#pragma implicitwith restore
