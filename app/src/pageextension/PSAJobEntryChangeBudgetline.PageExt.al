pageextension 50188 HISPSAJobEntryChangeBudgetline extends KVSPSAJobEntryChangeBudgetline
{
    layout
    {
        addafter(TotalCostLCY)
        {
            field("HISOverhead Level 1 (LCY)"; Rec."HISOverhead Level 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISOverhead Level 2 (LCY)"; Rec."HISOverhead Level 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISAdministrationOverhead(LCY)"; Rec."HISAdministrationOverhead(LCY)")
            {
                ApplicationArea = All;

            }
            field("HISSales Overhead (LCY)"; Rec."HISSales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISRisk Overhead (LCY)"; Rec."HISRisk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISInterest Overhead (LCY)"; Rec."HISInterest Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISTotalCostwithOverhead (LCY)"; Rec."HISTotalCostwithOverhead (LCY)")
            {
                ApplicationArea = All;

            }
        }
    }
}

