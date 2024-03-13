pageextension 50209 "HISKVSPSAJobEvaluationTemplate" extends "KVSPSAJob Evaluation Template"
{
    // #1..17
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS104  2020-08-25  DAKO    100057732    New Field "Responsibility Center"
    layout
    {
        addafter(MarkasPosted)
        {
            field("HISResponsibility Center"; Rec."HISResponsibility Center")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}
