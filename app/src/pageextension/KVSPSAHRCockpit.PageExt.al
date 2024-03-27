pageextension 50239 HISKVSPSAHRCockpit extends "KVSPSAHR Cockpit"
{
    layout
    {
        addlast(Group)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;

                Visible = false;
            }
        }
    }
}
