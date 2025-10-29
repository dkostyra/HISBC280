tableextension 50198 HISKVSPSAZDELine extends "KVSPSAZDE-Line"
{
    fields
    {
        modify("Job No.")
        {
            trigger OnAfterValidate()
            var
                JobsSetup: Record "Jobs Setup";
            begin
                if not JobsSetup.Get() then
                    exit;
                if JobsSetup.HISZDEPreAssignment then
                    exit;
                if Rec."Job No." <> xRec."Job No." then begin
                    Rec.Validate("Work Package Code", '');
                    Rec.Validate(Description, '');
                end;
            end;
        }
    }
}
