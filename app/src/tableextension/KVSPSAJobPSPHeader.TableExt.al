tableextension 50206 HISKVSPSAJobPSPHeader extends KVSPSAJobPSPHeader
{
    DataCaptionFields = "Job No.", "Job Budget Name", "Description (Job)";

    trigger OnBeforeInsert()
    var
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.GET;
        IF JobsSetup."HISFixed Budget on new PSP" THEN
            Rec."Sales Budget Blocked" := TRUE;
    end;

}
