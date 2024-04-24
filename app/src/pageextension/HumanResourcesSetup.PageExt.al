pageextension 50122 "HISHuman Resources Setup" extends "Human Resources Setup"
{
    layout
    {
        addafter("Automatically Create Resource")
        {
            field("HISUse Agiles Workflow"; Rec."HISUse Agiles Workflow")
            {
                ApplicationArea = All;
            }
        }
    }
}
