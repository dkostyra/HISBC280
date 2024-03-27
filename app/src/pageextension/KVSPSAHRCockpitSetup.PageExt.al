pageextension 50237 HISKVSPSAHRCockpitSetup extends "KVSPSAHR Cockpit Setup"
{
    layout
    {
        addlast(group)
        {
            field(HISUseNofromEmployeeVendor; Rec.HISUseNofromEmployeeVendor)
            {
                ApplicationArea = All;

            }
            field("HISUse No. from Employee/Res."; Rec."HISUse No. from Employee/Res.")
            {
                ApplicationArea = All;

            }
            field("HISDefault Effort Type Code"; Rec."HISDefault Effort Type Code")
            {
                ApplicationArea = All;

            }
        }
    }
}
