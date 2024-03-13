/*
// ToDo : Not in License
pageextension 50621 "HISaWF - To-do Templ Cmnt. Subf" extends "aWF - To-do Templ Cmnt. Subf"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     1466         New Field: "Show in Notes"
    layout
    {
        addafter("Public Comment")
        {
            field("HISShow in Notes"; Rec."hisShow in Notes")
            {
                Description = 'KVS New';
                ToolTip = 'If this check box is set, this comment will be transferred to the linked purchasing document when a task is completed.';
            }
        }
    }
}

*/