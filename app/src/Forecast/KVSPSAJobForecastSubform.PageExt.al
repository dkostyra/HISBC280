#pragma warning disable AL0432 // TODO: - // ToDo : Forecast
pageextension 50234 "HISKVSPSAJob Forecast Subform" extends "KVSPSAJob Forecast Subform"
{
    layout
    {
        addafter(Comment)
        {
            field("HISEffort Range Code"; Rec."HISEffort Range Code")
            {
                ApplicationArea = All;

                Visible = false;
            }
            field(HISFCOverheadLevel1LCY; Rec.HISFCOverheadLevel1LCY)
            {
                ApplicationArea = All;

            }
            field(HISFCOverheadLevel2LCY; Rec.HISFCOverheadLevel2LCY)
            {
                ApplicationArea = All;

            }
            field(HISFCAdministrationOhLCY; Rec.HISFCAdministrationOhLCY)
            {
                ApplicationArea = All;

            }
            field(HISFCSalesOverheadLCY; Rec.HISFCSalesOverheadLCY)
            {
                ApplicationArea = All;

            }
            field(HISFCRiskOverheadLCY; Rec.HISFCRiskOverheadLCY)
            {
                ApplicationArea = All;

            }
            field(HISFCInterestOverheadLCY; Rec.HISFCInterestOverheadLCY)
            {
                ApplicationArea = All;

            }
            field("HISFCTotalCostWithOh(LCY)"; Rec.HISFCTotalCostWithOhLCY)
            {
                ApplicationArea = All;

            }
            field("HISFCDLOverheadLevel1(LCY)"; Rec."HISFCDLOverheadLevel1(LCY)")
            {
                ApplicationArea = All;

                DrillDown = false;
            }
            field("HISFCDLOverheadLevel2(LCY)"; Rec."HISFCDLOverheadLevel2(LCY)")
            {
                ApplicationArea = All;

                DrillDown = false;
            }
            field("HISFC DL Administr. Oh. (LCY)"; Rec."HISFC DL Administr. Oh. (LCY)")
            {
                ApplicationArea = All;

                DrillDown = false;
            }
            field("HISFC DL Sales Overhead (LCY)"; Rec."HISFC DL Sales Overhead (LCY)")
            {
                ApplicationArea = All;

                DrillDown = false;
            }
            field("HISFC DL Risk Overhead (LCY)"; Rec."HISFC DL Risk Overhead (LCY)")
            {
                ApplicationArea = All;

                DrillDown = false;
            }
            field("HISFCDLInterestOverhead(LCY)"; Rec."HISFCDLInterestOverhead(LCY)")
            {
                ApplicationArea = All;

                DrillDown = false;
            }
            field("HISFCDLTotalCostwOh(LCY)"; Rec."HISFCDLTotalCostwOh(LCY)")
            {
                ApplicationArea = All;

                DrillDown = false;
            }
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgAdministrationOh(LCY)"; Rec."HISUsgAdministrationOh(LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgInterestOverhead(LCY)"; Rec."HISUsgInterestOverhead(LCY)")
            {
                ApplicationArea = All;

            }
            field("HISUsgTotalCostWithOh(LCY)"; Rec."HISUsgTotalCostWithOh(LCY)")
            {
                ApplicationArea = All;

            }
        }
    }
}
#pragma warning restore AL0432
