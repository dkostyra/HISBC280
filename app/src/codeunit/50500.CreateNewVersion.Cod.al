codeunit 50500 HISCreateNewVersion
{
    TableNo = Job;
    trigger OnRun()
    begin
        CreateNewVersion(Rec);
    end;

    local procedure CreateNewVersion(var Job: Record Job)
    var
        OldJob: Record Job;
        KVSPSAJobPSPHeader, NewKVSPSAJobPSPHeader, OldKVSPSAJobPSPHeader : Record KVSPSAJobPSPHeader;
        KVSPSACopyPSP: Report "KVSPSACopy PSP";
        SingleInstanceManagement: Codeunit HISSingleInstanceManagement;
        IsBlocked: Boolean;
    begin
        OldJob := Job;
        if (Job.Blocked <> Job.Blocked::" ") or (Job."KVSPSABlocked (User)" <> Job."KVSPSABlocked (User)"::" ") then begin
            Job.Blocked := Job.Blocked::" ";
            Job."KVSPSABlocked (User)" := Job."KVSPSABlocked (User)"::" ";
            Job.Modify(false);
        end;

        KVSPSAJobPSPHeader.Reset();
        KVSPSAJobPSPHeader.SetRange("Job No.", Job."No.");
        KVSPSAJobPSPHeader.SetRange(Active, true);
        if not KVSPSAJobPSPHeader.FindFirst() then
            exit;

        if KVSPSAJobPSPHeader.Blocked then begin
            KVSPSAJobPSPHeader.Blocked := false;
            KVSPSAJobPSPHeader.Modify(false);
            IsBlocked := true;
        end;

        KVSPSACopyPSP.CreateNewPSPVersionWithoutRequestPage(Job."No.");
        KVSPSACopyPSP.RunModal();

        if KVSPSACopyPSP.IsNewVersionCreated(OldKVSPSAJobPSPHeader, NewKVSPSAJobPSPHeader) then begin
            NewKVSPSAJobPSPHeader.Description := SingleInstanceManagement.GetGlobalIndividualDescription();
            NewKVSPSAJobPSPHeader.Blocked := IsBlocked;
            NewKVSPSAJobPSPHeader.Modify(false);

            if Job.HISForecastFinished then begin
                Job.HISForecastFinished := false;
                Job.Modify(false);
            end;
        end;

        if (Job.Blocked <> Job.Blocked::" ") or (Job."KVSPSABlocked (User)" <> Job."KVSPSABlocked (User)"::" ") then begin
            Job.Blocked := OldJob.Blocked;
            Job."KVSPSABlocked (User)" := OldJob."KVSPSABlocked (User)";
            Job.Modify(false);
        end;
    end;
}
