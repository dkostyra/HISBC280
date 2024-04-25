pageextension 50080 "HISGeneral Posting Setup Card" extends "General Posting Setup Card"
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
        addafter(Inventory)
        {
            group(HISManufacturing)
            {
                Caption = 'Manufacturing';
                Visible = PostInvAdjmtAccountsVisible;
                field(HISDirectCostCapacityAccount; Rec.HISDirectCostCapacityAccount)
                {
                    ApplicationArea = All;
                }
                field("HISOverhead Capacity Account"; Rec."HISOverhead Capacity Account")
                {
                    ApplicationArea = All;
                }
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