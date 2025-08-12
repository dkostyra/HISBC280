pageextension 50641 HISCDCDocumentSplitandMerge extends "CDC Document Split and Merge"
{
    layout
    {
        addafter(Description)
        {
            field("HISE-Mail Date"; Rec."HISE-Mail Date") { ApplicationArea = All; }
            field("HISE-Mail Subject"; Rec."HISE-Mail Subject") { ApplicationArea = All; }
        }
    }
}
