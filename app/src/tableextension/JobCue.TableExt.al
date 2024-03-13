tableextension 50108 "HISJobCue" extends "Job Cue"
{
    fields
    {
        field(50500; "HISLost Jobs as PM"; Integer)
        {
            AccessByPermission = TableData Job = R;
            CalcFormula = Count(Job WHERE(HISLost = CONST(true),
                                           "Person Responsible" = FIELD("KVSPSAResource Filter")));
            Caption = 'Lost Jobs as PM';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
