codeunit 50185 HISCopyPSPManualSubscribers
{
    EventSubscriberInstance = Manual;

    // HOER84-27: Bound by report extension HISKVSPSACopyPSP while the WBS copy runs. Every inserted or modified WBS line
    // would otherwise recalculate DB1/DB2 and modify the job (global triggers: change log, Aptean workflow), so the jobs
    // are only collected here and updated once after the copy.

    var
        SuspendedJobNos: List of [Code[20]];

    [EventSubscriber(ObjectType::Codeunit, Codeunit::HISAdditionManagement, HISOnBeforeUpdateJobContribMargin, '', false, false)]
    local procedure SuspendUpdateJobContribMarginDuringPSPCopy(JobNo: Code[20]; var IsHandled: Boolean)
    begin
        if not SuspendedJobNos.Contains(JobNo) then
            SuspendedJobNos.Add(JobNo);
        IsHandled := true;
    end;

    /// <summary>
    /// Recalculates DB1/DB2 of the collected jobs. Must be called after UnbindSubscription, otherwise the update is suspended again.
    /// </summary>
    internal procedure UpdateSuspendedJobContribMargins()
    var
        AdditionManagement: Codeunit HISAdditionManagement;
        JobNo: Code[20];
    begin
        foreach JobNo in SuspendedJobNos do
            AdditionManagement.UpdateJobContribMargin(JobNo);
        Clear(SuspendedJobNos);
    end;
}
