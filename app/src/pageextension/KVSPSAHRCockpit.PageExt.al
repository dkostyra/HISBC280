pageextension 50239 HISKVSPSAHRCockpit extends "KVSPSAHR Cockpit"
{
    layout
    {
        addlast(Group)
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
