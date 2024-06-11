pageextension 50633 "HISOPP Ext. G/L Account" extends "OPP Ext. G/L Account"
{
    layout
    {
        addafter("OPP Acc. Schedule Line 3")
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
