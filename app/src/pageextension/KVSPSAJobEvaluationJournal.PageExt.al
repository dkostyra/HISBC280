pageextension 50251 "HISKVSPSAJobEvaluationJournal" extends "KVSPSAJob Evaluation Journal"
{
    layout
    {
        modify(GLIntegration)
        {
            Visible = true;
        }
        moveafter(No; GLIntegration)
    }
}
