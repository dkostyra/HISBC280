pageextension 50236 HISpageextension50236 extends "FC Hist. Data"
{
    // #1..18
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     50           Add Budget Line No, Detail Line No.
    //                         54           Add Addition Fields
    layout
    {
        addafter("PSP Version No.")
        {
            field("HISBudget Line No."; "Budget Line No.")
            {
                Description = 'KVS New';
            }
        }
        addafter("Amount (LCY)")
        {
            field("HISOverhead Level 1 (LCY)"; "Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISOverhead Level 2 (LCY)"; "Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISAdministration Overhead (LCY)"; "Administration Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISSales Overhead (LCY)"; "Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISRisk Overhead (LCY)"; "Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISInterest Overhead (LCY)"; "Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISTotal Cost with Overhead (LCY)"; "Total Cost with Overhead (LCY)")
            {
                Description = 'KVS New';
            }
        }
        addafter("Description 2")
        {
            field("HISJob Forecast Line No."; "Job Forecast Line No.")
            {
                Description = 'KVS New';
                Visible = false;
            }
        }
    }
}

