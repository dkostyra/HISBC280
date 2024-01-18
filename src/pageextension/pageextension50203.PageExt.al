pageextension 50203 HISpageextension50203 extends "PSA Project Manager Activities"
{
    // #1..53
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     153          Add new "Lost Jobs"-Stack
    layout
    {
        addafter("Completed Jobs as PM")
        {
            field("HISLost Jobs as PM"; "Lost Jobs as PM")
            {
                Description = 'KVS New';
            }
        }
    }
}

