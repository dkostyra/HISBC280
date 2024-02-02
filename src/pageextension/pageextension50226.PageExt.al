#pragma implicitwith disable
pageextension 50226 HISpageextension50226 extends "KVSPSABudget Line To-Do Card"
{
    // #1..36
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     51           New Field Effort Type
    //                         54           Add New Fields for Additions
    layout
    {
        addafter(PSPLineGrp)
        {
            group("HISJob Reporting")
            {
                Caption = 'Job Reporting';
                field("HISEffort Type Code"; Rec."HISEffort Type Code") { }
                field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)") { }
                field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)") { }
                field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)") { }
                field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)") { }
                field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)") { }
                field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)") { }
                field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)") { }
                field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)") { }
                field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)") { }
                field("HISUsg. Administration Oh. (LCY)"; Rec."HISUsgAdministration Oh (LCY)") { }
                field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)") { }
                field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)") { }
                field("HISUsg. Interest Overhead (LCY)"; Rec."HISUsgInterest Overhead (LCY)") { }
                field("HISUsg. Total Cost with Oh. (LCY)"; Rec."HISUsgTotalCost with Oh. (LCY)") { }
            }
        }
    }
}

#pragma implicitwith restore

