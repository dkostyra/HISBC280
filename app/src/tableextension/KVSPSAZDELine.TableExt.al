tableextension 50198 HISKVSPSAZDELine extends "KVSPSAZDE-Line"
{
    fields
    {
        modify("Job No.")
        {
            trigger OnAfterValidate()
            begin
                if Rec."Job No." <> xRec."Job No." then begin
                    Rec.Validate("Work Package Code", '');
                    Rec.Validate(Description, '');
                end;
            end;
        }
    }
}
