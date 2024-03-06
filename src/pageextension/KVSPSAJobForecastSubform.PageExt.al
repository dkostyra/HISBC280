#pragma implicitwith disable
#pragma warning disable AL0432

pageextension 50234 "HISKVSPSAJob Forecast Subform" extends "KVSPSAJob Forecast Subform"
{
    // #1..24
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     51           Add Effort Range Code
    //                         54           Add Addition Fields
    layout
    {
        addafter(Comment)
        {
            field("HISEffort Range Code"; Rec."HISEffort Range Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
            field("HISFC Overhead Level 1 (LCY)"; Rec."HISFC Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFC Overhead Level 2 (LCY)"; Rec."HISFC Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFC Administration Oh. (LCY)"; Rec."HISFC Administration Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFC Sales Overhead (LCY)"; Rec."HISFC Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFC Risk Overhead (LCY)"; Rec."HISFC Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFC Interest Overhead (LCY)"; Rec."HISFC Interest Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFCTotalCostwithOh(LCY)"; Rec."HISFCTotalCostwithOh(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFCDLOverheadLevel1(LCY)"; Rec."HISFCDLOverheadLevel1(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFCDLOverheadLevel2(LCY)"; Rec."HISFCDLOverheadLevel2(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Administr. Oh. (LCY)"; Rec."HISFC DL Administr. Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Sales Overhead (LCY)"; Rec."HISFC DL Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Risk Overhead (LCY)"; Rec."HISFC DL Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFCDLInterestOverhead(LCY)"; Rec."HISFCDLInterestOverhead(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFCDLTotalCostwOh(LCY)"; Rec."HISFCDLTotalCostwOh(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgAdministrationOh(LCY)"; Rec."HISUsgAdministrationOh(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgInterestOverhead(LCY)"; Rec."HISUsgInterestOverhead(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgTotalCostwithOh(LCY)"; Rec."HISUsgTotalCostwithOh(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}
#pragma warning restore AL0432
#pragma implicitwith restore
