// HOER83-101: Copy of page 5026057 KVSPSAJobBudgetForPSPView (KUMAVISION project 25.6, branch Hoermann-25.5) including the HIS
// page extension 50224 HISKVSPSAJobBudgetForPSPView. Used by HISPSPWithBudgetNoFlowFields. All controls of FlowFields of the
// budget line are removed (incl. quantity, total price, profit and the HIS overheads), as BC 25 also calculates the FlowFields
// of hidden controls. The distribution of KUMAVISION project (resource planning) is not supported on this page.
page 50132 HISPSPBudgetLinesNoFlowFields
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Project Budget (without FlowFields)';
    DataCaptionFields = "Job No.";
    DelayedInsert = true;
    // New budget lines are created on the standard page: there is no quantity on this page, and OnValidateNoAfterInsert of
    // the budget line (extended texts, resource service packages) is internal
    InsertAllowed = false;
    PageType = ListPart;
    Permissions =
        tabledata "KVSPSA Job Budget Entry" = rimd;
    RefreshOnActivate = true;
    SaveValues = true;
    SourceTable = "KVSPSA Job Budget Line";

    layout
    {
        area(Content)
        {
            repeater(RepeaterControl)
            {
                FreezeColumn = Description;
                field(PrecursorsField; Rec.Precursors)
                {
                    Visible = false;
                }
                field(Successors; Rec.Successors)
                {
                    Visible = false;
                }
                field(Requisition; Rec.Requisition)
                {
                    Editable = GlobalIsWorkPackageLine;
                    Visible = false;
                }
                field(Type; Rec.Type)
                {
                    Caption = 'Budget Type';
                    Editable = GlobalIsWorkPackageLine;
                    StyleExpr = GlobalLineStyle;

                    trigger OnValidate()
                    begin
                        GetJobsSetup();
                        if GlobalJobsSetup."KVSPSA Distribution Active" then
                            CalcDistributionVisible();
                    end;
                }
                field(No; Rec."No.")
                {
                    Editable = GlobalIsWorkPackageLine;
                    ShowMandatory = true;
                    StyleExpr = GlobalLineStyle;

                    trigger OnValidate()
                    begin
                        if (Rec."Line No." <> 0) and (xRec."No." <> '') then
                            CurrPage.Update(false);

                        GetJobsSetup();
                        if GlobalJobsSetup."KVSPSA Distribution Active" then
                            CalcDistributionVisible();
                    end;
                }
                field("Item Reference No."; Rec."Item Reference No.")
                {
                    AccessByPermission = tabledata "Item Reference" = R;
                    // The lookup of the standard page (KVSPSABudgetLineItemRefMgt.JobBudgetReferenceNoLookup) is internal
                }
                field(VariantCode; Rec."Variant Code")
                {
                    Visible = false;
                }
                field(StartingDate; Rec."Starting Date")
                {
                    Editable = GlobalIsWorkPackageLine;
                    ShowMandatory = true;
                }
                field(FixedStartingDate; Rec."Fixed Starting Date")
                {
                    Editable = GlobalIsWorkPackageLine;
                    Visible = false;
                }
                field(EndingDate; Rec."Ending Date")
                {
                    Editable = GlobalIsWorkPackageLine;
                }
                field(FixedEndingDate; Rec."Fixed Ending Date")
                {
                    Editable = GlobalIsWorkPackageLine;
                    Visible = false;
                }
                field(DurationinDays; Rec."Duration in Days")
                {
                    BlankZero = true;
                    StyleExpr = GlobalLineStyle;
                    Visible = false;
                }
                field(ClosingDate; Rec."Closing Date")
                {
                    ApplicationArea = KVSPSAEVA;
                    Editable = false;
                    ObsoleteReason = 'Will be removed in further releases. (BC26)';
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.3';
                    Visible = false;
                }
                field(PlanningType; Rec."Planning Type")
                {
                    Visible = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = GlobalIsWorkPackageLine;
                    StyleExpr = GlobalLineStyle;
                }
                field(Description2; Rec."Description 2")
                {
                    Visible = false;
                }
                field("Alt. Sales Description"; Rec."Alt. Sales Description")
                {
                    Visible = false;
                }
                field("Alt. Sales Description 2"; Rec."Alt. Sales Description 2")
                {
                    Visible = false;
                }
                field("Alt. Purch. Description"; Rec."Alt. Purch. Description")
                {
                    Visible = false;
                }
                field("Alt. Purch. Description 2"; Rec."Alt. Purch. Description 2")
                {
                    Visible = false;
                }
                field(ToDoNo; Rec."To-Do No.")
                {
                    StyleExpr = GlobalLineStyle;
                    Visible = not GlobalOpenFromJobArchived;
                    trigger OnAssistEdit()
                    begin
                        if Rec."To-Do No." <> '' then
                            Page.Run(Page::"KVSPSABudget Line To-Do Card", Rec);
                    end;
                }
                field(NewAddition; Rec."Transfer Addition")
                {
                    ApplicationArea = KVSPSARPFC;
                    StyleExpr = GlobalLineStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = false;
                }
                field(AdditionAt; Rec."Addition at")
                {
                    ApplicationArea = KVSPSARPFC;
                    StyleExpr = GlobalLineStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = false;
                }
                field(AddFromPSPDescr; Rec."Add. from PSP Descr.")
                {
                    ApplicationArea = KVSPSARPFC;
                    StyleExpr = GlobalLineStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = false;
                }
                field(AddFromPSPJobBudget; Rec."Add. from PSP Job Budget")
                {
                    ApplicationArea = KVSPSARPFC;
                    StyleExpr = GlobalLineStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = false;
                }
                field(AdditionFromPSPVersion; Rec."Add. from PSP Version")
                {
                    ApplicationArea = KVSPSARPFC;
                    StyleExpr = GlobalLineStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = false;
                }
                field(ToDoNoJobArchived; Rec."To-Do No.")
                {
                    Visible = GlobalOpenFromJobArchived;
                }
                field(Priority; Rec.Priority)
                {
                    Visible = false;
                }
                field("HISSupplement Number"; Rec."HISSupplement Number") { }
                field(Status; Rec.Status)
                {
                }
                field(TransferBudgetTxtintoPurch; Rec."Transfer Budget Txt into Purch")
                {
                    Visible = false;
                }
                field(TransferBudgetTxtintoSales; Rec."Transfer Budget Txt into Sales")
                {
                    Visible = false;
                }
                field(NoICTransfer; Rec."No IC-Transfer")
                {
                    ApplicationArea = KVSPSAIC;
                    Visible = false;
                }
                field(CustomerPriceGroup; Rec."Customer Price Group")
                {
                    Visible = false;
                }
                field(CustomerDiscGroup; Rec."Customer Disc. Group")
                {
                    Visible = false;
                }
                field("HISCustomer Reference"; Rec."HISCustomer Reference") { }
                field("HISShip-to Job Address"; Rec."HISShip-to Job Address") { }
                field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.") { }
                field("HISShip-to Vendor Address"; Rec."HISShip-to Vendor Address") { }
                field("HISShip-to Customer No."; Rec."HISShip-to Customer No.") { }
                field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address") { }
                field(HISShipmentMethodcode; Rec.HISShipmentMethodCode) { }
                field(PurchaseByVendor; Rec."Purchase By Vendor")
                {
                }
                // The FlowField "HISPurchase By Vendor Name" of HISKVSPSAJobBudgetForPSPView is not shown
                field("HISVendor Item No."; Rec."HISVendor Item No.") { }
                field("HISExpected Rcpt. Date"; Rec."HISExpected Rcpt. Date") { }
                field("HISRequested Receipt Date"; Rec."HISRequested Receipt Date") { }
                field("Vendor Language Code"; Rec."Vendor Language Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field(WorkTypeCode; Rec."Work Type Code")
                {
                }
                field(UnitofMeasureCode; Rec."Unit of Measure Code")
                {
                }
                field(QuantityUnassigned; Rec."Quantity Unassigned")
                {
                    ApplicationArea = KVSPSARPDB;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalDistributionVisible;
                }
                field(DistributionCalcFormulaBudget; Rec."Distribution Calc. Formula")
                {
                    ApplicationArea = KVSPSARPDB;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalDistributionVisible;
                }
                field(PeriodUnitBudget; Rec."Period Unit Type")
                {
                    ApplicationArea = KVSPSARPDB;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalDistributionVisible;
                }
                field(DistributionBase; Rec."Distribution Base Type")
                {
                    ApplicationArea = KVSPSARPDB;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalDistributionVisible;
                }
                field(PeriodfilterCode; Rec."Period Filter Code")
                {
                    ApplicationArea = KVSPSARPDB;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalDistributionVisible;
                }
                field(KeepTotalQuantity; Rec."Keep Total Quantity")
                {
                    ApplicationArea = KVSPSARPDB;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalDistributionVisible;
                }
                field(UseResourceCapacity; Rec."Use Resource Capacity")
                {
                    ApplicationArea = KVSPSARPDB;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalDistributionVisible;
                }
                field(NoActivePlanning; Rec."No Active Planning")
                {
                    ApplicationArea = KVSPSARPDB;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalDistributionActive;
                }
                field(DistributeDifferences; Rec."Distribute Differences")
                {
                    ApplicationArea = KVSPSARPDB;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalDistributionActive;
                }
                field(QtyperUnitofMeasure; Rec."Qty. per Unit of Measure")
                {
                    Visible = false;
                }
                field(Reserve; Rec.Reserve)
                {
                    ShowCaption = false;
                    Visible = false;
                }
                field(Progress; Rec."Progress %")
                {
                    BlankZero = true;
                    Editable = GlobalEditableProgress;
                }
                field(KVSPSA25erProgress; Rec."KVSPSA25er Progress")
                {
                    ApplicationArea = KVSPSAEVA;
                    ObsoleteReason = 'Will be removed in further releases. (BC26)';
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.3';
                    Visible = GlobalShow25erProgress;
                }
                field(QtytoComplete; Rec."Qty. to Complete")
                {
                    BlankZero = true;
                }
                field(EstimatedQtytoComplete; Rec."Estimated Qty. to Complete")
                {
                }
                field(LocationCode; Rec."Location Code")
                {
                    Visible = false;
                }
                field(BinCode; Rec."Bin Code")
                {
                    Visible = false;
                }
                field(ShortcutDimension1Code; Rec."Shortcut Dimension 1 Code")
                {
                    Visible = false;
                }
                field(ShortcutDimension2Code; Rec."Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field(ManualDirectUnitCost; Rec."Manual Direct Unit Cost")
                {
                    Visible = false;
                }
                field(DirectUnitCostLCY; Rec."Direct Unit Cost (LCY)")
                {
                    BlankZero = true;
                }
                field(UnitCostLCY; Rec."Unit Cost (LCY)")
                {
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        CurrPage.Update(false);
                    end;
                }
                field("HISBudget Calculation"; Rec."HISBudget Calculation")
                {
                    Visible = false;
                }
                field(TotalCostActAndPl; Rec."Total Cost (Act. + Pl.)")
                {
                    ApplicationArea = KVSPSARPDB;
                    BlankZero = true;
                    Visible = GlobalDistributionVisible;
                }
                field(EstimatedAmttoComplLCY; Rec."Estimated Amt to Compl. (LCY)")
                {
                }
                field("HISCalc. Unit Cost"; Rec."HISCalc. Unit Cost") { }
                field("HISCalc. Quantity"; Rec."HISCalc. Quantity") { }
                field("HISCalc. Cost Amount"; Rec."HISCalc. Cost Amount") { }
                field(Factor1; Rec."Factor 1")
                {
                    Visible = false;
                }
                field(Calc1; Rec."Calc. 1 %")
                {
                    Visible = false;
                }
                field(Factorresult1; Rec."Factorresult 1")
                {
                    Visible = false;
                }
                field(BaseAmountforCalc2; Rec."Base Amount for Calc. 2")
                {
                    Visible = false;
                }
                field(Factor2; Rec."Factor 2")
                {
                    Visible = false;
                }
                field(Calc2; Rec."Calc. 2 %")
                {
                    Visible = false;
                }
                field(Factorresult2; Rec."Factorresult 2")
                {
                    Visible = false;
                }
                field(BaseAmountforCalc3; Rec."Base Amount for Calc. 3")
                {
                    Visible = false;
                }
                field(Factor3; Rec."Factor 3")
                {
                    Visible = false;
                }
                field(Calc3; Rec."Calc. 3 %")
                {
                    Visible = false;
                }
                field(Factorresult3; Rec."Factorresult 3")
                {
                    Visible = false;
                }
                field(InvoicingQty; Rec."Invoicing Qty. %")
                {
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(InvoicingUnitofMeasureCode; Rec.KVSPSAInvoicUnitOfMeasureCode)
                {
                }
                field(InvoiceCurrencyDate; Rec."Invoice Currency Date")
                {
                    Visible = false;
                }
                field(InvoiceCurrencyFactor; Rec."Invoice Currency Factor")
                {
                    Visible = false;
                }
                field(SalesPriceinFCY; Rec."Sales Price in FCY")
                {
                }
                field(ManualSalesPrice; Rec."Manual Sales Price")
                {
                }
                field(UnitPriceICY; Rec."Unit Price (ICY)")
                {
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                        CurrPage.Update(false);
                    end;
                }
                field(LineDiscount; Rec."Line Discount %")
                {
                    BlankZero = true;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(UnitPriceLCY; Rec."Unit Price (LCY)")
                {
                    BlankZero = true;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Actual Profit"; Rec."Actual Profit")
                {
                }
                field("Actual Profit %"; Rec."Actual Profit Percent")
                {
                }
                field(FixedJobPrice; Rec."Fixed Job Price")
                {
                }
                field("Calc. Defaults Applied"; Rec."Calc. Defaults Applied")
                {
                }
                field(HISEffortTypeCode; Rec.HISEffortTypeCode)
                {
                    Visible = false;
                }
                // The FlowFields of HISKVSPSAJobBudgetForPSPView (job shipment quantities, transfer orders, causer of demand name) are not shown
                field(HISCreatedByName; GetNameOfCreatedBy())
                {
                    Caption = 'Created by Username';
                }
                field(HISModifiedByName; GetNameOfModifiedBy())
                {
                    Caption = 'Modified by Username';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Sliding Average Unit Cost"; Rec."Sliding Average Unit Cost")
                {
                    Visible = false;
                }
                field("Last Unit Cost Update"; Rec."Last Unit Cost Update")
                {
                    Visible = false;
                }
                field("Last Unit Cost Update User"; Rec."Last Unit Cost Update User")
                {
                    Visible = false;
                }
                field("Last Unit Cost"; Rec."Last Unit Cost")
                {
                    Visible = false;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group(Functions)
            {
                Caption = 'Functions';
                Image = "Action";
                action(TransferDistributionValues)
                {
                    ApplicationArea = KVSPSARPDB;
                    Caption = 'Transfer Values from Distribution Entries';
                    Image = TransferToLines;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        DistributionEntryMgt: Codeunit KVSPSADistributionEntryMgt;
                    begin
                        DistributionEntryMgt.UpdateJobBudgetEntries(Rec);
                    end;
                }
                action(SetDefaultKey)
                {
                    Caption = 'Default Sorting';
                    Image = Worksheet;
                    ShortcutKey = 'Ctrl+S';
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.SetCurrentKey("Job No.", "Job Budget Name", "Version No.", "PSP Line No.", "Line No.");
                        CurrPage.Update();
                    end;
                }
                action(SearchByAttributes)
                {
                    Caption = 'Search for Attributes';
                    Enabled = GlobalSearchByAttrEnabled and (not GlobalOpenFromJobArchived);
                    Image = Find;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    begin
                        Rec.SearchItemByAttributes();
                        CurrPage.Update();
                    end;
                }
                action(UpdateJobBudgetEntriesTotalCost)
                {
                    Caption = 'Update Total Cost';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = Calculate;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    var
                        JobBudgetLine: Record "KVSPSA Job Budget Line";
                        UpdateJobBudgetEntries: Report KVSPSAUpdateJobBudgetEntries;
                    begin
                        JobBudgetLine := Rec;
                        JobBudgetLine.SetRecFilter();

                        UpdateJobBudgetEntries.SetTableView(JobBudgetLine);
                        UpdateJobBudgetEntries.RunModal();
                    end;
                }
                action(ExplodeAssemblyBOM)
                {
                    Caption = 'Explode Assembly BOM';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = ExplodeBOM;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    begin
                        Codeunit.Run(Codeunit::"KVSPSAJobBudget-Expl. BOM", Rec);
                        CurrPage.Update();
                    end;
                }
                action(SplitLine)
                {
                    AccessByPermission = tabledata "KVSPSA Job Budget Line" = I;
                    Caption = 'Split Line';
                    Ellipsis = true;
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = Splitlines;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    begin
                        Rec.StartSplitBudgetLineReport();
                        CurrPage.Update();
                    end;
                }
                action(HISKVSSplitLines)
                {
                    Caption = 'Split Line by Direct Unit Cost';
                    Image = Splitlines;

                    trigger OnAction()
                    var
                        ExtPSAJobBudgetLine: Codeunit "HISExt. PSA Job Budget Line";
                    begin
                        ExtPSAJobBudgetLine.SplitLineByAmount(Rec);
                        CurrPage.Update(false);
                    end;
                }
                action(ChangeTypeNo)
                {
                    AccessByPermission = tabledata "KVSPSA Job Budget Line" = M;
                    Caption = 'Change Type & No.';
                    Ellipsis = true;
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = Change;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    begin
                        Rec.StartChangeTypeNoReport();
                        CurrPage.Update();
                    end;
                }
                action(ChangeWorkPackage)
                {
                    Caption = 'Change Work Package';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = ReverseLines;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    begin
                        Rec.ChangeWP();
                    end;
                }
                action(ChangeWorkPackageMulti)
                {
                    Caption = 'Change Work Package Multiple';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = ReverseLines;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    var
                        JobBudgetLine: Record "KVSPSA Job Budget Line";
                    begin
                        CurrPage.SetSelectionFilter(JobBudgetLine);
                        JobBudgetLine.ChangeWP(JobBudgetLine);
                    end;
                }
            }
            group(Line)
            {
                Caption = 'Related';
                Image = Line;
                action(Card)
                {
                    Caption = 'Card';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = Card;
                    ShortcutKey = 'Shift+Ctrl+E';
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    var
                        BudgetLineToDoCard: Page "KVSPSABudget Line To-Do Card";
                    begin
                        BudgetLineToDoCard.SetRecord(Rec);
                        BudgetLineToDoCard.SetTableView(Rec);
                        BudgetLineToDoCard.SetIsDeleteable();
                        BudgetLineToDoCard.Run();
                    end;
                }
                group("Item Availability by")
                {
                    Caption = 'Item Availability By';
                    Enabled = (Rec.Type = Rec.Type::Item) and (not GlobalOpenFromJobArchived);
                    Image = ItemAvailability;
                    Visible = not GlobalOpenFromJobArchived;
                    action(ItemAvailabilityByEvent)
                    {
                        Caption = 'Event';
                        Image = "Event";
                        ToolTip = ' ', Locked = true;

                        trigger OnAction()
                        begin
                            Rec.ShowItemAvailability(Rec, "Item Availability Type"::"Event".AsInteger());
                        end;
                    }
                    action(ItemAvailabilityByPeriod)
                    {
                        Caption = 'Period';
                        Image = Period;
                        ToolTip = ' ', Locked = true;

                        trigger OnAction()
                        begin
                            Rec.ShowItemAvailability(Rec, "Item Availability Type"::Period.AsInteger());
                        end;
                    }
                    action(ItemAvailabilityByVariant)
                    {
                        Caption = 'Variant';
                        Image = ItemVariant;
                        ToolTip = ' ', Locked = true;

                        trigger OnAction()
                        begin
                            Rec.ShowItemAvailability(Rec, "Item Availability Type"::"Variant".AsInteger());
                        end;
                    }
                    action(ItemAvailabilityByLocation)
                    {
                        AccessByPermission = tabledata Location = R;
                        Caption = 'Location';
                        Image = Warehouse;
                        ToolTip = ' ', Locked = true;

                        trigger OnAction()
                        begin
                            Rec.ShowItemAvailability(Rec, "Item Availability Type"::Location.AsInteger());
                        end;
                    }
                    action(Lot)
                    {
                        Caption = 'Lot';
                        Image = LotInfo;
                        RunObject = page "Item Availability by Lot No.";
                        RunPageLink =
                            "No." = field("No."),
                            "Location Filter" = field("Location Code"),
                            "Variant Filter" = field("Variant Code");
                        ToolTip = ' ', Locked = true;
                    }
                    action("BOM Level")
                    {
                        AccessByPermission = tabledata "BOM Buffer" = R;
                        Caption = 'Low-Level Code';
                        Image = BOMLevel;
                        ToolTip = ' ', Locked = true;

                        trigger OnAction()
                        begin
                            Rec.ShowItemAvailability(Rec, "Item Availability Type"::BOM.AsInteger());
                        end;
                    }
                    action(ItemAvailabilityByUnitOfMeasure)
                    {
                        Caption = 'Unit of Measure';
                        Image = UnitOfMeasure;
                        ToolTip = ' ', Locked = true;

                        trigger OnAction()
                        begin
                            Rec.ShowItemAvailability(Rec, "Item Availability Type"::UOM.AsInteger());
                        end;
                    }
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    ShortcutKey = 'Alt+D';
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.ShowDimensions();
                    end;
                }
                action(TodoNavigate)
                {
                    Caption = 'Find entries in Line Activity...';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = Navigate;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    begin
                        Rec.StartToDoNoSearch();
                    end;
                }
                group(History)
                {
                    Caption = 'History';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = History;
                    Visible = not GlobalOpenFromJobArchived;
                    action(EarnedValueAnalysis)
                    {
                        ApplicationArea = KVSPSAEVA;
                        Caption = 'Earned Value Analysis';
                        Image = AnalysisView;
                        ObsoleteReason = 'Will be removed in further releases. (BC26)';
                        ObsoleteState = Pending;
                        ObsoleteTag = '24.3';
                        ToolTip = ' ', Locked = true;

                        trigger OnAction()
                        begin
                            Page.RunModal(Page::"KVSPSAEVA Budget Line", Rec);
                        end;
                    }
                    action(EarnedValueHistory)
                    {
                        ApplicationArea = KVSPSAEVA;
                        Caption = 'Earned Value History';
                        Image = History;
                        ObsoleteReason = 'Will be removed in further releases. (BC26)';
                        ObsoleteState = Pending;
                        ObsoleteTag = '24.3';
                        ToolTip = ' ', Locked = true;

                        trigger OnAction()
                        var
                            EVABudgetLine: Record "KVSPSAEVA Budget Line";
                            EVABudgetLineList: Page "KVSPSAEVA Budget Line List";
                        begin
                            EVABudgetLine.SetRange("Job No.", Rec."Job No.");
                            EVABudgetLine.SetRange("PSP-Line No", Rec."PSP Line No.");
                            EVABudgetLine.SetRange("Budget Line No.", Rec."Line No.");
                            EVABudgetLine.SetRange("Version No.", Rec."Version No.");
                            EVABudgetLine.SetRange("Task Code", Rec."Task Code");
                            EVABudgetLine.SetRange("Step Code", Rec."Step Code");
                            EVABudgetLine.SetRange("Phase Code", Rec."Phase Code");
                            EVABudgetLineList.SetTableView(EVABudgetLine);
                            EVABudgetLineList.RunModal();
                        end;
                    }
                }
                action(DistributionEntries)
                {
                    ApplicationArea = KVSPSARPDB;
                    Caption = 'Distribution Entries';
                    Image = Entries;
                    RunObject = page KVSPSADistributionEntries;
                    RunPageLink =
                        "Budget Line No." = field("Line No."),
                        "Job Budget Name" = field("Job Budget Name"),
                        "Version No." = field("Version No."),
                        "Job No." = field("Job No."),
                        "Task Code" = field("Task Code"),
                        "Step Code" = field("Step Code"),
                        "Phase Code" = field("Phase Code"),
                        "Work Package Code" = field("Work Package Code");
                    RunPageView = sorting("Job No.", "Job Budget Name", "Version No.", "Work Package Code", "Task Code", "Step Code",
                        "Phase Code", "Budget Line No.", "Starting Date");
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalDistributionVisible;
                }
                action(JobBankAccounts)
                {
                    AccessByPermission = tabledata KVSPSAJobBankAccount = R;
                    ApplicationArea = KVSPSABasic;
                    Caption = 'Project Bank Accounts';
                    Image = BankAccount;
                    RunObject = page KVSPSAJobBankAccounts;
                    RunPageLink =
                    "Job No." = field("Job No."),
                    "Work Package Code" = field("Work Package Code"),
                    "Phase Code" = field("Phase Code"),
                    "Task Code" = field("Task Code"),
                    "Step Code" = field("Step Code"),
                    "Budget Line No." = field("Line No.");
                    ToolTip = 'Opens the list of Bank Accounts which will be used for business transactions related to this line.';
                }
            }
            group(Resources)
            {
                Caption = 'Resources';
                Enabled = not GlobalOpenFromJobArchived;
                Image = Resource;
                Visible = not GlobalOpenFromJobArchived;
                action(Skills)
                {
                    Caption = 'Skills';
                    Image = Skills;
                    RunObject = page "KVSPSAPSP Line Skills";
                    RunPageLink =
                        "Job No." = field("Job No."),
                        "Job Budget Name" = field("Job Budget Name"),
                        "Version No." = field("Version No."),
                        "PSP Line No." = field("PSP Line No."),
                        "Budget Line No." = field("Line No.");
                    ToolTip = ' ', Locked = true;
                    Visible = false;
                }
                action(ResourcePlanner)
                {
                    Caption = 'Resource Planner';
                    Image = PlanningWorksheet;
                    RunObject = page KVSPSAResourcePlanner;
                    ToolTip = ' ', Locked = true;
                }
                action(ResourceQtyValidation)
                {
                    Caption = 'Service Package Qty';
                    Image = Edit;
                    ToolTip = ' ', Locked = true;
                    Enabled = Rec."SP-Service-Package";

                    trigger OnAction()
                    begin
                        Rec.ServicePackageQtyValidation();
                    end;
                }
            }
        }
    }

    trigger OnInit()
    begin
        GlobalIsWorkPackageLine := true;

        GlobalCanSendToCalendar := Rec.IsCalendarEnabled();
    end;

    trigger OnOpenPage()
    var
#pragma warning disable AL0432
        EVASetup: Record "KVSPSAEVA Setup";
#pragma warning restore AL0432
    begin
        if EVASetup.Get() then
            case EVASetup."Progress Method" of
                EVASetup."Progress Method"::"0/100":
                    begin
                        GlobalEditableProgress := false;
                        GlobalShow25erProgress := false;
                    end;
                EVASetup."Progress Method"::"20/80":
                    begin
                        GlobalEditableProgress := false;
                        GlobalShow25erProgress := false;
                    end;
                EVASetup."Progress Method"::"50/50":
                    begin
                        GlobalEditableProgress := false;
                        GlobalShow25erProgress := false;
                    end;
                EVASetup."Progress Method"::"25er":
                    begin
                        GlobalEditableProgress := false;
                        GlobalShow25erProgress := true;
                    end;
                EVASetup."Progress Method"::manual:
                    begin
                        GlobalEditableProgress := true;
                        GlobalShow25erProgress := false;
                    end;
            end
        else begin
            GlobalEditableProgress := false;
            GlobalShow25erProgress := false;
        end;

        // The distribution of KUMAVISION project is not supported, its handling in OnOpenPage and OnAfterGetRecord of the standard
        // page reads the FlowFields of the assigned quantities and amounts
    end;

    trigger OnAfterGetRecord()
    begin
        // GetProfitPercent of the standard page is omitted, it uses the FlowFields "Total Price (LCY)" and Profit
        GlobalSearchByAttrEnabled := Rec.Type = Rec.Type::Item;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        SetEditable();
        Rec.InitNewRecord(GlobalActJobPSPLine);
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        NoBudgetLinesForMileStoneWorkPackagesErr: Label 'Budget lines should only be created for work packages that are not milestones.';
    begin
        if (GlobalActJobPSPLine.Type <> GlobalActJobPSPLine.Type::"Work Package") or GlobalActJobPSPLine.Milestone then
            Error(NoBudgetLinesForMileStoneWorkPackagesErr);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetEditable();
        GlobalSearchByAttrEnabled := Rec.Type = Rec.Type::Item;
    end;

    protected var
        GlobalDistributionVisible: Boolean;

    var
        GlobalJobsSetup: Record "Jobs Setup";
        GlobalActJobPSPLine: Record KVSPSAJobPSPLine;
        GlobalCalledByDistribution: Boolean;
        GlobalCanSendToCalendar: Boolean;
        GlobalDistributionActive: Boolean;
        GlobalEditableProgress: Boolean;
        GlobalGetDistributionVisible: Boolean;
        GlobalIsWorkPackageLine: Boolean;
        GlobalJobsSetupRead: Boolean;
        GlobalOpenFromJobArchived: Boolean;
        GlobalPSPWorkStatusOpen: Boolean;
        GlobalSearchByAttrEnabled: Boolean;
        GlobalShow25erProgress: Boolean;
        GlobalLineStyle: Text[30];

    procedure SetOpenFromJobArchived(OpenFromJobArchived: Boolean)
    begin
        GlobalOpenFromJobArchived := OpenFromJobArchived;
    end;

    local procedure GetNameOfCreatedBy(): Text
    var
        User: Record User;
    begin
        // Same as HISKVSPSAJobBudgetForPSPView
        if User.Get(Rec.SystemCreatedBy) then
            exit(User."Full Name")
        else
            exit('n/a');
    end;

    local procedure GetNameOfModifiedBy(): Text
    var
        User: Record User;
    begin
        // Same as HISKVSPSAJobBudgetForPSPView
        if User.Get(Rec.SystemModifiedBy) then
            exit(User."Full Name")
        else
            exit('n/a');
    end;

    local procedure CalcDistributionVisible()
    var
        JobPSPHeader: Record KVSPSAJobPSPHeader;
    begin
        if GlobalGetDistributionVisible then begin
            if GlobalCalledByDistribution then begin
                JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                GlobalDistributionActive := JobPSPHeader."Distribution Active";
            end;

            if GlobalDistributionVisible <> GlobalDistributionActive and GlobalCalledByDistribution then begin
                GlobalDistributionVisible := GlobalDistributionActive and GlobalCalledByDistribution;
                CurrPage.Update(false);
            end;

            GlobalGetDistributionVisible := false;
        end;
    end;

    local procedure CalcPSPWorkStatusOpen()
    begin
        GlobalPSPWorkStatusOpen := GlobalActJobPSPLine."Work Status" in [GlobalActJobPSPLine."Work Status"::open, GlobalActJobPSPLine."Work Status"::"in progress"];
    end;

    local procedure GetJobsSetup()
    begin
        if not GlobalJobsSetupRead then begin
            GlobalJobsSetup.Get();
            GlobalJobsSetupRead := true;
        end;
    end;

    local procedure SetEditable()
    begin
        GlobalActJobPSPLine.Reset();
        if not GlobalActJobPSPLine.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.", Rec."PSP Line No.") then
            GlobalActJobPSPLine.Init();

        GlobalIsWorkPackageLine := (GlobalActJobPSPLine.Type = GlobalActJobPSPLine.Type::"Work Package") and not GlobalActJobPSPLine.Milestone;
        if not GlobalIsWorkPackageLine then begin
            Rec."Starting Date" := 0D;
            Rec."Ending Date" := 0D;
        end;

        CalcPSPWorkStatusOpen();
    end;
}
