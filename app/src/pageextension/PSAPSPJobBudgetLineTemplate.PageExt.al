pageextension 50197 HISPSAPSPJobBudgetLineTemplate extends KVSPSAPSPJobBudgetLineTemplate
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
        addafter(WorkTypeCode)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;

            }
        }
        addafter(InvoicingUnitofMeasureCode)
        {
            field("HISDirect Unit Cost (LCY)"; Rec."HISDirect Unit Cost (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISBudget Calculation"; Rec."HISBudget Calculation")
            {
                ApplicationArea = All;

            }
            field("HISPurchase By Vendor"; Rec."HISPurchase By Vendor")
            {
                ApplicationArea = All;

            }
        }
    }
}

