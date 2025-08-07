#pragma warning disable AL0432 // TODO RollingPlanning
tableextension 50166 HISKVSPSAFCHistData extends "KVSPSAFC Hist. Data"
#pragma warning restore AL0432
{
    fields
    {
        field(50600; HISJobForecastDetailLineNo; Integer)
        {
            Caption = 'Job Forecast Detail Line No.';
            DataClassification = CustomerContent;
            Editable = false;
            //ObsoleteState = Pending;
            //ObsoleteReason = 'No more use of job forecast.';
        }
        field(50601; "HISBudget Line No."; Integer)
        {
            Caption = 'Budget Line No.';
            DataClassification = CustomerContent;
            Editable = false;
            //ObsoleteState = Pending;
            //ObsoleteReason = 'No more use of job forecast.';
        }
    }
}
