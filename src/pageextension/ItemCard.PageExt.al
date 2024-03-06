#pragma implicitwith disable
pageextension 50014 "HISItem Card" extends "Item Card"
{
    // #1..109
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     51           New Field Effort Type
    //                         257          Set Importance property from "Description 2" from "Additional" to default
    //                         1021         New Field "Inventory Value Zero"
    //                         1020         Insert new action "ItemLabel"
    //                         1058         Insert new field "Bin"
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-08  stw     1594         Implemented ECM Back Again
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS107  2020-08-11  DAKO    100057069    New FactBox Part Item Image
    // 002 HIS151  2020-11-18  DAKO    KT425        New Field "Manufacturer Code"
    // 003 HIS170  2021-01-11  DAKO    200042051    ECM File Plan integrated
    // 004 HIS204  2021-02-09  DAKO    200043574    New Field "Qty. to Complete PSA Budget"
    // 006 HIS251  2021-05-04  DAKO    200049639    New Field "Sales Price Export"
    // 007 HIS255  2021-05-11  DAKO    200050007    New Field "Vendor Name"
    // 008 HIS276  2021-06-15  DAKO    HIS276       New Field "Disable Job Bud. Price Finding"
    // 009 HIS278  2021-06-15  DAKO    HIS278       New Field "No. of Attributes"
    // 010 HIS365  2021-12-06  DAKO    HIS365       New Fields "EPlan No.", "EPlan Manufacturer Item No."
    // 011 HIS     2023-01-31  DAKO    200089560    New Field "No. of Duplicates"
    // 012 HIS     2023-04-28  DAKO                 New Fields "Latest Direct Unit Cost", "Latest Unit Price"
    layout
    {
        addafter("No.")
        {
            field("HISNo. 2"; Rec."No. 2")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
            }
        }
        addafter("Common Item No.")
        {
            field("HISNo. of Attributes"; Rec."HISNo. of Attributes")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Shelf No.")
        {
            field(HISBin; Rec.HISBin)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
        addafter("Qty. on Asm. Component")
        {
#pragma warning disable AL0432
            field(HISCalcJobBudgetOutstQty; Rec.HISCalcJobBudgetOutstandingQuantity())
#pragma warning restore AL0432            
            {
                ApplicationArea = All;
                Caption = 'Qty. in Job Budget';
                DecimalPlaces = 0 : 5;
                Editable = false;

                trigger OnDrillDown()
                var
                    PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
                begin
                    //start psa08.ms
                    SetJobBudgetFilter(PSAJobBudgetLineLoc);
                    Page.RunModal(0, PSAJobBudgetLineLoc);
                    //stop psa08.ms
                end;
            }
            field("HISQty. to Complete PSA Budget"; Rec."HISQty. to Complete PSA Budget")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
            }
        }
        addafter("Unit Price")
        {
            field("HISSales Price Export"; Rec."HISSales Price Export")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Application Wksh. User ID")
        {
            field("HISInventory Value Zero"; Rec."Inventory Value Zero")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
        }
        addafter("Price/Profit Calculation")
        {
            field("HISDisable Job Bud. Price Finding"; Rec."HISDisableJobBudPrice Finding")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISLatest Direct Unit Cost"; Rec."HISLatest Direct Unit Cost")
            {
                ApplicationArea = All;
            }
            field("HISLatest Unit Price"; Rec."HISLatest Unit Price")
            {
                ApplicationArea = All;
            }
        }
        addafter("Vendor Item No.")
        {
            field("HISVendor Name"; Rec."HISVendor Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
        }
        addafter("Purchasing Blocked")
        {
            field("HISManufacturer Code"; Rec."Manufacturer Code")
            {
                ApplicationArea = All;
            }
        }
        addafter("Expiration Calculation")
        {
            field("HISEPlan No."; Rec."HISEPlan No.")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
            }
            field("HISEPlan Manufacturer Item No."; Rec."HISEPlan Manufacturer Item No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field(HISNoOfDuplicates; NoOfDuplicates)
            {
                ApplicationArea = All;
                Caption = 'No. of Duplicates';

                trigger OnLookup(var Text: Text): Boolean
                var
                    rItem: Record Item;
                    ItemList: Page "Item List";
                begin
                    rItem.SetFilter("No.", '<>%1', Rec."No.");
                    if Rec.Description <> '' then begin
                        rItem.SetRange(Description, Rec.Description);
                        if rItem.FindSet() then
                            repeat
                                rItem.Mark(true);
                            until rItem.Next() = 0;
                        rItem.SetRange(Description);
                    end;
                    if Rec."Vendor Item No." <> '' then begin
                        rItem.SetRange("Vendor Item No.", Rec."Vendor Item No.");
                        if rItem.FindSet() then
                            repeat
                                rItem.Mark(true);
                            until rItem.Next() = 0;
                        rItem.SetRange("Vendor Item No.");
                    end;
                    rItem.MarkedOnly(true);
                    if rItem.FindSet() then begin
                        ItemList.SetRecord(rItem);
                        ItemList.SetTableView(rItem);
                        ItemList.RunModal();
                    end;
                end;
            }
        }
        addafter(KVSPSAQtyJobBudget)
        {
            group("HISJob Reporting")
            {
                Caption = 'Job Reporting';
                field("HISEffort Type Code"; Rec."HISEffort Type Code")
                {
                    ApplicationArea = All;
                    Description = 'KVS NEw';
                }
            }
            // ToDo: ECM File Plan Integration
            // part(QueryPart; HISHitlistByPart)
            // {
            //     Caption = 'DMS-Documents';
            //     Description = 'ECM';
            //     Visible = false;
            // }
        }
        // addafter(Control1905767507)
        // {
        //     part(FilePlan; HISFilePlan)
        //     {
        //         Caption = 'File Plan';
        //         Description = 'ECM';
        //     }
        // }
    }
    actions
    {
        // modify(PricesandDiscounts)
        // {
        //     Visible = false;
        // }
        // modify("Set Special Prices")
        // {
        //     Enabled = false;
        // }
        // modify("Set Special Discounts")
        // {
        //     Visible = false;
        // }
        // modify(PricesDiscountsOverview)
        // {
        //     Visible = false;
        // }
        // modify(PurchPricesandDiscounts)
        // {
        //     Visible = false;
        // }
        // modify(Action86)
        // {
        //     Visible = false;
        // }
        // modify(Action85)
        // {
        //     Visible = false;
        // }
        // modify(PurchPricesDiscountsOverview)
        // {
        //     Visible = false;
        // }

        //Unsupported feature: Code Modification on ""&Finish Item Maintenance"(Action 5048766).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // start KFW026.dde
        MandFieldsLibLoc.FinishItem(Rec);
        CurrPage.Editable(false);
        // stop KFW026.dde
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        // HIS.DAKO++
        if Rec.CalcDuplicates <> 0 then
          if not Confirm(ConfirmDuplicate,false,Description,"Vendor Item No.") then
            exit;
        // HIS.DAKO--

        #1..4
        */
        //end;
        addafter(AdjustInventory)
        {
            action(HISItemLabel)
            {
                ApplicationArea = All;
                Caption = 'Item Label';
                Description = 'kvs004.nu';
                Image = PrintCheck;

                trigger OnAction()
                var
                    ItemLoc: Record Item;
                begin
                    // start kvs004.nu
                    ItemLoc := Rec;
                    ItemLoc.SetRecFilter();
                    Report.RunModal(Report::"HISItem Label", true, false, ItemLoc);
                    // stop kvs004.nu
                end;
            }
            group(HISUpdateNo2)
            {
                Caption = 'Update No. 2';
                action(HISCurrentItem)
                {
                    ApplicationArea = All;
                    Caption = 'Current Item';

                    trigger OnAction()
                    begin
                        // HIS.DAKO++
                        Rec.UpdateNo2(false);
                        // HIS.DAKO--
                    end;
                }
                action(HISAllItems)
                {
                    ApplicationArea = All;
                    Caption = 'All Items';

                    trigger OnAction()
                    begin
                        // HIS.DAKO++
                        Rec.UpdateNo2(true);
                        // HIS.DAKO--
                    end;
                }
            }
        }
        addafter("Ven&dors")
        {
            action(HISPrices)
            {
                ApplicationArea = Advanced;
                Caption = 'Prices';
                Image = Price;
#pragma warning disable AL0432
                RunObject = page "Purchase Prices"; // TODO New PRiceLogtc - vermutlich kann die Page ganze entfallen.
#pragma warning rRestore AL0432
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.");
                ToolTip = 'View or set up different prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
            }
            action("HISLine Discounts")
            {
                ApplicationArea = Advanced;
                Caption = 'Line Discounts';
                Image = LineDiscount;
                RunObject = page "Purchase Line Discounts";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.");
                ToolTip = 'View or set up different discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
            }
        }
        addfirst(Sales)
        {
            action(HISSales_Prices)
            {
                ApplicationArea = Suite;
                Caption = 'Prices';
                Image = Price;
                RunObject = page "Sales Prices";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.");
                ToolTip = 'View or set up different prices for the item. An item price is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
            }
            action(HISSales_LineDiscounts)
            {
                ApplicationArea = Suite;
                Caption = 'Line Discounts';
                Image = LineDiscount;
                RunObject = page "Sales Line Discounts";
                RunPageLink = Type = const(Item),
                              Code = field("No.");
                RunPageView = sorting(Type, Code);
                ToolTip = 'View or set up different discounts for the item. An item discount is automatically granted on invoice lines when the specified criteria are met, such as vendor, quantity, or ending date.';
            }
        }
    }
    procedure SetJobBudgetFilter(var PSAJobBudgetLine: Record "KVSPSA Job Budget Line")
    begin
        // Start psa11.ms
        // universal function to filter the active JobBudgetlines for the item
        PSAJobBudgetLine.Reset();
        PSAJobBudgetLine.SetCurrentKey(Type, "No.", Active, Requisition, "Starting Date");
        PSAJobBudgetLine.SetRange(Type, PSAJobBudgetLine.Type::Item);
        PSAJobBudgetLine.SetRange("No.", Rec."No.");
        PSAJobBudgetLine.SetRange(Active, true);
        PSAJobBudgetLine.SetRange(Requisition, true);
        Rec.CopyFilter("Date Filter", PSAJobBudgetLine."Starting Date");
        Rec.CopyFilter("Location Filter", PSAJobBudgetLine."Location Code");
        Rec.CopyFilter("Variant Filter", PSAJobBudgetLine."Variant Code");
        // Stop psa11.ms
    end;
    //ECMManagementLoc: Codeunit "ECM Management";

    var
        NoOfDuplicates: Integer;

    //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CreateItemFromTemplate;
    EnableControls;
    if CRMIntegrationEnabled then begin
    #4..16
    EnabledApprovalWorkflowsExist := WorkflowManagement.EnabledWorkflowExist(DATABASE::Item,EventFilter);

    CurrPage.ItemAttributesFactbox.PAGE.LoadItemAttributesData("No.");

    // START KFW027.stw
    SetRecordIDInFactBoxes;
    #23..26
      CurrPage.ComplianceStatus.PAGE.SetRecordVariant(Rec);
    end;
    // stop zpe-002.mkl
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..19
    NoOfDuplicates := CalcDuplicates;
    #20..29
    */
    //end;

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // start KFW026.dde
    ActivateFields;
    // stop KFW026.dde

    // start KFW026.dde + KFW025.wme
    if Maintenance = Maintenance::"Maintenance Completed" then begin
      CurrPage.Editable(false);
    end else begin
      CurrPage.Editable(true);
    end;
    // stop KFW026.dde + KFW025.wme
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5
    CurrPage.Editable := Maintenance <> Maintenance::"Maintenance Completed";
    // stop KFW026.dde + KFW025.wme

    // START ECM001.stw
    if FilePlanActive then
      CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
    if QueryActive then
      CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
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
    IsFoundationEnabled := ApplicationAreaMgmtFacade.IsFoundationEnabled;
    EnableControls;
    SetNoFieldVisible;
    #4..11
    // start zpe-002.mkl
    IsComplianceActive := ModuleMgtZPE.IsComplianceActive;
    // stop zpe-002.mkl
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..14

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::Item,2);
    QueryActive := ECMManagementLoc.ECMActive(DATABASE::Item,1);
    // STO PECM001.stw
    */
    //end;
}

#pragma implicitwith restore
