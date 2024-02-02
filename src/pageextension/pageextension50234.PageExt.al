#pragma implicitwith disable
pageextension 50234 HISpageextension50234 extends "kvspsaJob Forecast Subform"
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
            field("HISEffort Range Code"; Rec."hisEffort Range Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISFC Overhead Level 1 (LCY)"; Rec."hisFC Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Overhead Level 2 (LCY)"; Rec."HISFC Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Administration Oh. (LCY)"; Rec."hisFC Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Sales Overhead (LCY)"; Rec."hisFC Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Risk Overhead (LCY)"; Rec."HISFC Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Interest Overhead (LCY)"; Rec."HISFC Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Total Cost with Oh. (LCY)"; Rec."HISFC Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC DL Overhead Level 1 (LCY)"; Rec."HISFC DL Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Overhead Level 2 (LCY)"; Rec."HISFC DL Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Administr. Oh. (LCY)"; Rec."HISFC DL Administr. Oh. (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Sales Overhead (LCY)"; Rec."HISFC DL Sales Overhead (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Risk Overhead (LCY)"; Rec."HISFC DL Risk Overhead (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Interest Overhead (LCY)"; Rec."HISFC DL Interest Overhead (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Total Cost w. Oh. (LCY)"; Rec."HISFC DL Total Cost w. Oh. (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Administration Oh. (LCY)"; Rec."HISUsg. Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Interest Overhead (LCY)"; Rec."HISUsg. Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Total Cost with Oh. (LCY)"; Rec."HISUsg. Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore

