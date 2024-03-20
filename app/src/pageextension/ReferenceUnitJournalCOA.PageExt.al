pageextension 50171 HISReferenceUnitJournalCOA extends "Reference Unit Journal COA"
{
    actions
    {
        addafter("Transfer &Resource Performance")
        {
            action(HISTransferResPerfFromJobLedgEntry)
            {
                Ellipsis = true;
                Caption = 'Transfer Resource Performance from Job Ledger Entries';
                Image = TransferToLines;
                ApplicationArea = All;

                trigger OnAction()
                var
                    TransResPerffJobEntryLoc: Report 50058;
                begin
                    TransResPerffJobEntryLoc.ActJournal(Rec);
                    TransResPerffJobEntryLoc.RUNMODAL;
                    CLEAR(TransResPerffJobEntryLoc);
                    CurrPage.UPDATE();
                end;
            }
        }
        addafter("Transfer &Resource Performance_Promoted")
        {
            actionref(HISTransferResPerfFromJobLedgEntryPromoted; HISTransferResPerfFromJobLedgEntry) { }
        }
    }
}