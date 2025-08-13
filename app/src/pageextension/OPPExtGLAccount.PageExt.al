pageextension 50633 HISOPPExtGLAccount extends "OPP Ext. G/L Account"
{
    layout
    {
        addafter("OPP Acc. Schedule Line 3")
        {
            field(HISEffortTypeCode; Rec.HISEffortTypeCode)
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
