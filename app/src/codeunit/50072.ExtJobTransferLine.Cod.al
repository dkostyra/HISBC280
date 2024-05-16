codeunit 50072 HISExtKVSPSAJobTransferLine
{

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobTransferLine, KVSPSAOnAfterFoundActivePsplineInCopyFieldsFromJnlLineToLedgEntry, '', false, false)]
    local procedure TransferOutlineAgreementNo(var JobLedgerEntry: Record "Job Ledger Entry"; var JobPSPLine: Record KVSPSAJobPSPLine)
    begin
        JobLedgerEntry."HISOutline Agreement No." := JobPSPLine."HISOutline Agreement No.";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobTransferLine, KVSPSAOnAfterCopyFieldsFromZDELineToJobJnlLine, '', false, false)]
    local procedure TransferGenProdPostGrpFromWorkPackageToJournalLine(var JobJournalLine: Record "Job Journal Line")
    var
        WorkPackage: Record "KVSPSAWork Package";
    begin
        IF not WorkPackage.GET(JobJournalLine."KVSPSAWork Package Code") Then
            exit;

        IF WorkPackage."HISGen. Prod. Posting Group" <> '' THEN
            JobJournalLine."Gen. Prod. Posting Group" := WorkPackage."HISGen. Prod. Posting Group";
    end;
}
