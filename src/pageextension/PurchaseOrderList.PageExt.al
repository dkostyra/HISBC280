#pragma implicitwith disable
pageextension 50162 "HISPurchase Order List" extends "Purchase Order List"
{
    // #1..57
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     286          New Field HISFinishEntry
    //                         679          New Field: "Created by"
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-30  stw     600,956      Implemented ECM Back Again
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS0471  2020-01-10  DAKO   100048461    New Fields "Outst. Amt. w. OH Lvl 1 (LCY)"
    //                                                         "Outst. Amt. w. OH Lvl 2 (LCY)"
    //                                                         "Outst. Amt. (LCY)"
    // 003 HIS080  2020-05-11   DAKO   100054386    New Field "Purchase Order Type", "Vendor Posting Group"
    // 004 HIS145  2020-10-28   DAKO   100054357    New Field "aWF Status"
    // 005 HIS146  2020-10-29   DAKO   HIS146       New Field "HISCustomer Reference"
    // 006 HIS231  2021-03-16   DAKO   200047413    New Field "Promised Receipt Date"
    // 007 HIS285  2021-06-16   DAKO   200052162    Promised Delivery Date editable
    // 008 HIS     2021-11-10   DAKO   (LUDU 600)   Added FilePlan
    layout
    {
        //Unsupported feature: Property Modification (Name) on ""No."(Control 2)".

        modify("Posting Description")
        {
            Description = 'HIS New';
        }
        addafter("Posting Description")
        {
            field("HISVendor Posting Group"; Rec."Vendor Posting Group")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("Vendor Authorization No.")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Posting Date")
        {
            field("HISPromised Receipt Date"; Rec."Promised Receipt Date")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Purchaser Code")
        {
            field("HISPurchase Order Type"; Rec.KVSKBAPurchaseOrderType)
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter(Status)
        {
            field("HISaWF Status Name"; Rec."HISaWF Status Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Amount Including VAT")
        {
            field("HISOutst. Amt. w. OH Lvl 1 (LCY)"; Rec."HISOutstAmt w. OH Lvl 1 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISOutst. Amt. w. OH Lvl 2 (LCY)"; Rec."HISOutstAmt w. OH Lvl 2 (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISOutst. Amt. (LCY)"; Rec."HISOutst. Amt. (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISFinish Entry"; Rec.HISFinishEntry)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            // field("HISCreated By"; "KVSPSACreated By")
            // {
            //     Description = 'KVS New';
            // }
        }
        // ToDo : ECM File Plan Integration
        // addafter(Control1905767507)
        // {
        //     part(FilePlan; HISFilePlan)
        //     {
        //         Caption = 'File Plan';
        //         Description = 'ECM';
        //         Visible = true;
        //     }
        // }
        //moveafter("Buy-from Vendor Name"; "Posting Description")
    }
    actions
    {
        addafter("Co&mments")
        {
            action("HISLine List")
            {
                ApplicationArea = All;
                Caption = 'Line List';
                Image = Line;

                trigger OnAction()
                var
                    rPurchLine: Record "Purchase Line";
                    pLineList: Page "HISPurch. Order Lines HLG";
                begin
                    // HIS.Dako++
                    rPurchLine.SetRange("Document No.", Rec."No.");
                    pLineList.SetTableView(rPurchLine);
                    pLineList.RunModal();
                    // HIS.Dako--
                end;
            }
        }
    }

    //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    SetControlAppearance;
    CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    SetControlAppearance;
    CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);

    // START ECM001.stw
    if FilePlanActive then begin
      CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
      CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
    end;
    // STOP ECM001.stw
    */
    //end;

    //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

    //trigger (Variable: _ECMLoc_)()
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
    if GetFilter(Receive) <> '' then
      FilterPartialReceived;
    if GetFilter(Invoice) <> '' then
    #4..7
    JobQueueActive := PurchasesPayablesSetup.JobQueueActive;

    CopyBuyFromVendorFilter;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..10

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header",2);
    // STOP ECM001.stw

    // HIS.DAKO++
    SetVendorFilter;
    // HIS.DAKO--
    */
    //end;

    local procedure _HIS_()
    begin
    end;

    local procedure SetVendorFilter()
    var
        rPurchSetup: Record "Purchases & Payables Setup";
        rUserSetup: Record "User Setup";
    begin
        rUserSetup.Get(UserId);
        if rUserSetup."HISAll Vendors visible" then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            Rec.FilterGroup(0);
        end;
    end;
}

#pragma implicitwith restore
