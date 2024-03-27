pageextension 50179 "HISKVSPSAJob-Time Journal" extends "KVSPSAJob-Time Journal"
{
    layout
    {
        addlast(RepeaterControl)
        {
            field("HISShortcut Dimension 1 Code"; Rec."Shortcut Dimension 1 Code")
            {
                ApplicationArea = All;
            }
            field("HISShortcut Dimension 2 Code"; Rec."Shortcut Dimension 2 Code")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addlast(FunctionGrp)
        {
            action(HISKWPImport)
            {
                ApplicationArea = All;
                Caption = 'KWP Import';
                Image = Import;

                trigger OnAction()
                var
                    DatevJobTimeImport: XmlPort "HISDatev Job Time Import";
                begin
                    DatevJobTimeImport.SetJournal(Rec."Journal Template Name", Rec."Journal Batch Name");
                    DatevJobTimeImport.Run();
                end;
            }
        }

    }
}

