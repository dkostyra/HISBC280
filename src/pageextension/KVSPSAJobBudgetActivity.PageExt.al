#pragma implicitwith disable
pageextension 50253 "HISKVSPSA JobBudgetActivity" extends "KVSPSA JobBudgetActivity"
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
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISSupplement Number"; Rec."HISSupplement Number")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter(Progress)
        {
            field(HISQuantity; Rec.Quantity)
            {
                ApplicationArea = All;
            }
            field("HISUsage Qty. (Base)"; Rec."Usage Qty. (Base)")
            {
                ApplicationArea = All;
            }
            field("HISQty. Time Obligo (Base)"; Rec."Qty. Time Obligo (Base)")
            {
                ApplicationArea = All;
            }
            field("HISQty. to Complete"; Rec."Qty. to Complete")
            {
                ApplicationArea = All;
            }
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgAdministrationOh(LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgInterestOverhead(LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsgTotalCostwithOh(LCY)"; Rec."HISUsgTotalCost with Oh. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore
