pageextension 50621 "HISaWFTodoTemplCmntSubf" extends "aWF - To-do Templ Cmnt. Subf"
{

    layout
    {
        addafter("Public Comment")
        {
            field("HISShow in Notes"; Rec."HISShow in Notes")
            {
                Description = 'KVS New';
                ToolTip = 'If this check box is set, this comment will be transferred to the linked purchasing document when a task is completed.';
            }
        }
    }
}