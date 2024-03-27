pageextension 50230 "HISKVSPSAJob Team Setup" extends "KVSPSAJob Team Setup"
{
    layout
    {
        addafter(JobTitle)
        {
            field("HISResource Group Code"; Rec."HISResource Group Code")
            {
                ApplicationArea = All;
            }
            field("HISResource Group Name"; Rec."HISResource Group Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
}

