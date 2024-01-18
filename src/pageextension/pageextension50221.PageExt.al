pageextension 50221 HISpageextension50221 extends "PSA Job Account Entries"
{
    // #1..18
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     54           Add New Fields for Addition
    layout
    {
        addafter("Total Price")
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
    }
}

