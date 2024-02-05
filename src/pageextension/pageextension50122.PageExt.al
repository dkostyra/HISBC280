pageextension 50122 HISpageextension50122 extends "Human Resources Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-02  stw     529         New Field "Use Agiles Workflow"
    layout
    {
        addafter("Automatically Create Resource")
        {
            field("HISUse Agiles Workflow"; Rec."HISUse Agiles Workflow")
            {
                Description = 'KVS New';
                ApplicationArea = All;
            }
        }
    }
}

