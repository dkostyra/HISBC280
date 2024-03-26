pageextension 50182 HISKVSPSAJobAccountSchedule extends "KVSPSAJob Account Schedule"
{
    layout
    {
        addafter("Schedule Type")
        {
            field("HISAdditionType"; Rec."HISAddition Type")
            {
                ApplicationArea = All;
            }
            field("HISIncludeInProjectControl"; Rec."HISInclude in Project Control")
            {
                ApplicationArea = All;
            }
        }
    }
}

