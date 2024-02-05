#pragma implicitwith disable
pageextension 50078 HISpageextension50078 extends "General Posting Setup"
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
            field("HISRevaluation Inv. Adjmt. Acc."; Rec."HISRevaluation Inv. Adjmt. Acc.")
            {
                ApplicationArea = All;
            }
            field("HISPhys. Inventory Adjmt. Account"; Rec."HISPhys. Inventory Adjmt. Account")
            {
                ApplicationArea = All;
            }
        }
        addafter("Overhead Applied Account")
        {
            field("HISDirect Cost Capacity Account"; Rec."HISDirect Cost Capacity Account")
            {
                Visible = PostInvAdjmtAccountsVisible;
                ApplicationArea = All;
            }
            field("HISOverhead Capacity Account"; Rec."HISOverhead Capacity Account")
            {
                Visible = PostInvAdjmtAccountsVisible;
                ApplicationArea = All;
            }
        }
    }

    var
        _KVSLoc_: Boolean;
        InventorySetupLoc: Record "Inventory Setup";

    var
        _KVS_: Integer;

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


    //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

    //trigger (Variable: _KVSLoc_)()
    //Parameters and return type have not been exported.
    //begin
    /*
    */
    //end;


    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    SetAccountsVisibility(
      PmtToleranceVisible,PmtDiscountVisible,SalesInvDiscVisible,SalesLineDiscVisible,PurchInvDiscVisible,PurchLineDiscVisible);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    SetAccountsVisibility(
      PmtToleranceVisible,PmtDiscountVisible,SalesInvDiscVisible,SalesLineDiscVisible,PurchInvDiscVisible,PurchLineDiscVisible);

    // START KVS001.stw
    InventorySetupLoc.Get;
    PostInvAdjmtAccountsVisible := InventorySetupLoc."Post Inv. Adjmt. with Changes";
    // STOP KVS001.stw
    */
    //end;
}

#pragma implicitwith restore

