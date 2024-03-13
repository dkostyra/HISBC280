pageextension 50181 "HISKVSPSAJob Column Layout" extends "KVSPSAJob Column Layout"
{
    // #1..16
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS033  2020-01-02  DAKO                 New Field "Include in Project Control"
    layout
    {
        addafter(Dimension4Totaling)
        {
            field("HISInclude in Project Control"; Rec."HISInclude in Project Control")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
}
