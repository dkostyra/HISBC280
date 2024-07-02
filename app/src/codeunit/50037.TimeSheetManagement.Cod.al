codeunit 50037 HISTimeSheetManagement
{
    // TODO New PSA
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSATime Sheet Management", KVSPSAOnBeforeCheckPostingInStatus, '', false, false)]
    local procedure OnCopyPrevTimeSheetLinesOnBeforeCopyLineTimeSheetManagement(var TimeSheetLine: Record "Time Sheet Line"; Job: Record Job; var SkipPostingInQuoteStatusCheck: Boolean; var IsHandled: Boolean)
    begin
        SkipPostingInQuoteStatusCheck := true;
        if Job.HISLost then begin
            IsHandled := true;
            exit;
        end;
        if (Job.Status = Enum::"Job Status"::Quote) and
            not Job."HISJob Posting in Quote"
        then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob-Time Transfer Line", KVSPSAOnAfterCopyFieldsFromTimeSheetToJobTimeJournalLine, '', false, false)]
    local procedure OnCopyFieldsFromTimeSheetLineToJobTimeJournalLine(TimeSheetLine: Record "Time Sheet Line"; TimeSheetDetail: Record "Time Sheet Detail"; var JobTimeJournalLine: Record KVSPSAJobTimeJournalLine)
    begin
        JobTimeJournalLine.Validate("Work Package Code", TimeSheetLine."KVSPSAWork Package Code");
    end;
}