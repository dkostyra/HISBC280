reportextension 50018 HISKVSPSACopyPSP extends "KVSPSACopy PSP"
{
    // HOER84-27: DB1/DB2 of the job are calculated once after the copy instead of for every copied WBS line
    trigger OnPreReport()
    begin
        BindSubscription(CopyPSPManualSubscribers);
    end;

    trigger OnPostReport()
    begin
        UnbindSubscription(CopyPSPManualSubscribers);
        CopyPSPManualSubscribers.UpdateSuspendedJobContribMargins();
    end;

    var
        CopyPSPManualSubscribers: Codeunit HISCopyPSPManualSubscribers;
}
