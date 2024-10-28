reportextension 50000 HISPSACreateJobEvaluatTemplate extends 5025990
{
    dataset
    {
        modify(JobEvalBook)
        {
            RequestFilterFields = "HISResponsibility Center";
        }
    }
}