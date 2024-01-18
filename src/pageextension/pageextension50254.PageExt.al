pageextension 50254 HISpageextension50254 extends "PSA PSP-Line (Activity)"
{
    // #1..32
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     39           Add "Outline Agreement No.", Outline Agreement Performance
    //                         51           New Fields Addendum, Effort Range Code
    //                         50           Show New Forecasts Fields Quantity FC, Total Cost (LCY) FC, Total Price (LCY) FC
    //                         54           Add New Fields for Additions
    //                         39           Add Job No.
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS146  2020-10-30  DAKO    HIS146       New Field "Customer Reference"
    layout
    {
        addfirst(Control5025855)
        {
            field("HISJob No."; "Job No.")
            {
                Description = 'KVS New';
            }
        }
        addafter(Description)
        {
            field("HISOutline Agreement Performance"; "Outline Agreement Performance")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISOutline Agreement No."; "Outline Agreement No.")
            {
                Description = 'KVS New';
                Visible = false;
            }
        }
        addafter("Invoicing Type")
        {
            field("HISCustomer Reference"; "Customer Reference")
            {
                Description = 'HIS New';
            }
        }
        addafter("Total Cost (LCY)")
        {
            field("HISPSP Overhead Level 1 (LCY)"; "PSP Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Overhead Level 2 (LCY)"; "PSP Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Administration Oh. (LCY)"; "PSP Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Sales Overhead (LCY)"; "PSP Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Risk Overhead (LCY)"; "PSP Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Interest Overhead (LCY)"; "PSP Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPSP Total Cost with Oh. (LCY)"; "PSP Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
            }
        }
        addafter("No Transfer To TempVision")
        {
            field(HISAddendum; Addendum)
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISEffort Range Code"; "Effort Range Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQuantity FC"; "Quantity FC")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISTotal Cost (LCY) FC"; "Total Cost (LCY) FC")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISTotal Price (LCY) FC"; "Total Price (LCY) FC")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISFC Overhead Level 1 (LCY)"; "FC Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Overhead Level 2 (LCY)"; "FC Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Administration Oh. (LCY)"; "FC Administration Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Sales Overhead (LCY)"; "FC Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Risk Overhead (LCY)"; "FC Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Interest Overhead (LCY)"; "FC Interest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISFC Total Cost with Oh. (LCY)"; "FC Total Cost with Oh. (LCY)")
            {
                Description = 'KVS New';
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

