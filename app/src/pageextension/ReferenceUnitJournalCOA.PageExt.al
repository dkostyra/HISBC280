pageextension 50171 HISReferenceUnitJournalCOA extends "Reference Unit Journal COA"
{
    actions
    {
        addafter("Transfer &Resource Performance")
        {
            action(HISTransferResPerfFromJobLedgEntry)
            {
                ApplicationArea = All;
                Caption = 'Transfer Resource Performance from Job Ledger Entries';
                Ellipsis = true;
                Image = TransferToLines;

                trigger OnAction()
                var
                    TransResPerffJobEntryLoc: Report HISTransResPerffJobEntry;
                begin
                    TransResPerffJobEntryLoc.ActJournal(Rec);
                    TransResPerffJobEntryLoc.RunModal();
                    Clear(TransResPerffJobEntryLoc);
                    CurrPage.Update();
                end;
            }
        }
        addafter("Transfer &Resource Performance_Promoted")
        {
            actionref(HISTransferResPerfFromJobLedgEntryPromoted; HISTransferResPerfFromJobLedgEntry) { }
        }
    }
}