pageextension 50040 HISpageextension50040 extends "Job Ledger Entries Preview"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     54           Add New Fields:
    //                                       - Overhead Level 1 (LCY)
    //                                       - Overhead Level 2 (LCY)
    //                                       - Administration Overhead (LCY)
    //                                       - Sales Overhead (LCY)
    //                                       - Risk Overhead (LCY)
    //                                       - Interest Overhead (LCY)
    //                                       - Total Cost with Overhead (LCY)
    layout
    {
        addafter("Total Cost (LCY)")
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

