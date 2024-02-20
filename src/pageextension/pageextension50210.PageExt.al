#pragma implicitwith disable
pageextension 50210 HISpageextension50210 extends KVSPSAJobEvaluationTempSubform
{
    // #1..14
    //
    //
    // HIS.DAKO  2023-03-28  New Fields "Prev. Input Amount", "Prev. Evaluation Amount"
    layout
    {
        addafter(InputAmount)
        {
            field("HISPrev input"; Rec.GetPrevInputAmt())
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

#pragma implicitwith restore
