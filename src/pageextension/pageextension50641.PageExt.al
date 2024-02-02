#pragma implicitwith disable
pageextension 50641 HISpageextension50641 extends "CDC Document Split and Merge"
{
    // HIS.DAKO 2022-11-18  New Fields "E-Mail Date", "E-Mail Subject"
    layout
    {
        addafter(Description)
        {
            field("HISE-Mail Date"; Rec."HISE-Mail Date")
            {
            }
            field("HISE-Mail Subject"; Rec."HISE-Mail Subject")
            {
            }
        }
    }
}

#pragma implicitwith restore

