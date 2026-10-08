// HOER83-101: Copy of page 5025874 KVSPSAJobPSPLineListPart (KUMAVISION project 25.6, branch Hoermann-25.5) including the
// HIS page extension 50187 HISKVSPSAJobPSPLineListPart. The FlowFields of the WBS line are not shown directly, their values come
// from HISReducedPSPMgt, see HISReducedPSPWithBudget. Used by HISReducedPSPHeader.
page 50381 HISReducedPSPLineListPart
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'WBS Lines';
    DelayedInsert = true;
    DeleteAllowed = false;
    PageType = ListPart;
    SaveValues = true;
    SourceTable = KVSPSAJobPSPLine;

    layout
    {
        area(Content)
        {
            repeater(RepeaterControl)
            {
                FreezeColumn = Description;
                IndentationColumn = GlobalDescriptionIndent;
                IndentationControls = Description;
                ShowAsTree = true;
                field(PositionNo; Rec."Position No.")
                {
                    StyleExpr = MyLineStyle;
                }
                field(Milestone; Rec.Milestone)
                {
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        MyLineStyle := Rec.GetLineTypeStyle(false);
                    end;
                }
                field(AssignedAsMilestoneBase; Rec."Assigned as Milestone Base")
                {
                    Visible = false;
                }
                field(NoOfPrecursors; Rec."No. of Precursors")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.ShowTaskLinksToLine();
                        CurrPage.Update(false);
                    end;
                }
                field(NoOfSuccessors; Rec."No. of Successors")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.ShowTaskLinksFromLine();
                        CurrPage.Update(false);
                    end;
                }
                field(Precursors; Rec.Precursors)
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(Successors; Rec.Successors)
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(Type; Rec.Type)
                {
                    StyleExpr = MyLineStyle;

                    trigger OnValidate()
                    begin
                        GlobalTypeChosen := Rec.Type = Rec.Type::"Work Package";
                        MyLineStyle := Rec.GetLineTypeStyle(false);
                        SetControls();
                    end;
                }
                field(No; Rec."No.")
                {
                    ShowMandatory = GlobalTypeChosen;
                    StyleExpr = MyLineStyle;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(HISOutlineAgreementPerform; Rec.HISOutlineAgreementPerformance)
                {
                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field("HISOutline Agreement No."; Rec."HISOutline Agreement No.") { }
                field(Description; Rec.Description)
                {
                    StyleExpr = MyLineStyle;
                }
                field(Description2; Rec."Description 2")
                {
                    StyleExpr = MyLineStyle;
                    Visible = false;
                }
                field(DifferingSalesDescription; Rec."Differing Sales Description")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(DifferingSalesDescription2; Rec."Differing Sales Description 2")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(PhaseCode; Rec."Phase Code")
                {
                    Editable = GlobalPhaseEditable;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        if Rec.Type = Rec.Type::"Begin-Total" then begin
                            Rec.ModifyWorkPackageLinesFromBeginTotal(5);
                            CurrPage.Update();
                        end;
                    end;
                }
                field(TaskCode; Rec."Task Code")
                {
                    Editable = GlobalTaskEditable;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        if Rec.Type = Rec.Type::"Begin-Total" then begin
                            Rec.ModifyWorkPackageLinesFromBeginTotal(6);
                            CurrPage.Update();
                        end;
                    end;
                }
                field(StepCode; Rec."Step Code")
                {
                    Editable = GlobalStepEditable;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        if Rec.Type = Rec.Type::"Begin-Total" then begin
                            Rec.ModifyWorkPackageLinesFromBeginTotal(7);
                            CurrPage.Update();
                        end;
                    end;
                }
                field(StartingDate; Rec."Starting Date")
                {
                    StyleExpr = MyLineStyle;
                }
                field(EndingDate; Rec."Ending Date")
                {
                    StyleExpr = MyLineStyle;
                }
                field(NewAddition; Rec."Transfer Addition")
                {
                    ApplicationArea = KVSPSARPFC;
                    StyleExpr = MyLineStyle;
                }
                field(TransferredToOrigin; Rec."Transferred to Origin")
                {
                    ApplicationArea = KVSPSARPFC;
                    StyleExpr = MyLineStyle;
                }
                field(AdditionAt; Rec."Addition at")
                {
                    ApplicationArea = KVSPSARPFC;
                    StyleExpr = MyLineStyle;
                }
                field(AddfromPSPDescription; Rec."Add. from PSP Descr.")
                {
                    ApplicationArea = KVSPSARPFC;
                    StyleExpr = MyLineStyle;
                }
                field(AddFromPSPJobBudget; Rec."Add. from PSP Job Bud")
                {
                    ApplicationArea = KVSPSARPFC;
                    StyleExpr = MyLineStyle;
                }
                field(AdditionFromPSPVersion; Rec."Add. from PSP Version")
                {
                    ApplicationArea = KVSPSARPFC;
                    StyleExpr = MyLineStyle;
                }
                field(DurationInDays; Rec."Duration in Days")
                {
                    Visible = false;
                }
                field(ClosingDate; Rec."Closing Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field(PlanningType; Rec."Planning Type")
                {
                    Visible = false;
                }
                field(NoConsiderationinPlanning; Rec."No Consideration in Planning")
                {
                    Visible = false;
                }
                field(FixedStartingDate; Rec."Fixed Starting Date")
                {
                    Visible = false;
                }
                field(FixedEndingDate; Rec."Fixed Ending Date")
                {
                    Visible = false;
                }
                field(TransferInSalesDoc; Rec."Transfer in Sales Doc")
                {
                    StyleExpr = MySumStyle;

                    trigger OnValidate()
                    begin
                        if Rec.Type = Rec.Type::"Begin-Total" then begin
                            Rec.ModifyWorkPackageLinesFromBeginTotal(0);
                            CurrPage.Update();
                        end;
                    end;
                }
                field("Use in Resource Planning"; Rec."Use in Resource Planning")
                {
                    Visible = false;
                    Editable = Rec.Type = Rec.Type::"Work Package";
                }
                field(UseAsBundle; Rec."Use as bundle")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(InvoicingIntegration; Rec."Invoicing Integration")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(InvoicingType; Rec."KVSPSAInvoicing Type")
                {
                    StyleExpr = MySumStyle;

                    trigger OnValidate()
                    var
                        GeneralFunctionsPSA: Codeunit "KVSPSAGeneral Functions PSA";
                    begin
                        GeneralFunctionsPSA.CalcOutStandingPrice(Rec);
                        if Rec.Type = Rec.Type::"Begin-Total" then begin
                            Rec.ModifyWorkPackageLinesFromBeginTotal(1);
                            CurrPage.Update();
                        end;
                    end;
                }
                field(InvoicingDelimination; Rec."Invoicing Delimination")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(Control5025957; Rec."Invoicing Delimination %")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(IgnorePaymPlaninInvSugg; Rec."Ignore Paym.-Plan in Inv-Sugg.")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(Status; Rec.PSPStatus)
                {
                    HideValue = GlobalIsEmptyTypeLine;
                    StyleExpr = MySumStyle;

                    trigger OnValidate()
                    begin
                        if Rec.Type = Rec.Type::"Begin-Total" then begin
                            Rec.ModifyWorkPackageLinesFromBeginTotal(2);
                            CurrPage.Update();
                        end;
                    end;
                }
                field(WorkStatus; Rec."Work Status")
                {
                    StyleExpr = MySumStyle;

                    trigger OnValidate()
                    begin
                        if Rec.Type = Rec.Type::"Begin-Total" then
                            Rec.ModifyWorkPackageLinesFromBeginTotal(3);

                        CurrPage.Update();
                    end;
                }
                field("HISApproved on"; Rec."HISApproved on")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update(false);
                    end;
                }
                field(HISHandymanOrderNo; Rec.HISHandymanOrderNo) { }
                field(HISOrderCategoryCode; Rec.HISOrderCategoryCode) { }
                field(DistributionLevel; Rec."Distribution Level Type")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(DistributionBase; Rec."Distribution Base Type")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(Blocked; Rec.Blocked)
                {
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field(Requisition; Rec.Requisition)
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(Budgetcalculation; Rec."Budget calculation")
                {
                    Editable = GlobalBudgetCalcEditable;
                    StyleExpr = MySumStyle;
                    Visible = not GlobalUseRPDistributionView;

                    trigger OnValidate()
                    begin
                        if Rec.Type = Rec.Type::"Begin-Total" then begin
                            Rec.ModifyWorkPackageLinesFromBeginTotal(4);
                            CurrPage.Update();
                        end;
                    end;
                }
                field(SalesBudgetBlocked; Rec."Sales Budget Blocked")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(TimePostingwProgress; Rec."Time Posting w. Progress")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(JobProgress; Rec."Job Progress %")
                {
                    DecimalPlaces = 0 : 2;
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(PostingProgress; Rec."Posting Progress %")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(ToDoProgress; Rec."KVSPSATo-Do Progress")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(Comment; Rec.Comment)
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field("Previous Text"; Rec."Previous Text")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Rec.ShowTextLines(Enum::KVSKBATextPosition::"Previous Text");
                    end;
                }
                field("After Text"; Rec."After Text")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Rec.ShowTextLines(Enum::KVSKBATextPosition::"After Text");
                    end;
                }
                field(WorkTypeCode; Rec."Work Type Code")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(ICPartnerCode; Rec."IC Partner Code")
                {
                    ApplicationArea = KVSPSAIC;
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(QtyICObligoBase; TempValues."Qty. IC Obligo (Base)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Qty. IC Obligo (Base)");
                    Editable = false;
                    ApplicationArea = KVSPSAIC;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownICObligo(Rec);
                    end;
                }
                field(TotalPriceICObligoLCY; TempValues."Total Price IC Obligo (LCY)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Total Price IC Obligo (LCY)");
                    Editable = false;
                    ApplicationArea = KVSPSAIC;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownICObligo(Rec);
                    end;
                }
                field(ShortcutDimension1Code; Rec."Shortcut Dimension 1 Code")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(ShortcutDimension2Code; Rec."Shortcut Dimension 2 Code")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(ShortcutDimCode3; GlobalShortcutDimCode[3])
                {
                    CaptionClass = '1,2,3';
                    StyleExpr = MySumStyle;
                    TableRelation = "Dimension Value".Code where(
                        "Global Dimension No." = const(3),
                        "Dimension Value Type" = const(Standard),
                        Blocked = const(false));
                    ToolTip = ' ', Locked = true;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(3, GlobalShortcutDimCode[3]);
                    end;
                }
                field(ShortcutDimCode4; GlobalShortcutDimCode[4])
                {
                    CaptionClass = '1,2,4';
                    StyleExpr = MySumStyle;
                    TableRelation = "Dimension Value".Code where(
                        "Global Dimension No." = const(4),
                        "Dimension Value Type" = const(Standard),
                        Blocked = const(false));
                    ToolTip = ' ', Locked = true;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(4, GlobalShortcutDimCode[4]);
                    end;
                }
                field(ShortcutDimCode5; GlobalShortcutDimCode[5])
                {
                    CaptionClass = '1,2,5';
                    StyleExpr = MySumStyle;
                    TableRelation = "Dimension Value".Code where(
                        "Global Dimension No." = const(5),
                        "Dimension Value Type" = const(Standard),
                        Blocked = const(false));
                    ToolTip = ' ', Locked = true;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(5, GlobalShortcutDimCode[5]);
                    end;
                }
                field(ShortcutDimCode6; GlobalShortcutDimCode[6])
                {
                    CaptionClass = '1,2,6';
                    StyleExpr = MySumStyle;
                    TableRelation = "Dimension Value".Code where(
                        "Global Dimension No." = const(6),
                        "Dimension Value Type" = const(Standard),
                        Blocked = const(false));
                    ToolTip = ' ', Locked = true;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(6, GlobalShortcutDimCode[6]);
                    end;
                }
                field(ShortcutDimCode7; GlobalShortcutDimCode[7])
                {
                    CaptionClass = '1,2,7';
                    StyleExpr = MySumStyle;
                    TableRelation = "Dimension Value".Code where(
                        "Global Dimension No." = const(7),
                        "Dimension Value Type" = const(Standard),
                        Blocked = const(false));
                    ToolTip = ' ', Locked = true;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(7, GlobalShortcutDimCode[7]);
                    end;
                }
                field(ShortcutDimCode8; GlobalShortcutDimCode[8])
                {
                    CaptionClass = '1,2,8';
                    StyleExpr = MySumStyle;
                    TableRelation = "Dimension Value".Code where(
                        "Global Dimension No." = const(8),
                        "Dimension Value Type" = const(Standard),
                        Blocked = const(false));
                    ToolTip = ' ', Locked = true;
                    Visible = false;

                    trigger OnValidate()
                    begin
                        Rec.ValidateShortcutDimCode(8, GlobalShortcutDimCode[8]);
                    end;
                }
                field(LocationCode; Rec."Location Code")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(ReasMissingDistribution; Rec."Missing Distr. Reason Type")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(DistributionCalcFormula; Rec."Distr. Calc. Formula Code")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(PeriodUnit; Rec."Period Unit Type")
                {
                    ApplicationArea = KVSPSARPDB;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(PeriodfilterCode; Rec."Period Filter Code")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(KeepTotalQuantity; Rec."Keep Total Quantity")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(UseResourceCapacity; Rec."Use Resource Capacity")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(NoActivePlanning; Rec."No Active Planning")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(DistribDifferencesDefault; Rec."Distribute Differences")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(BinCode; Rec."Bin Code")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    StyleExpr = MySumStyle;

                    trigger OnValidate()
                    var
                        GeneralFunctionsPSA: Codeunit "KVSPSAGeneral Functions PSA";
                    begin
                        GeneralFunctionsPSA.CalcOutStandingPrice(Rec);
                    end;
                }
                field(QuantityUnassigned; Rec."Quantity Unassigned")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(InvQuantityUnassigned; Rec."Inv. Qty. Unassigned")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(InvAmountUnassigned; Rec."Inv. Amount Unassigned")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(RemainingQuantityUsage; Rec."Rem. Quantity (Usage)")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field("QuantityPlannedInFuture)"; Rec."Qty. (Planned in Fut.)")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(QuantityActual; Rec."Quantity (Actual)")
                {
                    ApplicationArea = KVSPSARPDB;
                    StyleExpr = MySumStyle;
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;
                }
                field(UnitofMeasureCode; Rec."Unit of Measure Code")
                {
                    StyleExpr = MySumStyle;
                }
                field(DirectUnitCostLCY; Rec."Direct Unit Cost (LCY)")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(UnitCostLCY; Rec."Unit Cost (LCY)")
                {
                    StyleExpr = MySumStyle;
                }
                field(TotalCostLCY; Rec."Total Cost (LCY)")
                {
                    StyleExpr = MySumStyle;
                }
                field(HISPSPOverheadLevel1LCY; Rec.HISPSPOverheadLevel1LCY) { }
                field(HISPSPOverheadLevel2LCY; Rec.HISPSPOverheadLevel2LCY) { }
                field(HISPSPAdministrationOhLCY; Rec.HISPSPAdministrationOhLCY) { }
                field(HISPSPSalesOverheadLCY; Rec.HISPSPSalesOverheadLCY) { }
                field(HISPSPRiskOverheadLCY; Rec.HISPSPRiskOverheadLCY) { }
                field(HISPSPInterestOverheadLCY; Rec.HISPSPInterestOverheadLCY) { }
                field(HISPSPTotalCostWithOhL1LCY; Rec.HISPSPTotalCostWithOhL1LCY)
                {
                    StyleExpr = MySumStyle;
                }
                field(HISPSPTotalCostWithOhL2LCY; Rec.HISPSPTotalCostWithOhL2LCY)
                {
                    StyleExpr = MySumStyle;
                }
                field(InvoicingQuantity; Rec."Invoicing Quantity")
                {
                    StyleExpr = MySumStyle;

                    trigger OnValidate()
                    var
                        GeneralFunctionsPSA: Codeunit "KVSPSAGeneral Functions PSA";
                    begin
                        GeneralFunctionsPSA.CalcOutStandingPrice(Rec);
                    end;
                }
                field(InvoicingUnitofMeasureCode; Rec.KVSPSAInvoicUnitOfMeasureCode)
                {
                }
                field(ManualInvoicingQuantity; Rec."Manual Invoicing Quantity")
                {
                    Visible = false;
                }
                field(SuspendfromInvoice; Rec."Suspend from Invoice")
                {
                    Visible = false;
                }
                field(CostFactor; Rec."Cost Factor")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(InvoiceCurrencyDate; Rec."Invoice Currency Date")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(InvoiceCurrencyFactor; Rec."Invoice Currency Factor")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnAssistEdit()
                    begin
                        Rec.InvCurrencyAssist();
                        CurrPage.Update();
                    end;
                }
                field(UnitPriceICY; Rec."Unit Price (ICY)")
                {
                    StyleExpr = MySumStyle;
                }
                field(TotalPriceICY; Rec."Total Price (ICY)")
                {
                    StyleExpr = MySumStyle;
                }
                field(LineDiscount; Rec."Line Discount %")
                {
                    StyleExpr = MySumStyle;
                }
                field(LineDiscountAmountICY; Rec."Line Discount Amount (ICY)")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(ManualUnitPrice; Rec."Manual Unit Price")
                {
                    Visible = false;
                }
                field(UnitPriceLCY; Rec."Unit Price (LCY)")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnValidate()
                    var
                        GeneralFunctionsPSA: Codeunit "KVSPSAGeneral Functions PSA";
                    begin
                        GeneralFunctionsPSA.CalcOutStandingPrice(Rec);
                    end;
                }
                field(TotalPriceLCY; Rec."Total Price (LCY)")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(LineDiscountAmountLCY; Rec."Line Discount Amount (LCY)")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(Prof; Rec.Profit)
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field("Profit_%"; Rec."Profit %")
                {
                    StyleExpr = MySumStyle;
                }
                field("Actual Profit"; Rec."Actual Profit")
                {
                    StyleExpr = MySumStyle;
                }
                field("Actual Profit Percent"; Rec."Actual Profit Percent")
                {
                    StyleExpr = MySumStyle;
                }
                field(SalesQuoteAmount; TempValues."Sales Quote Amount")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Sales Quote Amount");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownSalesAmountField(0);
                    end;
                }
                field(SalesOrderAmount; TempValues."Sales Order Amount")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Sales Order Amount");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownSalesAmountField(1);
                    end;
                }
                field(SalesOrderOutstandingAmount; TempValues."Sales Order Outstd. Amount")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Sales Order Outstd. Amount");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownSalesAmountField(1);
                    end;
                }
                field(SalesInvoiceAmount; TempValues."Sales Invoice Amount")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Sales Invoice Amount");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownSalesAmountField(2);
                    end;
                }
                field(QtyJobBudget; TempValues."Qty. (Job Budget)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Qty. (Job Budget)");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownBudgetField();
                    end;
                }
                field(TotalCostBudgetLCY; TempValues."Total Cost (Budget LCY)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Total Cost (Budget LCY)");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownBudgetField();
                    end;
                }
                field(HISBudgetOverheadLevel1LCY; TempValues.BudgetOverheadLevel1LCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISBudgetOverheadLevel1LCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownBudgetOverhead(Rec);
                    end;
                }
                field(HISBudgetOverheadLevel2LCY; TempValues.BudgetOverheadLevel2LCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISBudgetOverheadLevel2LCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownBudgetOverhead(Rec);
                    end;
                }
                field(HISBudgetAdministrOhLCY; TempValues.BudgetAdministrOhLCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISBudgetAdministrOhLCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownBudgetOverhead(Rec);
                    end;
                }
                field(HISBudgetSalesOverheadLCY; TempValues.BudgetSalesOverheadLCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISBudgetSalesOverheadLCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownBudgetOverhead(Rec);
                    end;
                }
                field(HISBudgetRiskOverheadLCY; TempValues.BudgetRiskOverheadLCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISBudgetRiskOverheadLCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownBudgetOverhead(Rec);
                    end;
                }
                field(HISBudgetInterestOverheadLCY; TempValues.BudgetInterestOverheadLCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISBudgetInterestOverheadLCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownBudgetOverhead(Rec);
                    end;
                }
                field(HISBudgetTotalCostWithOhL1LCY; TempValues.BudgetTotalCostWithOhL1LCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISBudgetTotalCostWithOhL1LCY);
                    Editable = false;
                    StyleExpr = MySumStyle;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownBudgetOverhead(Rec);
                    end;
                }
                field(HISBudgetTotalCostWithOhL2LCY; TempValues.BudgetTotalCostWithOhL2LCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISBudgetTotalCostWithOhL2LCY);
                    Editable = false;
                    StyleExpr = MySumStyle;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownBudgetOverhead(Rec);
                    end;
                }
                field(TotalPriceBudgetLCY; TempValues."Total Price (Budget LCY)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Total Price (Budget LCY)");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownBudgetField();
                    end;
                }
                field(CommitmentLCY; TempValues."Commitment (LCY)")
                {
                    Caption = 'Purchase Commitment (LCY)';
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownCommitment();
                    end;
                }
                field("HISCommitment w. OH Lvl 1 (LCY)"; TempValues.CommitmentWithOHLvl1LCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISCommitmentWithOHLvl1LCY);
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownCommitment();
                    end;
                }
                field(StockLiability; TempValues."Stock Liability (LCY)")
                {
                    Caption = 'Stock Commitment (LCY)';
                    Editable = false;
                    StyleExpr = MySumStyle;

                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownStockLiability(Rec);
                    end;
                }
                field(TimeCommitment; TempValues."Time Commitment")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Time Commitment");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownTimeCommitment(0);
                    end;
                }
                field(TimeCostCommitmentLCY; TempValues."Time Cost Commitment (LCY)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Time Cost Commitment (LCY)");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownTimeCommitment(1);
                    end;
                }
                field(UsageQuantityBase; TempValues."Usage Quantity (Base)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Usage Quantity (Base)");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownUsageField(true);
                    end;
                }
                field(UsageTotalCostLCY; TempValues."Usage Total Cost (LCY)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Usage Total Cost (LCY)");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownUsageField();
                    end;
                }
                field(HISUsageOverheadLevel1LCY; TempValues.UsageOverheadLevel1LCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISUsageOverheadLevel1LCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownUsageOverhead(Rec);
                    end;
                }
                field(HISUsageOverheadLevel2LCY; TempValues.UsageOverheadLevel2LCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISUsageOverheadLevel2LCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownUsageOverhead(Rec);
                    end;
                }
                field(HISUsgAdministrationOhLCY; TempValues.UsageAdministrationOhLCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISUsageAdministrationOhLCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownUsageOverhead(Rec);
                    end;
                }
                field(HISUsageSalesOverheadLCY; TempValues.UsageSalesOverheadLCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISUsageSalesOverheadLCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownUsageOverhead(Rec);
                    end;
                }
                field(HISUsgRiskOverheadLCY; TempValues.UsageRiskOverheadLCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISUsgRiskOverheadLCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownUsageOverhead(Rec);
                    end;
                }
                field(HISUsageInterestOverheadLCY; TempValues.UsageInterestOverheadLCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISUsageInterestOverheadLCY);
                    Editable = false;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownUsageOverhead(Rec);
                    end;
                }
                field(HISUsageTotalCostWithOhL1LCY; TempValues.UsageTotalCostWithOhL1LCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISUsageTotalCostWithOhL1LCY);
                    Editable = false;
                    StyleExpr = MySumStyle;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownUsageOverhead(Rec);
                    end;
                }
                field(HISUsageTotalCostWithOhL2LCY; TempValues.UsageTotalCostWithOhL2LCY)
                {
                    CaptionClass = '3,' + Rec.FieldCaption(HISUsageTotalCostWithOhL2LCY);
                    Editable = false;
                    StyleExpr = MySumStyle;
                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownUsageOverhead(Rec);
                    end;
                }
                field(UsageInvoicingQty; TempValues."Usage Invoicing Qty.")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Usage Invoicing Qty.");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownUsageField(true);
                    end;
                }
                field(UsageTotalPriceLCY; TempValues."Usage Total Price (LCY)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Usage Total Price (LCY)");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownUsageField();
                    end;
                }
                field(SaleQuantityBase; TempValues."Sale Quantity (Base)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Sale Quantity (Base)");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownSalesField();
                    end;
                }
                field(SaleTotalCostLCY; TempValues."Sale - Total Cost (LCY)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Sale - Total Cost (LCY)");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownSalesField();
                    end;
                }
                field(SaleTotalPriceLCY; TempValues."Sale - Total Price (LCY)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Sale - Total Price (LCY)");
                    Editable = false;
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownSalesField();
                    end;
                }
                field(SaleDiscountAmountLCY; TempValues."Sale - Discount Amount (LCY)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Sale - Discount Amount (LCY)");
                    Editable = false;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownSalesField();
                    end;
                }
                field(SaleLineAmountLCY; TempValues."Sale - Line Amount (LCY)")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Sale - Line Amount (LCY)");
                    Editable = false;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        Rec.DrillDownSalesField();
                    end;
                }
                field(QtypostInvLedger; TempValues."Qty. post. Inv. Ledger")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Qty. post. Inv. Ledger");
                    Editable = false;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownPostedInvoiceLedger(Rec);
                    end;
                }
                field(InvQtypostInvLedger; TempValues."Inv. Qty. post. Inv. Ledger")
                {
                    CaptionClass = '3,' + Rec.FieldCaption("Inv. Qty. post. Inv. Ledger");
                    Editable = false;
                    Visible = false;

                    trigger OnDrillDown()
                    begin
                        ReducedPSPMgt.DrillDownPostedInvoiceLedger(Rec);
                    end;
                }
                field(CalcOutstSalesPriceType; Rec."Calc. Outst. Sales Price Type")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;

                    trigger OnValidate()
                    var
                        GeneralFunctionsPSA: Codeunit "KVSPSAGeneral Functions PSA";
                    begin
                        GeneralFunctionsPSA.CalcOutStandingPrice(Rec);
                    end;
                }
                field(OutstandingSalesTotalPrice; Rec."Outstanding Sales Total Price")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(JobInvoiceCurrencyCode; Rec."Job Invoice Currency Code")
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(SubprojectManager; Rec."Subproject Manager")
                {
                    Visible = false;
                }
                field(SubprojectManagerName; Rec."Subproject Manager Name")
                {
                    Visible = false;
                }
                field("HISPrint Order No. Addition"; Rec."HISPrint Order No. Addition") { }
                field(HISAddendum; Rec.HISAddendum)
                {
                    Visible = false;
                }
                field(HISEffortRangeCode; Rec.HISEffortRangeCode)
                {
                    Visible = false;
                }
                field(HISQuantityFC; Rec.HISQuantityFC)
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(HISTotalCostLCYFC; Rec.HISTotalCostLCYFC)
                {
                    StyleExpr = MySumStyle;
                    Visible = false;
                }
                field(HISTotalPriceLCYFC; Rec.HISTotalPriceLCYFC)
                {
                    Visible = false;
                }
                field(HISFCOverheadLevel1LCY; Rec.HISFCOverheadLevel1LCY) { }
                field(HISFCOverheadLevel2LCY; Rec.HISFCOverheadLevel2LCY) { }
                field(HISFCAdministrationOhLCY; Rec.HISFCAdministrationOhLCY) { }
                field(HISFCSalesOverheadLCY; Rec.HISFCSalesOverheadLCY) { }
                field(HISFCRiskOverheadLCY; Rec.HISFCRiskOverheadLCY) { }
                field(HISFCInterestOverheadLCY; Rec.HISFCInterestOverheadLCY) { }
                field(HISFCTotalCostWithOhL1LCY; Rec.HISFCTotalCostWithOhL1LCY)
                {
                    StyleExpr = MySumStyle;
                }
                field(HISFCTotalCostWithOhL2LCY; Rec.HISFCTotalCostWithOhL2LCY)
                {
                    StyleExpr = MySumStyle;
                }
                field(LineNo; Rec."Line No.")
                {
                    Visible = false;
                }
                field(CalculationBaseEVA; Rec."Calculation Base EVA")
                {
                    ApplicationArea = KVSPSAEVA;
                    ObsoleteReason = 'Will be removed in further releases. (BC26)';
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.3';
                    Visible = false;
                }
                field(AutomaticProgessCalculation; Rec."Automatic Progess Calculation")
                {
                    Visible = false;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    Enabled = false;
                    Visible = false;
                }
                field("Bill-to Customer Name"; Rec."Bill-to Customer Name")
                {
                    Enabled = false;
                    Visible = false;
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action("Delete Line")
            {
                Caption = 'Delete Line';
                Enabled = not GlobalOpenFromJobArchived;
                Image = Delete;
                ShortcutKey = 'Ctrl+D';
                ToolTip = ' ', Locked = true;
                Visible = not GlobalOpenFromJobArchived;

                trigger OnAction()
                var
                    JobPSPLine: Record KVSPSAJobPSPLine;
                    GeneralFunctionsPSA: Codeunit "KVSPSAGeneral Functions PSA";
                begin
                    CurrPage.SetSelectionFilter(JobPSPLine);
                    GeneralFunctionsPSA.DeleteRecordWithQuestion(JobPSPLine);
                    CurrPage.Update(false);
                end;
            }
            action(NewLineBefore)
            {
                Caption = 'New Line';
                Enabled = not GlobalOpenFromJobArchived;
                Image = ReverseLines;
                ShortcutKey = 'Ctrl+F9';
                ToolTip = ' ', Locked = true;
                Visible = not GlobalOpenFromJobArchived;

                trigger OnAction()
                begin
                    Rec.NewLine(Rec, true);
                end;
            }
            action(NewLineAfter)
            {
                Caption = 'Insert New Line Below';
                Enabled = not GlobalOpenFromJobArchived;
                Image = TransferToLines;
                ShortcutKey = 'Ctrl+F8';
                ToolTip = ' ', Locked = true;
                Visible = not GlobalOpenFromJobArchived;

                trigger OnAction()
                begin
                    Rec.NewLine(Rec, false);
                end;
            }
            action(ClearIndenationFromLinesAction)
            {
                Caption = 'Clear Indentation';
                Enabled = not GlobalOpenFromJobArchived;
                Image = CancelIndent;
                ToolTip = ' ', Locked = true;
                Visible = GlobalShowClearIndentation and (not GlobalOpenFromJobArchived);

                trigger OnAction()
                begin
                    Rec.ClearIndentationForCurrentHeader();
                    CurrPage.Update();
                end;
            }
            action(MoveLine)
            {
                Caption = 'Move Line';
                Enabled = not GlobalOpenFromJobArchived;
                Image = Replan;
                ToolTip = ' ', Locked = true;
                Visible = not GlobalOpenFromJobArchived;

                trigger OnAction()
                begin
                    Rec.MovePSPLine();
                    CurrPage.Update();
                end;
            }
            action(ExplodeBlock)
            {
                Caption = 'Explode Block';
                Enabled = not GlobalOpenFromJobArchived;
                Image = ExplodeRouting;
                ToolTip = ' ', Locked = true;
                Visible = not GlobalOpenFromJobArchived;

                trigger OnAction()
                begin
                    Rec.ExplodeBlock();
                end;
            }
            action(ExplodeBOM)
            {
                Caption = 'Explode BOM';
                Enabled = not GlobalOpenFromJobArchived;
                Image = ExplodeBOM;
                ToolTip = ' ', Locked = true;
                Visible = not GlobalOpenFromJobArchived;

                trigger OnAction()
                var
                    JobPSPLine: Record KVSPSAJobPSPLine;
                begin
                    CurrPage.SetSelectionFilter(JobPSPLine);
                    JobPSPLine.ExplodeBomAndRecalculateSums();
                    CurrPage.Update();
                end;
            }
            action(PSPWorkPackageCard)
            {
                Caption = 'Work Package Card';
                Enabled = (Rec.Type = Rec.Type::"Work Package") and (not GlobalOpenFromJobArchived);
                Image = Card;
                ToolTip = ' ', Locked = true;
                Visible = not GlobalOpenFromJobArchived;

                trigger OnAction()
                var
                    JobPSPLine: Record KVSPSAJobPSPLine;
                    PSPWorkPackageCard: Page KVSPSAPSPWorkPackageCard;
                begin
                    JobPSPLine.FilterGroup(3);
                    JobPSPLine.SetRange("Job No.", Rec."Job No.");
                    JobPSPLine.SetRange("Job Budget Name", Rec."Job Budget Name");
                    JobPSPLine.SetRange("Version No.", Rec."Version No.");
                    JobPSPLine.SetRange("Line No.", Rec."Line No.");
                    JobPSPLine.SetRange(Type, Rec.Type::"Work Package");
                    JobPSPLine.FilterGroup(0);
                    PSPWorkPackageCard.SetTableView(JobPSPLine);
                    PSPWorkPackageCard.RunModal();
                end;
            }
            group(New)
            {
                Caption = 'New';
                Enabled = not GlobalOpenFromJobArchived;
                Image = New;
                Visible = not GlobalOpenFromJobArchived;
                action(KVSPSACreateNewUserTask)
                {
                    Caption = 'Create User Task';
                    Image = Task;
                    Scope = Repeater;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.CreateNewUserTask();
                    end;
                }
            }
            group(Process)
            {
                Caption = 'Process';
                Enabled = not GlobalOpenFromJobArchived;
                Image = Process;
                Visible = not GlobalOpenFromJobArchived;
                action(ResourcePlanner)
                {
                    Caption = 'Resource Planner';
                    Image = PlanningWorksheet;
                    RunObject = page KVSPSAResourcePlanner;
                    ToolTip = ' ', Locked = true;
                }
            }
            group(Functions)
            {
                Caption = 'Functions';
                Enabled = not GlobalOpenFromJobArchived;
                Image = "Action";
                Visible = not GlobalOpenFromJobArchived;
                action(ChangeDates)
                {
                    Caption = 'Change Dates';
                    Image = DateRange;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.ChangeDate();
                    end;
                }
                action(UpdateJobBudgetEntriesTotalCost)
                {
                    Caption = 'Update Total Cost';
                    Image = Calculate;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        JobBudgetLine: Record "KVSPSA Job Budget Line";
                        UpdateJobBudgetEntries: Report KVSPSAUpdateJobBudgetEntries;
                    begin
                        JobBudgetLine.Reset();
                        JobBudgetLine.SetRange("Job No.", Rec."Job No.");
                        JobBudgetLine.SetRange("Job Budget Name", Rec."Job Budget Name");
                        JobBudgetLine.SetRange("Version No.", Rec."Version No.");
                        JobBudgetLine.SetRange("PSP Line No.", Rec."Line No.");

                        UpdateJobBudgetEntries.SetTableView(JobBudgetLine);
                        UpdateJobBudgetEntries.RunModal();
                    end;
                }
                action(TransferValuesFromDistribution)
                {
                    ApplicationArea = KVSPSARPDB;
                    Caption = 'Transfer Values from Distr. for marked Lines';
                    Image = TransferToLines;
                    ShortcutKey = 'Ctrl + M';
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalUseRPDistributionView;

                    trigger OnAction()
                    var
                        PSPLines: Record KVSPSAJobPSPLine;
                        DistributionMgt: Codeunit KVSPSADistributionMgt;
                    begin
                        CurrPage.SetSelectionFilter(PSPLines);
                        DistributionMgt.TransferValuesFromBudgetDistribution(PSPLines, false);
                        CurrPage.Update();
                    end;
                }
            }
            group(AdvancePaymentPlans)
            {
                Caption = '(Advance) Payment Plans';
                Enabled = not GlobalOpenFromJobArchived;
                Image = PrepaymentSimulation;
                Visible = not GlobalOpenFromJobArchived;
                action(PSA_MilestoneLinks)
                {
                    Caption = 'Milestone Definition';
                    Enabled = ((Rec.Type = Rec.Type::"Work Package") or (Rec.Type = Rec.Type::" ")) and (not GlobalOpenFromJobArchived);
                    Image = BreakpointsList;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    begin
                        Rec.ShowMilestoneLinksToLine();
                        CurrPage.Update(false);
                    end;
                }
                action(PSA_CompareSalesPlanAmt)
                {
                    Caption = 'Sales Amount vs. Payment Plan';
                    Image = CompareCost;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.CheckPaymentPlanTotal(2);
                    end;
                }
                action(PSA_CreatePayPlan)
                {
                    AccessByPermission = tabledata KVSPSAJobPaymentPlanningEntry = IM;
                    Caption = 'Update Payment Plan';
                    Image = CalculatePlanChange;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.CalcMileStonePaymentPlans(false);
                    end;
                }
                action(PSA_CreatePayPlanMilestoneLines)
                {
                    AccessByPermission = tabledata KVSPSAJobPaymentPlanningEntry = IM;
                    Caption = 'Update Project Milestone Plan';
                    Image = CalculatePlanChange;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.UpdateJobPayPlanToMilestoneLines();
                    end;
                }
                action(PSA_ShowPmtPlan)
                {
                    AccessByPermission = tabledata KVSPSAJobPaymentPlanningEntry = R;
                    Caption = 'Payment Plan';
                    Image = PaymentDays;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.ShowJobPaymentPlan(Rec);
                    end;
                }
            }
            group(Line)
            {
                Caption = 'Related';
                Image = RelatedInformation;

                action(FormulaCalculation)
                {
                    Caption = 'Formula Calculation';
                    Enabled = (Rec.Type = Rec.Type::"Work Package") and (not GlobalOpenFromJobArchived);
                    Image = MoveNegativeLines;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    var
                        CalculationBaseMapping: Page KVSPSACalculationBaseMapping;
                    begin
                        CalculationBaseMapping.SetTargetPSPLine(Rec);
                        CalculationBaseMapping.RunModal();
                        CurrPage.Update(false);
                    end;
                }
                action(Skills)
                {
                    Caption = 'Skills';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = Skills;
                    RunObject = page "KVSPSAPSP Line Skills";
                    RunPageLink =
                        "Job No." = field("Job No."),
                        "Job Budget Name" = field("Job Budget Name"),
                        "Version No." = field("Version No."),
                        "PSP Line No." = field("Line No."),
                        "Budget Line No." = const(0);
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;
                }
                action(Dimensions)
                {
                    Caption = 'Dimensions';
                    Enabled = Rec.Type = Rec.Type::"Work Package";
                    Image = Dimensions;
                    ShortcutKey = 'Alt+D';
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.ShowDimensions();
                    end;
                }
                action(WorkPackageInfo)
                {
                    Caption = 'Work Package Info';
                    Enabled = (Rec.Type = Rec.Type::"Work Package") and (not GlobalOpenFromJobArchived);
                    Image = Info;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    begin
                        Rec.ShowWPStatistic();
                    end;
                }
                action(InteractionLogEntries)
                {
                    Caption = 'Interaction Log Entries';
                    Enabled = (Rec.Type = Rec.Type::"Work Package") and (not GlobalOpenFromJobArchived);
                    Image = InteractionLog;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    begin
                        Rec.ShowInteractionLogEntries();
                    end;
                }
                action(SalesDocJobBudgetChangingLog)
                {
                    Caption = 'Sales Doc. Project Budget Change Log';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = ChangeLog;
                    RunObject = page KVSPSASalesJobBudgetChangLog;
                    RunPageLink =
                        "Job No." = field("Job No."),
                        "Work Package Code" = field("No."),
                        "Phase Code" = field("Phase Code"),
                        "Task Code" = field("Task Code"),
                        "Step Code" = field("Step Code");
                    RunPageMode = View;
                    RunPageView = sorting("Job No.", "Work Package Code", "Phase Code", "Task Code", "Step Code", "Budget Line No.");
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;
                }
                action(PreCursorsAction)
                {
                    Caption = 'Predecessors';
                    Enabled = (Rec.Type = Rec.Type::"Work Package") and (not GlobalOpenFromJobArchived);
                    Image = RoutingVersions;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    begin
                        Rec.ShowTaskLinksToLine();
                        CurrPage.Update(false);
                    end;
                }
                action(Successor)
                {
                    Caption = 'Successors';
                    Enabled = (Rec.Type = Rec.Type::"Work Package") and (not GlobalOpenFromJobArchived);
                    Image = RoutingVersions;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    begin
                        Rec.ShowTaskLinksFromLine();
                        CurrPage.Update(false);
                    end;
                }
                group(Texts)
                {
                    Caption = 'Texts';
                    Image = Text;
                    action(BeginningText)
                    {
                        Caption = 'Beginning Text';
                        Enabled = Rec.Type = Rec.Type::"Work Package";
                        Image = BeginningText;
                        ToolTip = ' ', Locked = true;

                        trigger OnAction()
                        begin
                            Rec.ShowTextLines(Enum::KVSKBATextPosition::"Previous Text");
                        end;
                    }
                    action(EndingText)
                    {
                        Caption = 'Ending Text';
                        Enabled = Rec.Type = Rec.Type::"Work Package";
                        Image = EndingText;
                        ToolTip = ' ', Locked = true;

                        trigger OnAction()
                        begin
                            Rec.ShowTextLines(Enum::KVSKBATextPosition::"After Text");
                        end;
                    }
                    action(Comments)
                    {
                        Caption = 'Comments';
                        Image = ViewComments;
                        ToolTip = ' ', Locked = true;

                        trigger OnAction()
                        begin
                            Rec.ShowCommentLines();
                        end;
                    }
                }
                group(History)
                {
                    Caption = 'History';
                    Image = History;
                    ObsoleteReason = 'Will be removed in further releases. (BC26)';
                    ObsoleteState = Pending;
                    ObsoleteTag = '24.3';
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
                            Page.RunModal(Page::"KVSPSAEVA PSP Line", Rec);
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
                            EVAPSPLine: Record "KVSPSAEVA PSP Line";
                            EVAPSPLineList: Page "KVSPSAEVA PSP Line List";
                        begin
                            EVAPSPLine.SetRange("Job No.", Rec."Job No.");
                            EVAPSPLine.SetRange("PSP-Line No", Rec."Line No.");
                            EVAPSPLine.SetRange("Version No.", Rec."Version No.");
                            EVAPSPLine.SetRange("Task Code", Rec."Task Code");
                            EVAPSPLine.SetRange("Phase Code", Rec."Phase Code");
                            EVAPSPLine.SetRange("Step Code", Rec."Step Code");
                            EVAPSPLineList.SetTableView(EVAPSPLine);
                            EVAPSPLineList.RunModal();
                        end;
                    }
                }
                action(BudgetLines)
                {
                    Caption = 'Budget Lines';
                    Enabled = GlobalBudgetLinesEnabled;
                    Image = LedgerBudget;
                    ShortcutKey = 'Ctrl+B';
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.ShowBudget();
                    end;
                }
                action(JobBankAccounts)
                {
                    AccessByPermission = tabledata KVSPSAJobBankAccount = R;
                    ApplicationArea = KVSPSABasic;
                    Caption = 'Project Bank Accounts';
                    Enabled = Rec.Type = Rec.Type::"Work Package";
                    Image = BankAccount;
                    RunObject = page KVSPSAJobBankAccounts;
                    RunPageLink =
                    "Job No." = field("Job No."),
                    "Work Package Code" = field("No."),
                    "Phase Code" = field("Phase Code"),
                    "Task Code" = field("Task Code"),
                    "Step Code" = field("Step Code"),
                    "Budget Line No." = const(0);
                    ToolTip = 'Opens the list of Bank Accounts which will be used for business transactions related to this line.';
                }
                action("Distribution Entries")
                {
                    ApplicationArea = KVSPSARPDB;
                    Caption = 'Distribution Entries';
                    Enabled = Rec.Type = Rec.Type::"Work Package";
                    Image = Entries;
                    RunObject = page KVSPSADistributionEntries;
                    RunPageLink =
                        "Budget Line No." = const(0),
                        "Job Budget Name" = field("Job Budget Name"),
                        "Version No." = field("Version No."),
                        "Job No." = field("Job No."),
                        "Task Code" = field("Task Code"),
                        "Step Code" = field("Step Code"),
                        "Phase Code" = field("Phase Code"),
                        "Work Package Code" = field("No.");
                    RunPageView = sorting("Job No.", "Job Budget Name", "Version No.", "Work Package Code", "Task Code", "Step Code", "Phase Code", "Budget Line No.", "Starting Date");
                    ToolTip = ' ', Locked = true;
                }
            }
            action(HISRefreshValues)
            {
                Caption = 'Refresh Values';
                Image = RefreshLines;
                ToolTip = 'Reads the usage, commitment, sales and budget values of all WBS lines again, e.g. after documents were posted or created.';

                trigger OnAction()
                begin
                    InvalidateValues();
                    CurrPage.Update(false);
                end;
            }
            action(HISResetHandymanStatusExported)
            {
                Caption = 'Reset Handyman Export Status';
                Image = ResetStatus;

                trigger OnAction()
                begin
                    Rec.ResetHandymanExportStatus();
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        GlobalJobsSetup.Get();
        SetActivityCodeEditable();
        SetControls();
        GlobalUpdateOnOpen := true;
        if GlobalJobsSetup."KVSPSA Forecast Active" then
            CurrPage.Editable(ReducedPSPMgt.IsWBSVersionEditable(Rec.GetFilter("Job No."), Rec.GetFilter("Job Budget Name"), Rec.GetFilter("Version No.")));
    end;

    trigger OnAfterGetRecord()
    var
        JobPSPHeader2: Record KVSPSAJobPSPHeader;
    begin
        // The distribution of KUMAVISION project (resource planning) is not supported on this page, its functions are internal
        if GlobalJobsSetup."KVSPSA Forecast Active" and GlobalUpdateOnOpen then begin
            JobPSPHeader2.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
            GlobalIsOrigin := JobPSPHeader2."Origin Budget";
            GlobalUpdateOnOpen := false;
        end;

        MySumStyle := Rec.GetLineTypeStyle(true);
        MyLineStyle := Rec.GetLineTypeStyle(false);
        GlobalTypeChosen := Rec.Type = Rec.Type::"Work Package";

        Rec.ShowShortcutDimCode(GlobalShortcutDimCode);

        GlobalIsEmptyTypeLine := Rec.Type = Rec.Type::" ";

        GlobalDescriptionIndent := 0;
        if Rec.Indentation > 0 then begin
            GlobalDescriptionIndent := Rec.Indentation - 1;
            GlobalShowClearIndentation := true;
        end;

        // Instead of FillSumLinesForPage, CalculatePurchaseLiabilityLCY and the posting progress of the standard page
        ReducedPSPMgt.GetValues(Rec, TempValues);
        ReducedPSPMgt.ApplyToPSPLine(Rec, TempValues);

        if not GlobalIsOrigin then
            exit;

        if not Rec."Is Addition" then
            exit;

        GlobalJobsSetup.TestField("KVSPSA Style Additional Lines");
        MySumStyle := GlobalJobsSetup."KVSPSA Style Additional Lines";
        MyLineStyle := GlobalJobsSetup."KVSPSA Style Additional Lines";
        SetControls();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.InitNewRecord();
        Clear(GlobalShortcutDimCode);
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        CurrPage.Update();
    end;

    trigger OnModifyRecord(): Boolean
    begin
        ReducedPSPMgt.RestoreStoredFields(Rec);
    end;

    trigger OnAfterGetCurrRecord()
    begin
        GlobalTypeChosen := Rec.Type = Rec.Type::"Work Package";
        GlobalShowClearIndentation := Rec.Indentation > 0;
        SetControls();

        // Budget lines may have been changed without modifying the WBS line
        if ReducedPSPMgt.RefreshBudgetValues(Rec) then begin
            ReducedPSPMgt.GetValues(Rec, TempValues);
            ReducedPSPMgt.ApplyToPSPLine(Rec, TempValues);
        end;
    end;

    var
        GlobalJobsSetup: Record "Jobs Setup";
        TempValues: Record HISReducedPSPBuffer temporary;
        ReducedPSPMgt: Codeunit HISReducedPSPMgt;
        GlobalBudgetCalcEditable: Boolean;
        GlobalBudgetLinesEnabled: Boolean;
        GlobalIsEmptyTypeLine: Boolean;
        GlobalIsOrigin: Boolean;
        GlobalOpenFromJobArchived: Boolean;
        GlobalPhaseEditable: Boolean;
        GlobalShowClearIndentation: Boolean;
        GlobalStepEditable: Boolean;
        GlobalTaskEditable: Boolean;
        GlobalTypeChosen: Boolean;
        GlobalUpdateOnOpen: Boolean;
        GlobalUseRPDistributionView: Boolean;
        GlobalShortcutDimCode: array[8] of Code[20];
        GlobalDescriptionIndent: Integer;
        MyLineStyle: Text;
        MySumStyle: Text;

    /// <summary>
    /// Forces a reload of the values, e.g. after the WBS was recalculated from the header page.
    /// </summary>
    procedure InvalidateValues()
    begin
        ReducedPSPMgt.Invalidate();
    end;

    procedure GetDateFilter(): Text
    begin
        exit(Rec.GetFilter("Date Filter"));
    end;

    procedure SetOpenFromJobArchived(OpenFromJobArchived: Boolean)
    begin
        GlobalOpenFromJobArchived := OpenFromJobArchived;
    end;

    local procedure IsBudgetLinesEnabled(): Boolean
    var
        WorkPackage: Record "KVSPSAWork Package";
    begin
        if Rec.Type in [Rec.Type::Heading, Rec.Type::"Begin-Total", Rec.Type::"End-Total"] then
            exit(false);

        if Rec.Type = Rec.Type::"Work Package" then
            if WorkPackage.Get(Rec."No.") and (not WorkPackage.Blocked) then
                if not WorkPackage."Budget Allowed" then
                    exit(false);

        if Rec.Milestone then
            exit(false);

        exit(true);
    end;

    local procedure SetControls()
    begin
        GlobalBudgetLinesEnabled := IsBudgetLinesEnabled();
        GlobalBudgetCalcEditable := Rec.Type in [Rec.Type::"Work Package", Rec.Type::"Begin-Total"];
    end;

    local procedure SetActivityCodeEditable()
    begin
        // Same as GetAutoActivityCodeEditable in "KVSPSAJob Lib" (internal), read once instead of per line
        GlobalPhaseEditable := IsActivityCodeEditable(GlobalJobsSetup."KVSPSAAuto Activity Code"::"Phase Code");
        GlobalTaskEditable := IsActivityCodeEditable(GlobalJobsSetup."KVSPSAAuto Activity Code"::"Task Code");
        GlobalStepEditable := IsActivityCodeEditable(GlobalJobsSetup."KVSPSAAuto Activity Code"::"Step Code");
    end;

    local procedure IsActivityCodeEditable(AutoActivityCode: Option): Boolean
    begin
        if GlobalJobsSetup."KVSPSAAuto Activity Code" <> AutoActivityCode then
            exit(true);
        exit(not GlobalJobsSetup.KVSPSAAutoActivityCodeUnchange);
    end;
}
