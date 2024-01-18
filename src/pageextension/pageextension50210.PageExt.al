pageextension 50210 HISpageextension50210 extends "Job Evaluation Templ. Subform"
{
    // #1..14
    // 
    // 
    // HIS.DAKO  2023-03-28  New Fields "Prev. Input Amount", "Prev. Evaluation Amount"
    layout
    {
        addafter("Input Amount")
        {
            field("HISPrev input"; GetPrevInputAmt)
            {
                BlankZero = true;
                Caption = 'Prev. Input Amount';
                Editable = false;
                Visible = false;
            }
        }
        addafter("Evaluation Amount")
        {
            field("HISPrev eval"; GetPrevEvalAmount)
            {
                BlankZero = true;
                Caption = 'Prev. Evaluation Amount';
                Editable = false;
                Visible = false;
            }
        }
        addafter("Show Opposite Sign")
        {
            field("HISDiff. Input Amt"; "Input Amount" - GetPrevInputAmt)
            {
                BlankZero = true;
                Caption = 'Diff. Input Amt';
                Editable = false;
                Visible = false;
            }
            field("HISDiff. Evaluation Amt."; "Evaluation Amount" - GetPrevEvalAmount)
            {
                BlankZero = true;
                Caption = 'Diff. Evaluation Amt.';
                Editable = false;
                Visible = false;
            }
        }
    }
}

