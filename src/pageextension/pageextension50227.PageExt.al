pageextension 50227 HISpageextension50227 extends "Job Template List"
{
    // #1..33
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     39           New Field "Outline Agreement No."
    layout
    {
        addafter("No Transfer To TempVision")
        {
            field("HISOutline Agreement No."; "Outline Agreement No.")
            {
                Description = 'KVS New';
                Visible = false;
            }
        }
    }
}

