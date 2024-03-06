#pragma implicitwith disable
pageextension 50080 "HISGeneral Posting Setup Card" extends "General Posting Setup Card"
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
                Description = 'KVS New';
            }
            field(HISPhysInventoryAdjmtAccount; Rec.HISPhysInventoryAdjmtAccount)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter(Inventory)
        {
            group(HISManufacturing)
            {
                Caption = 'Manufacturing';
                Description = 'KVS New';
                Visible = PostInvAdjmtAccountsVisible;
                field(HISDirectCostCapacityAccount; Rec.HISDirectCostCapacityAccount)
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISOverhead Capacity Account"; Rec."HISOverhead Capacity Account")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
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
