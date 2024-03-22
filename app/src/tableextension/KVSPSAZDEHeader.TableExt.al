tableextension 50199 "HISKVSPSAZDE-Header" extends "KVSPSAZDE-Header"
{

    fields
    {
        modify("Job No.")
        {
            trigger onafterValidate()
            var
                Job: Record Job;
            begin
                if Rec."Job No." = '' then
                    exit;
                Job.Get(Rec."Job no.");
                Job.TestField(HISLost, false);
            end;
        }
    }
}
