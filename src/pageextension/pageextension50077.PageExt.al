pageextension 50077 HISpageextension50077 extends "Gen. Product Posting Groups"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     957          New Field "Use Indirect Cost %"
    layout
    {
        addafter("Auto Insert Default")
        {
            field("HISUse Indirect Cost %"; Rec."HISUse Indirect Cost %")
            {
                Description = 'KVS New';
                ApplicationArea = All;
            }
        }
    }
}

