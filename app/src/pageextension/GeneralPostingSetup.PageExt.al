pageextension 50078 "HISGeneral Posting Setup" extends "General Posting Setup"
{
    // #1..7
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-05-12  stw     HOER46-95    Implement Inventory Change Posting
    layout
    {
        addafter("Inventory Adjmt. Account")
        {
            field(HISRevaluationInvAdjmtAcc; Rec.HISRevaluationInvAdjmtAcc)
            {
                ApplicationArea = All;
            }
            field(HISPhysInventoryAdjmtAccount; Rec.HISPhysInventoryAdjmtAccount)
            {
                ApplicationArea = All;
            }
        }
        addafter("Overhead Applied Account")
        {
            field(HISDirectCostCapacityAccount; Rec.HISDirectCostCapacityAccount)
            {
                ApplicationArea = All;
                Visible = PostInvAdjmtAccountsVisible;
            }
            field("HISOverhead Capacity Account"; Rec."HISOverhead Capacity Account")
            {
                ApplicationArea = All;
                Visible = PostInvAdjmtAccountsVisible;
            }
        }
    }

    var

        PostInvAdjmtAccountsVisible: Boolean;

    trigger OnOpenPage()
    var
        InventorySetupLoc: Record "Inventory Setup";
    begin
        //ToDo wirklich notwendig?
        PostInvAdjmtAccountsVisible := true;

        InventorySetupLoc.Get();
        PostInvAdjmtAccountsVisible := InventorySetupLoc.HISPostInvAdjmtwithChanges;
    end;
}

