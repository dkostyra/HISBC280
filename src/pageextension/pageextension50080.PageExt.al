#pragma implicitwith disable
pageextension 50080 HISpageextension50080 extends "General Posting Setup Card"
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
                Description = 'KVS New';
                ApplicationArea = All;
            }
            field("HISPhys. Inventory Adjmt. Account"; Rec."HISPhys. Inventory Adjmt. Account")
            {
                Description = 'KVS New';
                ApplicationArea = All;
            }
        }
        addafter(Inventory)
        {
            group(HISManufacturing)
            {
                Caption = 'Manufacturing';
                Description = 'KVS New';
                Visible = PostInvAdjmtAccountsVisible;
                field("HISDirect Cost Capacity Account"; Rec."HISDirect Cost Capacity Account")
                {
                    Description = 'KVS New';
                    ApplicationArea = All;
                }
                field("HISOverhead Capacity Account"; Rec."HISOverhead Capacity Account")
                {
                    Description = 'KVS New';
                    ApplicationArea = All;
                }
            }
        }
    }

    var
        _KVSLoc_: Boolean;
        InventorySetupLoc: Record "Inventory Setup";

    var
        _KVS_: Boolean;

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

