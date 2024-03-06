#pragma implicitwith disable
pageextension 50136 "HISInventory Posting Setup" extends "Inventory Posting Setup"
{
    // #2..7
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-05-12  stw     HOER46-95    Implement Inventory Change Posting
    layout
    {
        addafter("Mfg. Overhead Variance Account")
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

    //Unsupported feature: Code Insertion on "OnInit".

    //trigger OnInit()
    //Parameters and return type have not been exported.
    //begin
    /*
    // START KVS001.stw
    PostInvAdjmtAccountsVisible := true;
    // STOP KVS001.stw
    */
    //end;

    //Unsupported feature: Code Insertion on "OnOpenPage".

    //trigger OnOpenPage()
    //var
    //_KVSLoc_: Boolean;
    //InventorySetupLoc: Record "Inventory Setup";
    //begin
    /*
    // START KVS001.stw
    InventorySetupLoc.Get;
    PostInvAdjmtAccountsVisible := InventorySetupLoc."Post Inv. Adjmt. with Changes";
    // STOP KVS001.stw
    */
    //end;
}

#pragma implicitwith restore
