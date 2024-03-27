pageextension 50208 HISKVSPSAEvaluationTemplate extends "KVSPSAEvaluation Template"
{
    layout
    {
        addbefore(TotalingType)
        {
            field(HISAdditionType; Rec."HISAddition Type")
            {
                ApplicationArea = All;

            }
        }
        addafter(Show)
        {
            field(HISShowInJobEvaluation; Rec."HISShow in Job Evaluation")
            {
                ApplicationArea = All;

            }
        }
    }
}

