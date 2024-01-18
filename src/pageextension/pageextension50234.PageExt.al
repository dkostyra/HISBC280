pageextension 50234 HISpageextension50234 extends "Job Forecast Subform"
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
            field("HISEffort Range Code"; "Effort Range Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISFC Overhead Level 1 (LCY)"; "FC Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Overhead Level 2 (LCY)"; "FC Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Administration Oh. (LCY)"; "FC Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Sales Overhead (LCY)"; "FC Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Risk Overhead (LCY)"; "FC Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Interest Overhead (LCY)"; "FC Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Total Cost with Oh. (LCY)"; "FC Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC DL Overhead Level 1 (LCY)"; "FC DL Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Overhead Level 2 (LCY)"; "FC DL Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Administr. Oh. (LCY)"; "FC DL Administr. Oh. (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Sales Overhead (LCY)"; "FC DL Sales Overhead (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Risk Overhead (LCY)"; "FC DL Risk Overhead (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Interest Overhead (LCY)"; "FC DL Interest Overhead (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFC DL Total Cost w. Oh. (LCY)"; "FC DL Total Cost w. Oh. (LCY)")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISUsg. Overhead Level 1 (LCY)"; "Usg. Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; "Usg. Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Administration Oh. (LCY)"; "Usg. Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; "Usg. Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; "Usg. Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Interest Overhead (LCY)"; "Usg. Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Total Cost with Oh. (LCY)"; "Usg. Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
            }
        }
    }
}

