tableextension 50206 HISKVSPSAJobPSPHeader extends KVSPSAJobPSPHeader
{
    DataCaptionFields = "Job No.", "Job Budget Name", "Description (Job)";

    trigger OnBeforeInsert()
    var
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.Get();
        if JobsSetup."HISFixed Budget on new PSP" then
            Rec."Sales Budget Blocked" := true;
    end;
}
