/*
// ToDo : Missing Table Reference Unit Journal
pageextension 50175 "HISReference Unit Journal" extends "Reference Unit Journal"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     1487         New action "TransferResPerfFromJobLedgEntry"
    actions
    {
        addafter("Transfer &Resource Performance")
        {
            action(HISTransferResPerfFromJobLedgEntry)
            {
                Caption = 'Transfer Resource Performance from &Job Ledger Entries';
                Ellipsis = true;
                Image = TransferToLines;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    TransResPerffJobEntryLoc: Report "Trans. Res. Perf. f. Job Entry";
                begin
                    // START KVS001.stw
                    TransResPerffJobEntryLoc.ActJournal(Rec);
                    TransResPerffJobEntryLoc.RunModal;
                    Clear(TransResPerffJobEntryLoc);
                    CurrPage.Update;
                    // STOP KVS001.stw
                end;
            }
        }
    }
}

*/