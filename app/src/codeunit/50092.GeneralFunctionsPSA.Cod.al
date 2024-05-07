codeunit 50092 HISGeneralFunctionsPSA
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"KVSPSAGeneral Functions PSA", KVSPSAOnBeforeTestBlocked, '', false, false)]
    local procedure CheckPrintingAndAdvance(TestJobBudgetName: Code[10]; TestJobNo: Code[20]; TestLineNo: Integer; TestVersion: Code[20]; var IsHandled: Boolean)
    var
        Job: Record Job;
        JobBudgetName: Record "KVSPSA Job Budget Name";
        JobPSPHeader: Record KVSPSAJobPSPHeader;
        JobPSPLine: Record KVSPSAJobPSPLine;
        JobBlockedErr: Label 'Project %1 is blocked.', Comment = '%1 = ';
    begin
        if Job.Get(TestJobNo) then
            if (Job."KVSPSABlocked (User)" = Job."KVSPSABlocked (User)"::All) or  // Problem: auch gesperrt, wenn mit Pflichtfeldprfung gearbeitet wird.
                ((Job.Blocked = Job.Blocked::All) and
                (Job."KVSPSABlocked By" <> Job."KVSPSABlocked By"::"Checking Mandatory Fields"))
            then
                Error(JobBlockedErr, Job."No.");

        if JobBudgetName.Get(TestJobBudgetName) then
            JobBudgetName.TestField(Blocked, false);

        if TestVersion <> '' then begin
            if JobPSPHeader.Get(TestJobNo, TestJobBudgetName, TestVersion) then
                JobPSPHeader.TestField(Blocked, false);

            if TestLineNo <> 0 then
                if JobPSPLine.Get(TestJobNo, TestJobBudgetName, TestVersion, TestLineNo) then
                    JobPSPLine.TestField(Blocked, false);
        end;
        IsHandled := true;
    end;
}