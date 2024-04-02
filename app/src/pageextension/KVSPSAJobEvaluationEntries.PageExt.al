pageextension 50250 HISKVSPSAJobEvaluationEntries extends "KVSPSAJob Evaluation Entries"
{
    layout
    {
        moveafter(No; GLIntegration)
        modify(GLIntegration)
        {
            Visible = true;
        }
        addafter(JobNo)
        {
            field("HISResponsibility Center"; Rec."HISResponsibility Center")
            {
                ApplicationArea = All;
            }
        }
    }
}
