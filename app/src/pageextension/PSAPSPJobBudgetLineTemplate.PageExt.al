pageextension 50197 HISPSAPSPJobBudgetLineTemplate extends KVSPSAPSPJobBudgetLineTemplate
{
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

