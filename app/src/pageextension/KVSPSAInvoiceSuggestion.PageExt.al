pageextension 50194 "HISKVSPSAInvoice Suggestion" extends "KVSPSAInvoice Suggestion"
{
    layout
    {
        addafter(StepCode)
        {
            field(HISStepDescription; Rec.HISStepDescription)
            {
                ApplicationArea = All;
            }
        }
    }
}