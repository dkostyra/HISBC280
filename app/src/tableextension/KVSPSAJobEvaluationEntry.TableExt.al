tableextension 50194 "HISKVSPSAJobEvaluationEntry" extends "KVSPSAJob Evaluation Entry"
{
    fields
    {
        field(50000; "HISResponsibility Center"; Code[10])
        {
            CalcFormula = lookup(Job."KVSPSAResponsibility Center" where("No." = field("Job No.")));
            Caption = 'Responsibility Center';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
