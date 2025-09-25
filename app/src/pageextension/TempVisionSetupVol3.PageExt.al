pageextension 50312 HISTempVisionSetupVol3 extends TempVisionSetupVol3TVX
{
    layout
    {
        addafter("GE/Absence Reg. Journal Direct")
        {
            field("HISGE/Export Agiles"; Rec."HISGE/Export Agiles")
            {
                ApplicationArea = all;
            }
        }
    }
}
