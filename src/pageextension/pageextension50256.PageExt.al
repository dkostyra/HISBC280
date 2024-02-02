#pragma implicitwith disable
pageextension 50256 HISpageextension50256 extends "KVSPSA Job Budget"
{
    // #1..59
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     51           New Field Effort Type
    //                         54           Add New Fields for Additions
    //                         61           New Action "Split Lines by Amount"
    layout
    {
        addafter(TotalCostLCY)
        {
            field("HISBudget Overhead Level 1 (LCY)"; Rec."HISBudgetOverheadLevel 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Overhead Level 2 (LCY)"; Rec."HISBudgetOverheadLevel 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Administr. Oh. (LCY)"; Rec."HISBudget Administr. Oh. (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Sales Overhead (LCY)"; Rec."HISBudget Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Risk Overhead (LCY)"; Rec."HISBudget Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Interest Overhead (LCY)"; Rec."HISBudgetInterestOverhead(LCY)")
            {
                Description = 'KVS New';
            }
            field("HISBudget Total Cost w. Oh. (LCY)"; Rec."HISBudgetTotalCost w Oh (LCY)")
            {
                Description = 'KVS New';
            }
        }
        addafter(UsageCostLCY)
        {
            field("HISUsg. Overhead Level 1 (LCY)"; Rec."HISUsg. Overhead Level 1 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Overhead Level 2 (LCY)"; Rec."HISUsg. Overhead Level 2 (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Administration Oh. (LCY)"; Rec."HISUsgAdministration Oh (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Sales Overhead (LCY)"; Rec."HISUsg. Sales Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Risk Overhead (LCY)"; Rec."HISUsg. Risk Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Interest Overhead (LCY)"; Rec."HISUsgInterest Overhead (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISUsg. Total Cost with Oh. (LCY)"; Rec."HISUsgTotalCost with Oh. (LCY)")
            {
                Description = 'KVS New';
            }
        }
        addafter(QtyunpTimeSheet)
        {
            field("HISEffort Type Code"; Rec."HISEffort Type Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
        }
    }
    actions
    {
        addafter(SplitLine)
        {
            action(HISKVSSplitLineByDirectUnitCost)
            {
                Caption = 'Split Line by Direct Unit Cost';
                Description = 'KVS New';
                Image = Splitlines;

                trigger OnAction()
                var
                    ExtPSAJobBudgetLineLoc: Codeunit "HISExt. PSA Job Budget Line";
                begin
                    // START KVS001.stw
                    ExtPSAJobBudgetLineLoc.SplitLineByAmount(Rec);
                    CurrPage.Update(false);
                    // START KVS001.stw
                end;
            }
        }
    }
}

#pragma implicitwith restore

