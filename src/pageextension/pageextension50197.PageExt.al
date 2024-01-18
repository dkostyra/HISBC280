pageextension 50197 HISpageextension50197 extends "PSP Job Budget Line Template"
{
    // #1..20
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     185          New Field 50610 Effort Type Code
    //                         697          New Fields: "Purchase By Vendor", "Direct Unit Cost (LCY)"
    //                         200053730    New Field "Budget Calculation"
    layout
    {
        addafter("Work Type Code")
        {
            field("HISEffort Type Code"; "Effort Type Code")
            {
                Description = 'KVS New';
            }
        }
        addafter("Invoicing Unit of Measure Code")
        {
            field("HISDirect Unit Cost (LCY)"; "Direct Unit Cost (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Calculation"; "Budget Calculation")
            {
                Description = 'KVS New';
            }
            field("HISPurchase By Vendor"; "Purchase By Vendor")
            {
                Description = 'KVS New';
            }
        }
    }
}

