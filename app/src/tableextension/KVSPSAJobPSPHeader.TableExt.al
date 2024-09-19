tableextension 50206 HISKVSPSAJobPSPHeader extends KVSPSAJobPSPHeader
{
    DataCaptionFields = "Job No.", "Job Budget Name", "Description (Job)";
    fields
    {
        modify(Blocked)
        {
            trigger OnAfterValidate()
            var
                JobLoc: Record Job;
                UserSetupLoc: Record "User Setup";
            begin
                if JobLoc.Get(Rec."Job No.") and JobLoc."KVSPSAClosing Invoice created" then begin
                    UserSetupLoc.Get(UserId);
                    UserSetupLoc.TestField("HISEdit Job Sales Correction", true);
                end;
            end;
        }
    }
    trigger OnBeforeInsert()
    var
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.Get();
        if JobsSetup."HISFixed Budget on new PSP" then
            Rec."Sales Budget Blocked" := true;
    end;

}
