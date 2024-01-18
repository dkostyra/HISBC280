pageextension 50181 HISpageextension50181 extends "Job Column Layout"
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
        addafter("Show Indented Lines")
        {
            field("HISInclude in Project Control"; "Include in Project Control")
            {
                Description = 'HIS New';
            }
        }
    }
}

