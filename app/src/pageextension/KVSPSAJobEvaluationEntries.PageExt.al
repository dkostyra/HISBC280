pageextension 50250 "HISKVSPSAJobEvaluationEntries" extends "KVSPSAJob Evaluation Entries"
{
    // #1..22
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     922          Show field "G/L Integration"
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS104  2020-08-25  DAKO    100057732    New Field "Responsibility Center"
    layout
    {
        addafter(No)
        {
            field("HISG/L Integration"; Rec."G/L Integration")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(JobNo)
        {
            field("HISResponsibility Center"; Rec."HISResponsibility Center")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}
