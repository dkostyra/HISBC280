tableextension 50108 HISJobCue extends "Job Cue"
{
    fields
    {
        field(50000; HISFieldsWithoutForecast; Integer)
        {
            AccessByPermission = tabledata Job = R;
            CalcFormula = count(Job where(
                HISForecastFinished = const(false),
                Status = const(Open)));
            Caption = 'Forecast Pending';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50500; HISLostJobsAsPM; Integer)
        {
            AccessByPermission = tabledata Job = R;
            CalcFormula = count(Job where(
                HISLost = const(true),
                "Person Responsible" = field("KVSPSAResource Filter")));
            Caption = 'Lost Jobs as PM';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
