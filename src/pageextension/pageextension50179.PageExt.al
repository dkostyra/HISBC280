pageextension 50179 HISpageextension50179 extends "Job-Time Journal"
{
    // #1..117
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS101  2020-07-29  DAKO    HWS1112      New Page Action "KWP Import"
    //                                              Add Shortcut Dimension 1/2 Code
    layout
    {
        addafter(InternalTextData)
        {
            field("HISShortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
            {
                Description = 'HIS New';
            }
            field("HISShortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
            {
                Description = 'HIS New';
            }
        }
    }
    actions
    {
        addafter("Get &Work Package")
        {
            action("HIS&KWP Import")
            {
                Caption = '&KWP Import';
                Description = 'HIS NEw';
                Image = Import;

                trigger OnAction()
                var
                    xmlKWPImport: XMLport "Datev Job Time Import";
                begin
                    xmlKWPImport.SetJournal("Journal Template Name", "Journal Batch Name");
                    xmlKWPImport.Run;
                end;
            }
        }
    }
}

