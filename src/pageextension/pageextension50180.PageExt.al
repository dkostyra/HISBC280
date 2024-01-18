pageextension 50180 HISpageextension50180 extends "Job-Time Ledger Entries"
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
        addafter("Correction of Entry No.")
        {
            field("HISShortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
            {
                Description = 'HIS New';
            }
            field("HISShortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
    }
}

