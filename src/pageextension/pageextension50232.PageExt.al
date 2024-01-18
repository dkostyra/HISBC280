pageextension 50232 HISpageextension50232 extends "Job Controling List Part"
{
    // #1..25
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     111          Add Columns
    //                                       - Responsible Name
    //                                       - Sell-to name
    //                                       - Bill to Name
    layout
    {
        addafter("No.")
        {
            field("HISSell-to Name"; "Sell-to Name")
            {
                Description = 'KVS New';
            }
            field("HISBill-to Name"; "Bill-to Name")
            {
                Description = 'KVS New';
            }
        }
        addafter("Person Responsible")
        {
            field("HISResponsible Name"; "Responsible Name")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
        }
    }
}

