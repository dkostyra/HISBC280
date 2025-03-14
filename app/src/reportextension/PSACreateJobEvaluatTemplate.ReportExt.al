reportextension 50000 HISPSACreateJobEvaluatTemplate extends KVSPSACreateJobEvaluatTemplate
{
    dataset
    {
        modify(JobEvalBook)
        {
            RequestFilterFields = "HISResponsibility Center";
        }
    }
}