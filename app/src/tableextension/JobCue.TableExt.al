tableextension 50108 HISJobCue extends "Job Cue"
{
    fields
    {
        field(50500; "HISLost Jobs as PM"; Integer)
        {
            AccessByPermission = tabledata Job = R;
            CalcFormula = count(Job where(HISLost = const(true),
                                           "Person Responsible" = field("KVSPSAResource Filter")));
            Caption = 'Lost Jobs as PM';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
