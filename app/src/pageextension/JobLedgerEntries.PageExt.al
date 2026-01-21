pageextension 50039 HISJobLedgerEntries extends "Job Ledger Entries"
{
    layout
    {
        modify("Gen. Bus. Posting Group")
        {
            Description = 'KVS Editable FALSE';
            Editable = false;
        }
        modify("Gen. Prod. Posting Group")
        {
            Description = 'KVS Editable FALSE';
            Editable = false;
        }
        addafter("Gen. Prod. Posting Group")
        {
            field("HISJob Account No."; Rec."KVSPSAJob Account No.")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("Job Posting Group")
        {
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field(HISTransToPSATempVision; Rec.HISTransToPSATempVision)
            {
                ApplicationArea = All;
                Editable = false;
            }
            field(HISTransToPSATempVisionDT; Rec.HISTransToPSATempVisionDT)
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("Ledger Entry No.")
        {
            field("HISPrice Source Document No."; Rec."HISPrice Source Document No.") { ApplicationArea = All; }
        }
        addafter("Document No.")
        {
            field("HIS Order No."; Rec."HIS Order No.")
            {
                ApplicationArea = All;
                Caption = 'Order No.';
                Visible = false;
            }
        }
    }
    actions
    {
        addafter("&Navigate")
        {
            action(HISJobLedgerEntryAdd)
            {
                ApplicationArea = All;
                Caption = 'Job Ledger Addition Entry';
                Image = AdjustEntries;
                // Idee
                // die aktuellen Filter emitterln, und auf die ADd-Tabelle anwenden, und dann die add-Page aufrufen?
                // statt direkt nur den einen Posten, sozusagen die Ansicht kopieren.

                RunObject = page HISJobLedgerEntryAdd;
                RunPageLink = EntryNo = field("Entry No.");
            }
            action(HISRecordCount)
            {
                ApplicationArea = All;
                Caption = 'Record Count';
                Image = Questionaire;

                trigger OnAction()
                var
                    NoOfRecordsMsg: Label 'No. of Records in Filter %1: %2';
                begin
                    Message(NoOfRecordsMsg, Rec.GetFilters, Rec.Count);
                end;
            }
        }
    }
}
