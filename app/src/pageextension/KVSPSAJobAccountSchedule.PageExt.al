pageextension 50182 HISKVSPSAJobAccountSchedule extends "KVSPSAJob Account Schedule"
{
    layout
    {
        addafter("Schedule Type")
        {
            field(HISAdditionType; Rec.HISAdditionType) { ApplicationArea = All; }
            field(HISIncludeInProjectControl; Rec.HISIncludeInProjectControl) { ApplicationArea = All; }
        }
    }
}
