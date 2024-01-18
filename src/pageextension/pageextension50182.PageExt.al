pageextension 50182 HISpageextension50182 extends "Job Account Schedule"
{
    // #1..16
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-29  stw     54           New Field Addition Type
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS033  2020-01-02  DAKO                 New Field "Include in Project Control"
    layout
    {
        addafter("Schedule Type")
        {
            field("HISAddition Type"; "Addition Type")
            {
                Description = 'KVS New';
            }
        }
        addafter("New Page")
        {
            field("HISInclude in Project Control"; "Include in Project Control")
            {
                Description = 'HIS New';
            }
        }
    }
}

