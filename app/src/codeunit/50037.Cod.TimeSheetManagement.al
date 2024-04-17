codeunit 50037 HISTimeSheetManagement
{
    // TODO New PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSATime Sheet Management", KVSPSAOnBeforeCheckPostingInStatus, '', false, false)]
    local procedure OnCopyPrevTimeSheetLinesOnBeforeCopyLineTimeSheetManagement(var TimeSheetLine: Record "Time Sheet Line"; Job: record Job; var SkipPostingInQuoteStatusCheck: boolean; var IsHandled: Boolean)
    begin
        SkipPostingInQuoteStatusCheck := true;
        if job.HISLost then begin
            IsHandled := true;
            exit;
        end;
        if (job.status = Enum::"Job status"::Quote) and
            not job."HISJob Posting in Quote"
        then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob-Time Transfer Line", KVSPSAOnAfterCopyFieldsFromTimeSheetToJobTimeJournalLine, '', false, false)]
    local procedure OnCopyFieldsFromTimeSheetLineToJobTimeJournalLine(TimeSheetLine: Record "Time Sheet Line"; TimeSheetDetail: Record "Time Sheet Detail"; var JobTimeJournalLine: Record KVSPSAJobTimeJournalLine)
    begin
        JobTimeJournalLine.VALIDATE("Work Package Code", TimeSheetLine."KVSPSAWork Package Code");
    end;
}