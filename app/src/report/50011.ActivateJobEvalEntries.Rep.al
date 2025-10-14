report 50011 HISActivateJobEvalEntries
{
    ApplicationArea = All;
    Caption = 'Activate Job Evauation Entries';
    UsageCategory = Tasks;
    ProcessingOnly = true;
    UseRequestPage = false;
    Permissions = tabledata "KVSPSAJob Evaluation Entry" = rm;

    dataset
    {
        dataitem("KVSPSAGLIntegrationCode"; "KVSPSAG/L Integration Code")
        {
            trigger OnPreDataItem()
            begin
                KVSPSAGLIntegrationCode.SetRange(HISEvaluationafterClInvoice, true);
            end;

            trigger OnAfterGetRecord()
            var
                JobEvalEntry: Record "KVSPSAJob Evaluation Entry";
            begin
                KVSPSAGLIntegrationCode."Eval. After Closing Invoice" := KVSPSAGLIntegrationCode.HISEvaluationafterClInvoice;
                KVSPSAGLIntegrationCode.Modify();
                JobEvalEntry.SetRange("Evaluation Type", JobEvalEntry."Evaluation Type"::Activation);
                JobEvalEntry.SetRange("G/L Integration", KVSPSAGLIntegrationCode.Code);
                JobEvalEntry.ModifyAll("Eval. After Closing Invoice", true);

            end;

        }
    }

}
