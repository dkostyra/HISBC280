pageextension 50253 HISpageextension50253 extends "PSA Job Budget (Activity)"
{
    // #1..34
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     51           New Field Effort Type
    //                         54           Add New Fields for Additions
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS177  2021-01-14  DAKO    200043651    New Field "Description 2"
    // 002 HIS     2023-07-18  DAKO                 New Fields "Quantity", "Usage Quantity (Base)", "Qty. Time Obligo (Base)", "Qty. to Complete"
    // 002 HIS     2023-10-31  DAKO                 New Field "Supplement Number"
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; "Description 2")
            {
                Description = 'HIS New';
            }
            field("HISSupplement Number"; "Supplement Number")
            {
                Editable = false;
            }
        }
        addafter("Progress %")
        {
            field(HISQuantity; Quantity)
            {
            }
            field("HISUsage Qty. (Base)"; "Usage Qty. (Base)")
            {
            }
            field("HISQty. Time Obligo (Base)"; "Qty. Time Obligo (Base)")
            {
            }
            field("HISQty. to Complete"; "Qty. to Complete")
            {
            }
            field("HISEffort Type Code"; "Effort Type Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISBudget Overhead Level 1 (LCY)"; "Budget Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; "Budget Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; "Budget Administr. Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; "Budget Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; "Budget Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; "Budget Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; "Budget Total Cost w. Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 1 (LCY)"; "Usg. Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; "Usg. Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Administration Oh. (LCY)"; "Usg. Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; "Usg. Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; "Usg. Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Interest Overhead (LCY)"; "Usg. Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Total Cost with Oh. (LCY)"; "Usg. Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
            }
        }
    }
}

