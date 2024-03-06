#pragma implicitwith disable
pageextension 50641 "HISCDCDocumentSplitandMerge" extends "CDC Document Split and Merge"
{
    // HIS.DAKO 2022-11-18  New Fields "E-Mail Date", "E-Mail Subject"
    layout
    {
        addafter(Description)
        {
            field("HISE-Mail Date"; Rec."HISE-Mail Date")
            {
                ApplicationArea = All;
            }
            field("HISE-Mail Subject"; Rec."HISE-Mail Subject")
            {
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore
