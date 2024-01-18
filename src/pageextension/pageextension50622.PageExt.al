pageextension 50622 HISpageextension50622 extends "aWF - Time of Absence"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     1116         Show field "Replacement by"
    layout
    {
        addafter("Changed At")
        {
            field("HISReplacement by"; "Replacement by")
            {
                Description = 'KVS New';
            }
            field("HISManually Changed"; "Manually Changed")
            {
                Description = 'KVS New';
            }
        }
    }
}

