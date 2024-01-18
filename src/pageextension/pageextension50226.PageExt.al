pageextension 50226 HISpageextension50226 extends "Budget Line To-Do Card"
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
        addafter(PSPLine)
        {
            group("HISJob Reporting")
            {
                Caption = 'Job Reporting';
                field("HISEffort Type Code"; "Effort Type Code")
                {
                }
                field("HISBudget Overhead Level 1 (LCY)"; "Budget Overhead Level 1 (LCY)")
                {
                }
                field("HISBudget Overhead Level 2 (LCY)"; "Budget Overhead Level 2 (LCY)")
                {
                }
                field("HISBudget Administr. Oh. (LCY)"; "Budget Administr. Oh. (LCY)")
                {
                }
                field("HISBudget Sales Overhead (LCY)"; "Budget Sales Overhead (LCY)")
                {
                }
                field("HISBudget Risk Overhead (LCY)"; "Budget Risk Overhead (LCY)")
                {
                }
                field("HISBudget Interest Overhead (LCY)"; "Budget Interest Overhead (LCY)")
                {
                }
                field("HISBudget Total Cost w. Oh. (LCY)"; "Budget Total Cost w. Oh. (LCY)")
                {
                }
                field("HISUsg. Overhead Level 1 (LCY)"; "Usg. Overhead Level 1 (LCY)")
                {
                }
                field("HISUsg. Overhead Level 2 (LCY)"; "Usg. Overhead Level 2 (LCY)")
                {
                }
                field("HISUsg. Administration Oh. (LCY)"; "Usg. Administration Oh. (LCY)")
                {
                }
                field("HISUsg. Sales Overhead (LCY)"; "Usg. Sales Overhead (LCY)")
                {
                }
                field("HISUsg. Risk Overhead (LCY)"; "Usg. Risk Overhead (LCY)")
                {
                }
                field("HISUsg. Interest Overhead (LCY)"; "Usg. Interest Overhead (LCY)")
                {
                }
                field("HISUsg. Total Cost with Oh. (LCY)"; "Usg. Total Cost with Oh. (LCY)")
                {
                }
            }
        }
    }
}

