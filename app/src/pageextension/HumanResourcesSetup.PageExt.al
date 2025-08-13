pageextension 50122 HISHumanResourcesSetup extends "Human Resources Setup"
{
    layout
    {
        addafter("Automatically Create Resource")
        {
            field("HISUse Agiles Workflow"; Rec."HISUse Agiles Workflow") { ApplicationArea = All; }
        }
    }
}
