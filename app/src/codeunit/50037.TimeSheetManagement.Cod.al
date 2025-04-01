codeunit 50037 HISTimeSheetManagement
{
    var
        GlobalTimeSheetApprovalManagement: Codeunit "Time Sheet Approval Management";
        GlobalTimeSheetManagement: Codeunit "Time Sheet Management";
        GlobalRefActionType: Option Submit,ReopenSubmitted,Approve,ReopenApproved,Reject;

    local procedure FilterAllLines(var TimeSheetLine: Record "Time Sheet Line"; ActionType: Option Submit,ReopenSubmitted,Approve,ReopenApproved,Reject; var TimeSheetHeader: Record "Time Sheet Header")
    begin

        TimeSheetLine.SetRange("Time Sheet No.", TimeSheetHeader."No.");
        GlobalTimeSheetManagement.FilterAllTimeSheetLines(TimeSheetLine, ActionType);
    end;

    local procedure Process(ActionType: Option Submit,ReopenSubmitted,Approve,ReopenApproved,Reject,; var TimeSheetHeader: Record "Time Sheet Header")
    var
        TimeSheetLine: Record "Time Sheet Line";
    begin
        FilterAllLines(TimeSheetLine, ActionType, TimeSheetHeader);
        if TimeSheetLine.FindSet() then
            repeat
                GlobalTimeSheetApprovalManagement.ProcessAction(TimeSheetLine, ActionType);
            until TimeSheetLine.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Page, Page::KVSPSATimeSheetCard, KVSPSAOnBeforeSubmitLines, '', false, false)]
    local procedure HISPSAOnBeforeSubmitLines(var TimeSheetHeader: Record "Time Sheet Header"; var IsHandled: Boolean)
    var
        TimeSheetDetailRec: Record "Time Sheet Detail";

        Max24HrsResDayErr: Label 'Please check the Time Sheet, more than 24 hours have been recorded for at least 1 day.';
    begin
        TimeSheetDetailRec.SetCurrentKey("Time Sheet No.", Date);
        if TimeSheetHeader."No." <> '' then
            TimeSheetDetailRec.SetRange("Time Sheet No.", TimeSheetHeader."No.")
        else
            TimeSheetDetailRec.SetRange("Time Sheet No.", TimeSheetHeader.GetFilter("No."));

        TimeSheetDetailRec.SetRange(HISExpenses, true);
        if TimeSheetDetailRec.IsEmpty then
            exit;
        TimeSheetDetailRec.SetRange(HISExpenses, false);
        if TimeSheetDetailRec.FindSet() then
            repeat
                TimeSheetDetailRec.SetRange(Date, TimeSheetDetailRec.Date);
                TimeSheetDetailRec.CalcSums(Quantity);
                if TimeSheetDetailRec.Quantity > 24 then
                    Error(Max24HrsResDayErr);

                TimeSheetDetailRec.FindLast();
                TimeSheetDetailRec.SetRange(Date);
            until TimeSheetDetailRec.Next() = 0;

        if GlobalTimeSheetApprovalManagement.ConfirmAction(GlobalRefActionType::Submit) then
            Process(GlobalRefActionType::Submit, TimeSheetHeader);
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAJob-Time Transfer Line", KVSPSAOnAfterCopyFieldsFromTimeSheetToJobTimeJournalLine, '', false, false)]
    local procedure OnCopyFieldsFromTimeSheetLineToJobTimeJournalLine(TimeSheetLine: Record "Time Sheet Line"; TimeSheetDetail: Record "Time Sheet Detail"; var JobTimeJournalLine: Record KVSPSAJobTimeJournalLine)
    begin
        JobTimeJournalLine.Validate("Work Package Code", TimeSheetLine."KVSPSAWork Package Code");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSATime Sheet Management", KVSPSAOnBeforeCheckPostingInStatus, '', false, false)]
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
}