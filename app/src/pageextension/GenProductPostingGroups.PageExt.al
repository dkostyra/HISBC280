pageextension 50077 "HISGen. Product Posting Groups" extends "Gen. Product Posting Groups"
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
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}
