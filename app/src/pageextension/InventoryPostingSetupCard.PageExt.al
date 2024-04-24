pageextension 50137 "HISInventoryPostingSetupCard" extends "Inventory Posting Setup Card"
{
    layout
    {
        addafter("Subcontracted Variance Account")
        {
            field("HISConsumption Account No."; Rec."HISConsumption Account No.")
            {
                ApplicationArea = All;
                Visible = PostInvAdjmtAccountsVisible;
            }
            field(HISAccNoChangefSemifinGoods; Rec.HISAccNoChangefSemifinGoods)
            {
                ApplicationArea = All;
                Visible = PostInvAdjmtAccountsVisible;
            }
            field(HISAccNoChangefFinishedGoods; Rec.HISAccNoChangefFinishedGoods)
            {
                ApplicationArea = All;
                Visible = PostInvAdjmtAccountsVisible;
            }
            field("HISMfg. Overhead Account No."; Rec."HISMfg. Overhead Account No.")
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
        InventorySetup: Record "Inventory Setup";
    begin
        InventorySetup.Get();
        PostInvAdjmtAccountsVisible := InventorySetup.HISPostInvAdjmtwithChanges;
    end;
}

