codeunit 50083 HISEntryChangingManagement
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAEntryChangingManagement, KVSPSAOnBeforeChangeWPinJobLedgerEntryBatch, '', false, false)]
    local procedure CheckJobStatusBasedOnJobOnBeforeTestJobStatus(var JobPSPLine: Record KVSPSAJobPSPLine; var JobLedgerEntry: Record "Job Ledger Entry")
    var
        Job: Record Job;
    begin
        Job.Get(JobPSPLine."Job No.");
        if JobPSPLine.HISOutlineAgreementPerformance then
            JobLedgerEntry."HISOutline Agreement No." := Job."HISOutline Agreement No."
        else
            JobLedgerEntry."HISOutline Agreement No." := '';
    end;


}