pageextension 50078 "HISGeneral Posting Setup" extends "General Posting Setup"
{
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
        InventorySetupLoc.Get();
        PostInvAdjmtAccountsVisible := InventorySetupLoc.HISPostInvAdjmtwithChanges;
    end;
}

