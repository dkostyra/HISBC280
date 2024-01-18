pageextension 50188 HISpageextension50188 extends "Job Entry:Change Budgetline"
{
    // #1..26
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     54           Add New Fields:
    //                                       - 50500 Overhead Level 1 (LCY) (Decimal)
    //                                       - 50501 Overhead Level 2 (LCY) (Decimal)
    //                                       - 50502 Administration Overhead (LCY) (Decimal)
    //                                       - 50503 Sales Overhead (LCY) (Decimal)
    //                                       - 50504 Risk Overhead (LCY) (Decimal)
    //                                       - 50505 Interest Overhead (LCY) (Decimal)
    //                                       - 50510 Total Cost with Overhead (LCY) (Decimal)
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

