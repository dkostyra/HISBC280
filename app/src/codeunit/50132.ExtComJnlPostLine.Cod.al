codeunit 50132 HISExtComJnlPostLine
{
    Permissions = tabledata Job = m;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSKBAComJnlPostLine, OnCodeOnBeforeInsertCommissionEntry, '', false, false)]
    local procedure TransferFieldsToCommissionEntryAndUpdateJob(var KVSKBACommissionEntry: Record KVSKBACommissionEntry; KVSKBACommissionJournalLine: Record KVSKBACommissionJournalLine)
    var
        Job: Record Job;
    begin
        KVSKBACommissionEntry."HISJob Commission" := KVSKBACommissionJournalLine."HISJob Commission";
        KVSKBACommissionEntry."HISJob No." := KVSKBACommissionJournalLine."HISJob No.";
        KVSKBACommissionEntry."HISJob Ledger Entry No." := KVSKBACommissionJournalLine."HISJob Ledger Entry No.";

        if not Job.Get(KVSKBACommissionJournalLine."HISJob No.") then
            exit;

        KVSKBACommissionEntry."HISJob Postings Allowed Until" := Job."HISPostings Allowed Until";
        if KVSKBACommissionJournalLine."Calculation For" = KVSKBACommissionJournalLine."Calculation For"::Salesperson then
            if Job."HISCommission Posted (SP)" <> not KVSKBACommissionJournalLine.Correction then begin
                Job."HISCommission Posted (SP)" := not KVSKBACommissionJournalLine.Correction;
                Job.Modify();
            end;
        if KVSKBACommissionJournalLine."Calculation For" = KVSKBACommissionJournalLine."Calculation For"::"2. Salesperson" then
            if Job."HISCommission Posted (SP2)" <> not KVSKBACommissionJournalLine.Correction then begin
                Job."HISCommission Posted (SP2)" := not KVSKBACommissionJournalLine.Correction;
                Job.Modify();
            end;
    end;
}