pageextension 50251 HISpageextension50251 extends "Job Evaluation Journal"
{
    // #1..23
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     922          Show field "G/L Integration"
    layout
    {
        addafter("No.")
        {
            field("HISG/L Integration"; "G/L Integration")
            {
                Description = 'KVS New';
            }
        }
    }
}

