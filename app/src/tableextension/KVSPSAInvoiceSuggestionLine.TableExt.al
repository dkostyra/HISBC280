tableextension 50042 HISKVSPSAInvoiceSuggestionLine extends "KVSPSAInvoice Suggestion Line"
{
    fields
    {
        field(50617; HISStepDescription; Text[100])
        {
            Caption = 'Step Description';
            Editable = false;
            FieldClass = FlowField;
            CalcFormula = lookup(KVSPSAStep.Description where(Code = field("Step Code"),
                                                                "Job No." = field("Job No.")));
        }
    }
}