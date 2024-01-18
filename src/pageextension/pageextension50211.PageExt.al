pageextension 50211 HISpageextension50211 extends "Posted Job Evaluation Template"
{
    // #1..15
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS104  2020-08-25  DAKO    100057732    New Field "Responsibility Center"
    layout
    {
        addafter("Posting Period")
        {
            field("HISResponsibility Center"; "Responsibility Center")
            {
                Description = 'HIS New';
            }
        }
    }
}

