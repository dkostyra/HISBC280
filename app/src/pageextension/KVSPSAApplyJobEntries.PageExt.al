pageextension 50225 "HISKVSPSAApply Job Entries" extends "KVSPSAApply Job Entries"
{
    layout
    {
        addafter(TotalCostLCY)
        {
            field("HISOverhead Level 1 (LCY)"; Rec."HISOverhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISOverhead Level 2 (LCY)"; Rec."HISOverhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISAdministrationOverhead(LCY)"; Rec."HISAdministrationOverhead(LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISSales Overhead (LCY)"; Rec."HISSales Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISRisk Overhead (LCY)"; Rec."HISRisk Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISInterest Overhead (LCY)"; Rec."HISInterest Overhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
            field("HISTotalCostwithOverhead (LCY)"; Rec."HISTotalCostwithOverhead (LCY)")
            {
                ApplicationArea = All;
                Visible = false;

            }
        }
    }
}

