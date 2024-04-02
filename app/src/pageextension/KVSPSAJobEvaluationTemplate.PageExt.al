pageextension 50209 HISKVSPSAJobEvaluationTemplate extends "KVSPSAJob Evaluation Template"
{
    layout
    {
        addlast(General)
        {
            field("HISResponsibilityCenter"; Rec."HISResponsibility Center")
            {
                ApplicationArea = All;
            }
        }
    }
}
