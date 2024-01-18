pageextension 50209 HISpageextension50209 extends "Job Evaluation Template"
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
        addafter("Mark as Posted")
        {
            field("HISResponsibility Center"; "Responsibility Center")
            {
                Description = 'HIS New';
            }
        }
    }
}

