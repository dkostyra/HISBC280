pageextension 50210 HISPSAJobEvaluationTempSubform extends KVSPSAJobEvaluationTempSubform
{
    layout
    {
        addafter(InputAmount)
        {
            field(HISPrevInput; Rec.GetPrevInputAmt())
            {
                ApplicationArea = All;
                BlankZero = true;
                Caption = 'Prev. Input Amount';
                Editable = false;
                Visible = false;
            }
        }
        addafter(EvaluationAmount)
        {
            field("HISPrev eval"; Rec.GetPrevEvalAmount())
            {
                ApplicationArea = All;
                BlankZero = true;
                Caption = 'Prev. Evaluation Amount';
                Editable = false;
                Visible = false;
            }
        }
        addafter(ShowOppositeSign)
        {
            field("HISDiff. Input Amt"; Rec."Input Amount" - Rec.GetPrevInputAmt())
            {
                ApplicationArea = All;
                BlankZero = true;
                Caption = 'Diff. Input Amt';
                Editable = false;
                Visible = false;
            }
            field("HISDiff. Evaluation Amt."; Rec."Evaluation Amount" - Rec.GetPrevEvalAmount())
            {
                ApplicationArea = All;
                BlankZero = true;
                Caption = 'Diff. Evaluation Amt.';
                Editable = false;
                Visible = false;
            }
        }
    }
}

