pageextension 50137 HISpageextension50137 extends "Inventory Posting Setup Card"
{
    layout
    {
        addafter("Subcontracted Variance Account")
        {
            field("HISConsumption Account No."; "Consumption Account No.")
            {
                Visible = PostInvAdjmtAccountsVisible;
            }
            field("HISAccNo Change f. Semifin. Goods"; "AccNo Change f. Semifin. Goods")
            {
                Visible = PostInvAdjmtAccountsVisible;
            }
            field("HISAccNo Change f. Finished Goods"; "AccNo Change f. Finished Goods")
            {
                Visible = PostInvAdjmtAccountsVisible;
            }
            field("HISMfg. Overhead Account No."; "Mfg. Overhead Account No.")
            {
                Visible = PostInvAdjmtAccountsVisible;
            }
        }
    }

    var
        _KVS_: Boolean;
        [InDataSet]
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

