tableextension 50015 HISPSAJobTimeJournal extends KVSPSAJobTimeJournalLine
{
    trigger OnInsert()
    begin
        KVSPSATVInitTransferToTempVision();
    end;
}
