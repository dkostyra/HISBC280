#pragma implicitwith disable
pageextension 50179 "HISKVSPSAJob-Time Journal" extends "KVSPSAJob-Time Journal"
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
        addafter(EndTime)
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
            }
        }
    }
    actions
    {
        addafter(BudgetToDoopen)
        {
            action("HIS&KWP Import")
            {
                ApplicationArea = All;
                Caption = '&KWP Import';
                Description = 'HIS NEw';
                Image = Import;

                trigger OnAction()
                var
                    xmlKWPImport: XmlPort "HISDatev Job Time Import";
                begin
                    xmlKWPImport.SetJournal(Rec."Journal Template Name", Rec."Journal Batch Name");
                    xmlKWPImport.Run();
                end;
            }
        }
    }
}

#pragma implicitwith restore
