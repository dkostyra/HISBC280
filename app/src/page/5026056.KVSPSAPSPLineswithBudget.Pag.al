// HOER83-101: Copy of page 5026056 "HISKVSPSAPSP Lines with Budget" (KUMAVISION project 25.6, branch Hoermann-25.5) including the
// HIS page extension 50223 HISKVSPSAPSPLineswithBudget. The FlowFields of the WBS line are not shown directly, their values come
// from HISReducedPSPMgt, which reads them with a few grouped queries when the page is opened. The page is opened without
// recalculating the WBS (CalculatePSPLines), the sum lines are calculated in memory.
page 50120 HISReducedPSPWithBudget
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'WBS Lines Incl. Budget Lines (Reduced)';
    DataCaptionExpression = GetCaption();
    DelayedInsert = true;
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = List;
    SourceTable = KVSPSAJobPSPLine;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'WBS Lines';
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
                    field(AssignedasMilestoneBase; Rec."Assigned as Milestone Base")
                    {
                        DrillDown = false;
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
                    field(PhaseCode; Rec."Phase Code")
                    {
                        Editable = GlobalPhaseEditable;
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(TaskCode; Rec."Task Code")
                    {
                        Editable = GlobalTaskEditable;
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(StepCode; Rec."Step Code")
                    {
                        Editable = GlobalStepEditable;
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(WorkTypeCode; Rec."Work Type Code")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field(ICPartnerCode; Rec."IC Partner Code")
                    {
                        ApplicationArea = KVSPSAIC;
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(StartingDate; Rec."Starting Date")
                    {
                        StyleExpr = MyLineStyle;
                    }
                    field(EndingDate; Rec."Ending Date")
                    {
                        StyleExpr = MyLineStyle;
                    }
                    field(DurationinDays; Rec."Duration in Days")
                    {
                        Visible = false;
                    }
                    field(PlanningType; Rec."Planning Type")
                    {
                        Visible = false;
                    }
                    field(Description; Rec.Description)
                    {
                        StyleExpr = MyLineStyle;
                    }
                    field(Description2; Rec."Description 2")
                    {
                        StyleExpr = MyLineStyle;
                        Visible = false;
                    }
                    field("New Addition"; Rec."Transfer Addition")
                    {
                        ApplicationArea = KVSPSARPFC;
                        StyleExpr = MyLineStyle;
                        ToolTip = ' ', Locked = true;
                    }
                    field("Transferred to Origin"; Rec."Transferred to Origin")
                    {
                        ApplicationArea = KVSPSARPFC;
                        StyleExpr = MyLineStyle;
                        ToolTip = ' ', Locked = true;
                    }
                    field("Addition at"; Rec."Addition at")
                    {
                        ApplicationArea = KVSPSARPFC;
                        StyleExpr = MyLineStyle;
                        ToolTip = ' ', Locked = true;
                    }
                    field("Add. from PSP Descr."; Rec."Add. from PSP Descr.")
                    {
                        ApplicationArea = KVSPSARPFC;
                        StyleExpr = MyLineStyle;
                        ToolTip = ' ', Locked = true;
                    }
                    field("Add. from PSP Job Budget"; Rec."Add. from PSP Job Bud")
                    {
                        ApplicationArea = KVSPSARPFC;
                        StyleExpr = MyLineStyle;
                        ToolTip = ' ', Locked = true;
                    }
                    field("Addition from PSP Version"; Rec."Add. from PSP Version")
                    {
                        ApplicationArea = KVSPSARPFC;
                        StyleExpr = MyLineStyle;
                        ToolTip = ' ', Locked = true;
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
                    field(TransferinSalesDoc; Rec."Transfer in Sales Doc")
                    {
                        StyleExpr = MySumStyle;
                        trigger OnValidate()
                        begin
                            if Rec.Type = Rec.Type::"Begin-Total" then begin
                                Rec.ModifyWorkPackageLinesFromBeginTotal(Enum::KVSPSAFieldToChange::TransferInSalesDoc);
                                CurrPage.Update();
                            end;
                        end;
                    }
                    field("Use in Resource Planning"; Rec."Use in Resource Planning")
                    {
                        Editable = Rec.Type = Rec.Type::"Work Package";
                        Visible = false;
                    }
                    field(Useasbundle; Rec."Use as bundle")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(HISOutlineAgreementPerform; Rec.HISOutlineAgreementPerformance)
                    {
                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field("HISOutline Agreement No."; Rec."HISOutline Agreement No.") { }
                    field("HISSupplement Number"; Rec."HISSupplement Number") { }
                    field(Status; Rec.PSPStatus)
                    {
                        StyleExpr = MySumStyle;
                        trigger OnValidate()
                        begin
                            if Rec.Type = Rec.Type::"Begin-Total" then begin
                                Rec.ModifyWorkPackageLinesFromBeginTotal(Enum::KVSPSAFieldToChange::Status);
                                CurrPage.Update();
                            end;
                        end;
                    }
                    field(WorkStatus; Rec."Work Status")
                    {
                        StyleExpr = MySumStyle;
                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                            if Rec.Type = Rec.Type::"Begin-Total" then
                                Rec.ModifyWorkPackageLinesFromBeginTotal(Enum::KVSPSAFieldToChange::WorkStatus);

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
                    field(Requisition; Rec.Requisition)
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Budgetcalculation; Rec."Budget calculation")
                    {
                        Editable = GlobalBudgetCalcEditable;
                        StyleExpr = MySumStyle;
                        trigger OnValidate()
                        begin
                            if Rec.Type = Rec.Type::"Begin-Total" then begin
                                Rec.ModifyWorkPackageLinesFromBeginTotal(Enum::KVSPSAFieldToChange::BudgetCalculation);
                                CurrPage.Update();
                            end;
                        end;
                    }
                    field(HISDifferBudgetCalculation; Rec."HISDiffer. Budget Calculation")
                    {
                        Visible = false;
                    }
                    field("Distribution Level"; Rec."Distribution Level Type")
                    {
                        ApplicationArea = KVSPSARPDB;
                        ToolTip = ' ', Locked = true;
                        Visible = GlobalCalledByDistribution;
                    }
                    field("Distribution Base"; Rec."Distribution Base Type")
                    {
                        ApplicationArea = KVSPSARPDB;
                        ToolTip = ' ', Locked = true;
                        Visible = GlobalCalledByDistribution;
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
                    //field(ToDoProgressPSP; Rec."To-Do Progress PSP")
                    //{
                    //    BlankZero = true;
                    //    Visible = false;
                    //}
                    field(LocationCode; Rec."Location Code")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(BinCode; Rec."Bin Code")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Quantity; Rec.Quantity)
                    {
                        StyleExpr = MySumStyle;
                    }
                    field(UnitofMeasureCode; Rec."Unit of Measure Code")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field(UnitCostLCY; Rec."Unit Cost (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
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
                    field("Total Cost (Act. + Pl.)"; Rec."Total Cost (Act. + Pl.)")
                    {
                        ApplicationArea = KVSPSARPDB;
                        ToolTip = ' ', Locked = true;
                        Visible = GlobalCalledByDistribution;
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
                        begin
                            CurrPage.SaveRecord();
                            if Rec.Type = Rec.Type::"Begin-Total" then begin
                                Rec.ModifyWorkPackageLinesFromBeginTotal(Enum::KVSPSAFieldToChange::InvoicingType);
                                CurrPage.Update();
                            end;
                        end;
                    }
                    field("HISCustomer Reference"; Rec."HISCustomer Reference") { }
                    field("HISPrint Order No. Addition"; Rec."HISPrint Order No. Addition") { }
                    field(SuspendfromInvoice; Rec."Suspend from Invoice")
                    {
                        Visible = false;
                    }
                    field(InvoicingQuantity; Rec."Invoicing Quantity")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field(InvoicingUnitofMeasureCode; Rec.KVSPSAInvoicUnitOfMeasureCode)
                    {
                        StyleExpr = MySumStyle;
                    }
                    field(ManualInvoicingQuantity; Rec."Manual Invoicing Quantity")
                    {
                        Visible = false;
                    }
                    field(InvoicingDelimination; Rec."Invoicing Delimination")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Control5025975; Rec."Invoicing Delimination %")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(JobInvoiceCurrencyCode; Rec."Job Invoice Currency Code")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(InvoiceCurrencyFactor; Rec."Invoice Currency Factor")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(InvoiceCurrencyDate; Rec."Invoice Currency Date")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(UnitPriceICY; Rec."Unit Price (ICY)")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field(ManualUnitPrice; Rec."Manual Unit Price")
                    {
                        Visible = false;
                    }
                    field(TotalPriceICY; Rec."Total Price (ICY)")
                    {
                        StyleExpr = MySumStyle;
                    }
                    field(LineDiscount; Rec."Line Discount %")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(LineDiscountAmountICY; Rec."Line Discount Amount (ICY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(UnitPriceLCY; Rec."Unit Price (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnValidate()
                        begin
                            CurrPage.SaveRecord();
                        end;
                    }
                    field(TotalPriceLCY; Rec."Total Price (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(HISDB1; HISDB1)
                    {
                        AutoFormatType = 1;
                        BlankZero = true;
                        Caption = 'DB1';
                        Editable = false;
                        StyleExpr = MySumStyle;
                        ToolTip = 'DB1 = VK-Betrag - Budget Gesamtkosten inkl. GK Stufe 1';
                    }
                    field(HISDB1Pct; HISDB1Pct)
                    {
                        BlankZero = true;
                        Caption = 'DB1 %';
                        DecimalPlaces = 2 : 2;
                        Editable = false;
                        ToolTip = 'DB1 % = DB1 / VK-Betrag x 100';
                    }
                    field(HISDB2; HISDB2)
                    {
                        AutoFormatType = 1;
                        BlankZero = true;
                        Caption = 'DB2';
                        Editable = false;
                        StyleExpr = MySumStyle;
                        ToolTip = 'DB2 = VK-Betrag - Budget Gesamtkosten inkl. GK Stufe 1+2';
                    }
                    field(HISDB2Pct; HISDB2Pct)
                    {
                        BlankZero = true;
                        Caption = 'DB2 %';
                        DecimalPlaces = 2 : 2;
                        Editable = false;
                        ToolTip = 'DB2 % = DB2 / VK-Betrag x 100';
                    }
                    field(LineDiscountAmountLCY; Rec."Line Discount Amount (LCY)")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Profit; Rec.Profit)
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(ProfitPct; Rec."Profit %")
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
                    field(BeginningText; Rec."Previous Text")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Blocked; Rec.Blocked)
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(CalcOutstSalesPriceType; Rec."Calc. Outst. Sales Price Type")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Comment; Rec.Comment)
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(CostFactor; Rec."Cost Factor")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    //field(DirectUnitCostLCY; Rec."Direct Unit Cost (LCY)")
                    //{
                    //    StyleExpr = MySumStyle;
                    //    Visible = false;
                    //}
                    field(EndingText; Rec."After Text")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(IgnorePaymPlaninInvSugg; Rec."Ignore Paym.-Plan in Inv-Sugg.")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(NoofPrecursors; Rec."No. of Precursors")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnDrillDown()
                        begin
                            Rec.ShowTaskLinksToLine();
                            CurrPage.Update(false);
                        end;
                    }
                    field(NoofSuccessors; Rec."No. of Successors")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnDrillDown()
                        begin
                            Rec.ShowTaskLinksFromLine();
                            CurrPage.Update(false);
                        end;
                    }
                    field(PrecursorsField; Rec.Precursors)
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
                    }
                    field(Successors; Rec.Successors)
                    {
                        StyleExpr = MySumStyle;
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
                    field(OutstandingSalesTotalPrice; Rec."Outstanding Sales Total Price")
                    {
                        StyleExpr = MySumStyle;
                        Visible = false;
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
                    field(HISCommitmentwOHLvl1LCY; TempValues.CommitmentWithOHLvl1LCY)
                    {
                        CaptionClass = '3,' + Rec.FieldCaption(HISCommitmentWithOHLvl1LCY);
                        Editable = false;
                        StyleExpr = MySumStyle;
                        Visible = false;

                        trigger OnDrillDown()
                        begin
                            ReducedPSPMgt.DrillDownCommitmentWithOverhead(Rec);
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
                    field(SubprojectManager; Rec."Subproject Manager")
                    {
                        Visible = false;
                    }
                    field(SubprojectManagerName; Rec."Subproject Manager Name")
                    {
                        Visible = false;
                    }
                    field("Sell-to Customer No."; Rec."Sell-to Customer No.") { }
                    field("Sell-to Customer Name"; Rec."Sell-to Customer Name") { }
                    field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field("Bill-to Customer Name"; Rec."Bill-to Customer Name")
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field(Active; Rec.Active)
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field(Totaling; Rec.Totaling)
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field("Dimension Set ID"; Rec."Dimension Set ID")
                    {
                        Editable = false;
                        Visible = false;
                    }
                    //field("Reas. Missing Distribution"; Rec."Missing Distr. Reason Type")
                    //{
                    //    ApplicationArea = KVSPSARPDB;
                    //    ToolTip = ' ', Locked = true;
                    //    Visible = GlobalCalledByDistribution;
                    //}
                    field("Distribution Calc Formula"; Rec."Distr. Calc. Formula Code")
                    {
                        ApplicationArea = KVSPSARPDB;
                        ToolTip = ' ', Locked = true;
                        Visible = GlobalCalledByDistribution;
                    }
                    field("Period Unit"; Rec."Period Unit Type")
                    {
                        ApplicationArea = KVSPSARPDB;
                        ToolTip = ' ', Locked = true;
                        Visible = GlobalCalledByDistribution;
                    }
                    field("Keep Total Quantity"; Rec."Keep Total Quantity")
                    {
                        ApplicationArea = KVSPSARPDB;
                        ToolTip = ' ', Locked = true;
                        Visible = GlobalCalledByDistribution;
                    }
                    field("Use Resource Capacity"; Rec."Use Resource Capacity")
                    {
                        ApplicationArea = KVSPSARPDB;
                        ToolTip = ' ', Locked = true;
                        Visible = GlobalCalledByDistribution;
                    }
                    field("No Active Planning"; Rec."No Active Planning")
                    {
                        ApplicationArea = KVSPSARPDB;
                        ToolTip = ' ', Locked = true;
                        Visible = GlobalCalledByDistribution;
                    }
                    field("Distrib. Differences Default"; Rec."Distribute Differences")
                    {
                        ApplicationArea = KVSPSARPDB;
                        ToolTip = ' ', Locked = true;
                        Visible = GlobalCalledByDistribution;
                    }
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
                    field("HISCalc. Amount"; TempValues."Calc. Amount")
                    {
                        CaptionClass = '3,' + Rec.FieldCaption("HISCalc. Amount");
                        Editable = false;

                        trigger OnDrillDown()
                        begin
                            ReducedPSPMgt.DrillDownCalcAmount(Rec);
                        end;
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
                    field("HISExport to Handyman"; Rec."HISExport to Handyman") { }
                    field(HISExported; Rec.HISExported)
                    {
                        Editable = false;
                    }
                    field(HISOrderCategoryCode; Rec.HISOrderCategoryCode) { }
                    field("HISInstallation Site"; Rec."HISInstallation Site")
                    {
                        trigger OnDrillDown()
                        begin
                            Rec.DrillDownShipToAddress();
                        end;

                        trigger OnValidate()
                        begin
                            if Rec.Type = Rec.Type::"Begin-Total" then
                                CurrPage.Update(false);
                        end;
                    }
                }
            }
            part(DistributionMatrixPart; KVSPSADistributionMatrix)
            {
                ApplicationArea = KVSPSARPDB;
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Version No." = field("Version No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Line No." = field("Line No."),
                    Quantity = field(Quantity);
                UpdatePropagation = Both;
                Visible = GlobalPSPDistributionMatrixVisible;
            }
            part(SubFormBudgLines; KVSPSAJobBudgetForPSPView)
            {
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Version No." = field("Version No."),
                    "PSP Line No." = field("Line No.");
                UpdatePropagation = Both;
            }
            part(DistributionBudgetMatrix; KVSPSADistributionBudgetMatrix)
            {
                ApplicationArea = KVSPSARPDB;
                Provider = SubFormBudgLines;
                SubPageLink =
                    "PSP Line No." = field("PSP Line No."),
                    "Job No." = field("Job No."),
                    "Version No." = field("Version No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Line No." = field("Line No."),
                    Quantity = field(Quantity);
                UpdatePropagation = Both;
                Visible = GlobalBudgetDistributionMatrixVisible;
            }
        }
        area(FactBoxes)
        {
            part(KVSPSAJobPSPInfo; KVSPSAJobWBSHeadInfo)
            {
                Caption = 'WBS Info';
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Version No." = field("Version No.");
            }
            part(KVSPSAJobPaymPlanEntryFactbox; KVSPSAJobPaymPlanEntryFactbox)
            {
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Source Subtype" = const("PSP-Line"),
                    "Source Work Package Code" = field("No."),
                    "Source Phase Code" = field("Phase Code"),
                    "Source Task Code" = field("Task Code"),
                    "Source Step Code" = field("Step Code");
            }
            part(KVSPSATextLinesFactbox; KVSPSATextLinesFactbox)
            {
                Caption = 'WBS Line Texts';
                SubPageLink =
                    "Table Name" = const(KVSPSAJobPSPLine),
                    "Job No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Version No." = field("Version No."),
                    "Table Line" = field("Line No.");
            }
            part(PSPCommentSheetView; "KVSPSAPSP Comment Sheet View")
            {
                SubPageLink =
                    "Table Name" = const("Job PSP Line"),
                    "No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Version No." = field("Version No."),
                    "Table Line" = field("Line No.");
            }
            part(PSPLineFactBox2; "KVSPSAPSP-Line FactBox 2")
            {
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Version No." = field("Version No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Line No." = field("Line No.");
            }
            part(KVSPSAPSPLineFactBox; "KVSPSAPSP-Line FactBox")
            {
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Version No." = field("Version No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Line No." = field("Line No.");
            }
            part(KVSPSAPSPLineFactBox3; "KVSPSAPSP-Line FactBox 3")
            {
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Version No." = field("Version No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Line No." = field("Line No.");
            }
            part(BudgetLineTextFactbox; KVSPSATextLinesFactbox)
            {
                Caption = 'Budget Line Texts';
                Provider = SubFormBudgLines;
                SubPageLink =
                    "Table Name" = const("PSA Job Budgetline"),
                    "Job No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Version No." = field("Version No."),
                    "Table Line" = field("PSP Line No."),
                    "Budget Line No." = field("Line No.");
                Visible = true;
            }
            part("KVSPSAJob Budget Line FactBox"; "KVSPSAJob Budget Line FactBox")
            {
                Provider = SubFormBudgLines;
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Version No." = field("Version No."),
                    "PSP Line No." = field("PSP Line No."),
                    "Line No." = field("Line No.");
            }
            systempart(RecordLinks; Links) { }
            part(DistributionBudgetLineInfos; KVSPSABudgetDistributionInfoFB)
            {
                ApplicationArea = KVSPSARPDB;
                Provider = SubFormBudgLines;
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Work Package Code" = field("Work Package Code"),
                    "Task Code" = field("Task Code"),
                    "Step Code" = field("Step Code"),
                    "Phase Code" = field("Phase Code"),
                    "Line No." = field("Line No.");
                Visible = GlobalBudgetDistributionMatrixVisible;
            }
        }
    }
    actions
    {
        area(Navigation)
        {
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
            action(PreCursors)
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
                action(CallBeginningText)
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
                action(CallEndingText)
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
            group(Planning)
            {
                Caption = 'Planning';
                action("Distribution Entries")
                {
                    ApplicationArea = KVSPSARPDB;
                    Caption = 'Distribution Entries';
                    Image = Entries;
                    RunObject = page KVSPSADistributionEntries;
                    RunPageLink =
                        "Job No." = field("Job No."),
                        "Job Budget Name" = field("Job Budget Name"),
                        "Version No." = field("Version No."),
                        "Task Code" = field("Task Code"),
                        "Phase Code" = field("Phase Code"),
                        "Work Package Code" = field("No.");
                    RunPageView = sorting("Job No.", "Job Budget Name", "Version No.", "Work Package Code", "Task Code", "Step Code", "Phase Code", "Budget Line No.", "Starting Date");
                    ToolTip = ' ', Locked = true;
                    Visible = GlobalDistributionActive;
                }
                action(OpenPeriodFilter)
                {
                    ApplicationArea = KVSPSARPDB;
                    Caption = 'Period Filters';
                    Image = FilterLines;
                    RunObject = page KVSPSADistribPeriodFilters;
                    ToolTip = ' ', Locked = true;
                }
                action("PSP Forecast")
                {
                    ApplicationArea = KVSPSARPFC;
                    Caption = 'WBS-Forecast View';
                    Image = ResourcePlanning;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        Job: Record Job;
                    begin
                        Job.Get(Rec."Job No.");
                        Job.KVSPSAShowPSPLinesForecast();
                    end;
                }
                action("PSP Forecast w. Budget")
                {
                    ApplicationArea = KVSPSARPFC;
                    Caption = 'WBS-Forecast Budget View';
                    Image = ResourcePlanning;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        Job: Record Job;
                    begin
                        Job.Get(Rec."Job No.");
                        Job.KVSPSAShowPSPLinesForecastCombined(false);
                    end;
                }
                action("PSP Forecast w. Budget Open Lines")
                {
                    ApplicationArea = KVSPSARPFC;
                    Caption = 'WBS-Forecast Budget View (Open Work Packages)';
                    Image = ResourcePlanning;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        Job: Record Job;
                    begin
                        Job.Get(Rec."Job No.");
                        Job.KVSPSAShowPSPLinesForecastCombined(true);
                    end;
                }
            }
        }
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
            action(KVSPSACreateNewUserTask)
            {
                Caption = 'Create User Task';
                Enabled = not GlobalOpenFromJobArchived;
                Image = Task;
                Scope = Repeater;
                ToolTip = ' ', Locked = true;
                Visible = not GlobalOpenFromJobArchived;

                trigger OnAction()
                begin
                    Rec.CreateNewUserTask();
                end;
            }
            group(PSPFunctions)
            {
                Caption = 'WBS';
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
                action(CopyPSP)
                {
                    Caption = 'Copy WBS';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = CopyDocument;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        JobPSPHeader.CopyFromPSPIntoThis();
                        CurrPage.Update();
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
                action(InsertNewTemplate)
                {
                    Caption = 'Insert New Template';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = GetLines;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    var
                        JobsSetup: Record "Jobs Setup";
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        Rec.TestField("Job No.");

                        // The distribution handling of the standard page is internal to KUMAVISION project, use the standard page with active distribution
                        JobsSetup.Get();
                        JobsSetup.TestField("KVSPSA Distribution Active", false);

                        JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        JobPSPHeader.AddNewPSPPartsFromTemplate();
                        ReducedPSPMgt.Invalidate();
                    end;
                }
                action(CarryOutPositionNumbering)
                {
                    Caption = 'Assign Position Nos.';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = Indent;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        if JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.") then begin
                            JobPSPHeader.FillTotallingAndPositionNumbering(true);
                            JobPSPHeader.CalculatePrecursor();
                        end;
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
                action(Documents)
                {
                    Caption = 'Documents';
                    Image = Navigate;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.DocumentNavigate();
                    end;
                }
                action(JobBudgetActualComparison)
                {
                    Caption = 'Budget vs. Actual';
                    Image = CalculatePlan;
                    RunObject = page "KVSPSACompare PSP / actual";
                    RunPageLink =
                    "Job No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Version No." = field("Version No.");
                    ToolTip = ' ', Locked = true;
                }
                action(BudgetLinesList)
                {
                    Caption = 'Budget Line List';
                    Image = EditList;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        JobBudgetLine: Record "KVSPSA Job Budget Line";
                        BudLineMgt: Page "KVSPSAPSP Budget Lines";
                    begin
                        JobBudgetLine.FilterGroup(2);
                        JobBudgetLine.SetRange("Job No.", Rec."Job No.");
                        JobBudgetLine.SetRange("Job Budget Name", Rec."Job Budget Name");
                        JobBudgetLine.SetRange("Version No.", Rec."Version No.");
                        JobBudgetLine.FilterGroup(0);
                        BudLineMgt.SetTableView(JobBudgetLine);
                        BudLineMgt.RunModal();
                    end;
                }
                action(BudgetResources)
                {
                    Caption = 'Budgeted Resources';
                    Image = ListPage;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        BudgetOverview: Record "KVSPSABudget Overview";
                        BudgetOverviewPage: Page "KVSPSABudget Overview";
                    begin
                        Rec.TestField("Job No.");

                        BudgetOverview.Reset();
                        BudgetOverview.SetRange("Job No.", Rec."Job No.");
                        BudgetOverview.SetRange("Job Budget Name", Rec."Job Budget Name");
                        BudgetOverview.SetRange("Version No.", Rec."Version No.");
                        BudgetOverviewPage.SetTableView(BudgetOverview);
                        BudgetOverviewPage.RunModal();
                    end;
                }
                action(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    RunObject = page "KVSPSAPSP Statistics";
                    RunPageLink =
                    "Version No." = field("Version No."),
                    "Job No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name");
                    ShortcutKey = 'F7';
                    ToolTip = ' ', Locked = true;
                }
                action(ResourcePlanner)
                {
                    Caption = 'Resource Planner';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = PlanningWorksheet;
                    RunObject = page KVSPSAResourcePlanner;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;
                }
                action(PSPScheduling)
                {
                    Caption = 'WBS Scheduling';
                    Enabled = not GlobalOpenFromJobArchived;
                    Image = CalculateSimulation;
                    ToolTip = ' ', Locked = true;
                    Visible = not GlobalOpenFromJobArchived;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        JobPSPHeader.StartPSPPlanning();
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
                        JobBudgetLine.Reset();
                        JobBudgetLine.SetRange("Job No.", Rec."Job No.");
                        JobBudgetLine.SetRange("Job Budget Name", Rec."Job Budget Name");
                        JobBudgetLine.SetRange("Version No.", Rec."Version No.");
                        JobBudgetLine.SetRange("PSP Line No.", Rec."Line No.");

                        UpdateJobBudgetEntries.SetTableView(JobBudgetLine);
                        UpdateJobBudgetEntries.RunModal();
                    end;
                }
            }
            group(CreateDocuments)
            {
                Caption = 'Create Documents';
                Enabled = not GlobalOpenFromJobArchived;
                Visible = not GlobalOpenFromJobArchived;
                action(CreateSalesDocument)
                {
                    Caption = 'Create Sales Document';
                    Image = NewOrder;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        Rec.TestField("Job No.");
                        JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        if JobPSPHeader.UpdateBudgetQuantityForWBSLines() then
                            Commit(); //Commit Add in history

                        JobPSPHeader.CreateSalesDoc();
                        CurrPage.Update(false);
                    end;
                }
                action(CreatePurchaseDocument)
                {
                    Caption = 'Create Purchase Document';
                    Image = NewOrder;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        Rec.TestField("Job No.");
                        JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        JobPSPHeader.CreatePurchaseDocument();
                    end;
                }
                action(CreateTransferDocument)
                {
                    Caption = 'Create Transfer Document';
                    Image = NewOrder;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        Rec.TestField("Job No.");
                        JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        JobPSPHeader.CreateTransferDoc();
                    end;
                }
                action(CreateJobShipment)
                {
                    Caption = 'Create Project Shipment';
                    Image = NewShipment;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        Rec.TestField("Job No.");
                        JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        JobPSPHeader.CreateJobShipment();
                    end;
                }
                action(CreateJobVendorShipment)
                {
                    Caption = 'Create Project Vendor Shipment';
                    Image = NewShipment;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        Rec.TestField("Job No.");
                        JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        JobPSPHeader.CreateJobVendorShipment();
                    end;
                }
            }
            group(AdvancePaymentPlans)
            {
                Caption = '(Advance) Payment Plans';
                Enabled = not GlobalOpenFromJobArchived;
                Visible = not GlobalOpenFromJobArchived;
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
                action(PSA_CreatePayPlan)
                {
                    AccessByPermission = tabledata KVSPSAJobPaymentPlanningEntry = IM;
                    Caption = 'Update Payment Plan';
                    Image = CalculatePlanChange;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.CalcMileStonePaymentPlans(false, false);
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
            }
            group(Functions)
            {
                Caption = 'Functions';
                Enabled = not GlobalOpenFromJobArchived;
                Visible = not GlobalOpenFromJobArchived;
                action(TransferCostfrombudget)
                {
                    Caption = 'Copy from Budget';
                    Image = TraceOppositeLine;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.BudgetIntoPSPLineWithQuestion();
                        CurrPage.Update();
                    end;
                }
                action(RenumberLines)
                {
                    Caption = 'Renumber Lines';
                    Image = NumberSetup;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        if JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.") then begin
                            JobPSPHeader.RenumberWBSLines();
                            JobPSPHeader.FillTotallingAndPositionNumbering(false);
                        end;
                    end;
                }
                action(HISRefreshValues)
                {
                    Caption = 'Refresh Values';
                    Image = RefreshLines;
                    ToolTip = 'Reads the usage, commitment, sales and budget values of all WBS lines again, e.g. after documents were posted or created.';

                    trigger OnAction()
                    begin
                        ReducedPSPMgt.Invalidate();
                        CurrPage.Update(false);
                    end;
                }
                action(HISExportComparison)
                {
                    Caption = 'Compare with Standard WBS';
                    Image = CompareCOA;
                    ToolTip = 'Exports the values of all WBS lines to Excel, as the standard pages and as this page show them, with the differences.';

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        ReducedPSPMgt.ExportComparison(JobPSPHeader, Rec.GetFilter("Date Filter"));
                        ReducedPSPMgt.Invalidate();
                        CurrPage.Update(false);
                    end;
                }
                action(UpdateSumsnotinvoicedAmounts)
                {
                    Caption = 'Update Totals and Unbilled Work';
                    Image = Refresh;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                        GeneralFunctionsPSA: Codeunit "KVSPSAGeneral Functions PSA";
                    begin
                        Rec.TestField("Job No.");
                        JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        JobPSPHeader.SetFilter("Date Filter", Rec.GetFilter("Date Filter"));
                        GeneralFunctionsPSA.UpdatePSP(JobPSPHeader);
                        ReducedPSPMgt.Invalidate();
                        CurrPage.Update(false);
                    end;
                }
                action(CalcJobAccountEntries)
                {
                    ApplicationArea = KVSPSAJobAcc;
                    Caption = 'Update Project Account Entries';
                    Image = RefreshLines;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        Rec.TestField("Job No.");
                        JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        JobPSPHeader.UpdateJobAccountEntry();
                    end;
                }
                action(ICDefinition)
                {
                    ApplicationArea = KVSPSAIC;
                    Caption = 'IC Definition';
                    Image = Intercompany;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        KVSPSAJobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        KVSPSAJobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        KVSPSAJobPSPHeader.SetICPartnerInPSPLines();
                    end;
                }
                action(CalculatePrecursors)
                {
                    Caption = 'Calculate Predecessors';
                    Image = Relationship;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        KVSPSAJobPSPHeader: Record KVSPSAJobPSPHeader;
                    begin
                        KVSPSAJobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                        KVSPSAJobPSPHeader.CalculatePrecursor();
                    end;
                }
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
            }
            action(TransferValuesFromDistribution)
            {
                ApplicationArea = KVSPSARPDB;
                Caption = 'Transfer Values from Distr. for marked Lines';
                Image = TransferToLines;
                ShortcutKey = 'Ctrl+M';
                ToolTip = ' ', Locked = true;
                Visible = GlobalCalledByDistribution;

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
            group(HISHoermann)
            {
                Caption = 'Hörmann', Locked = true;
                action(HISEPlanBOMImport)
                {
                    Caption = 'EPlan Stückliste Import';
                    Image = BOMRegisters;
                    RunObject = page "HISEPlan BOM Import";
                }
                action(HISExportToHandyman)
                {
                    Caption = 'Export To Handyman';
                    Image = Export;

                    trigger OnAction()
                    var
                        Job: Record Job;
                        JobPSPLine: Record KVSPSAJobPSPLine;
                        HandymanMgt: Codeunit "HISExport Job To Handyman";
                        OrderNoText: Text;
                        TooLongOrderNo: Text;
                        TooLong: Boolean;
                        PSPExportedLbl: Label 'PSP Lines exported to Handyman';
                        PSPNotExportedLabel: Label 'None or not all PSP Lines could be exported, because the Order No %1 is longer than 20.';
                    begin
                        if not Job.Get(Rec."Job No.") then
                            exit;
                        JobPSPLine.SetRange("Job No.", Job."No.");
                        JobPSPLine.SetRange(Active, true);
                        JobPSPLine.SetRange("HISExport to Handyman", true);
                        JobPSPLine.SetRange(HISExported, false);
                        JobPSPLine.SetFilter("HISInstallation Site", '<>%1', '');
                        if JobPSPLine.FindSet() then
                            repeat
                                OrderNoText := JobPSPLine."Job No." + '-' + JobPSPLine."HISInstallation Site";
                                if StrLen(OrderNoText) <= 20 then
                                    HandymanMgt.CheckAndExportToHandyman(JobPSPLine, Job)
                                else begin
                                    TooLongOrderNo := OrderNoText;
                                    TooLong := true;
                                end;
                            until JobPSPLine.Next() = 0;
                        if GuiAllowed then
                            if TooLong then
                                Message(PSPNotExportedLabel, TooLongOrderNo)
                            else
                                Message(PSPExportedLbl);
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
                action(HISCreatePSPLinesFromSteps)
                {
                    Caption = 'Insert PSP Template for Steps', Comment = 'PSP Vorlage für Teilaktivitäten einfügen';
                    Image = Import;
                    trigger OnAction()
                    var
                        Job: Record Job;
                    begin
                        if Job.Get(Rec."Job No.") then begin
                            Job.SetRecFilter();
                            Report.RunModal(Report::HISCopyPSPTemplatePerStep, true, false, Job);
                        end;
                    end;
                }
            }
        }
        area(Reporting)
        {
            action(Print)
            {
                Caption = 'Print';
                Image = "Report";
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                var
                    JobPSPHeader: Record KVSPSAJobPSPHeader;
                begin
                    JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
                    JobPSPHeader.PrintPSP();
                end;
            }
            group(HISHoermannReports)
            {
                Caption = 'Hörmann', Locked = true;

                action(HISJobReporting)
                {
                    Caption = 'Job Reporting';
                    Image = "Report";

                    trigger OnAction()
                    var
                        Job: Record Job;
                        JobReportingMgt: Codeunit HISJobReportingMgt;
                    begin
                        Rec.TestField("Job No.");
                        Job.Get(Rec."Job No.");
                        JobReportingMgt.PrintJobReporting(Job);
                    end;
                }
                action(HISJobCosts)
                {
                    Caption = 'Job Costs';
                    Image = "Report";

                    trigger OnAction()
                    var
                        PSAJobPSPHeader: Record KVSPSAJobPSPHeader;
                        HBPPSAJobPSPCosts: Report "HISHBP PSA Job PSP Costs";
                        HISNoPSPFoundMsg: Label 'No PSP Header exists for Job %1.';
                    begin
                        PSAJobPSPHeader.SetRange("Job No.", Rec."Job No.");
                        if PSAJobPSPHeader.FindLast() then begin
                            PSAJobPSPHeader.SetRecFilter();
                            PSAJobPSPHeader.SetFilter("Date Filter", 'Q');
                            HBPPSAJobPSPCosts.SetTableView(PSAJobPSPHeader);
                            HBPPSAJobPSPCosts.RunModal();
                        end else
                            Message(HISNoPSPFoundMsg, Rec."No.");
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';

                actionref(KVSPSACreateNewUserTask_Promoted; KVSPSACreateNewUserTask) { }
                actionref(CreateSalesDocument_Promoted; CreateSalesDocument) { }
                actionref(CreatePurchaseDocument_Promoted; CreatePurchaseDocument) { }
                actionref(CreateTransferDocument_Promoted; CreateTransferDocument) { }
                actionref(CreateJobShipment_Promoted; CreateJobShipment) { }
                actionref(CreateJobVendorShipment_Promoted; CreateJobVendorShipment) { }
            }
            group(Category_Process)
            {
                Caption = 'Process';
                actionref(DeleteLine_Promoted; "Delete Line") { }
                actionref(PSPWorkPackageCard_Promoted; PSPWorkPackageCard) { }
                actionref(NewLineBefore_Promoted; NewLineBefore) { }
                actionref(NewLineAfter_Promoted; NewLineAfter) { }
                actionref(CopyPSP_Promoted; CopyPSP) { }
                actionref(CarryOutPositionNumbering_Promoted; CarryOutPositionNumbering) { }
                actionref(ClearIndenationFromLinesAction_Promoted; ClearIndenationFromLinesAction) { }
                actionref(Documents_Promoted; Documents) { }
                actionref(JobBudgetActualComparison_Promoted; JobBudgetActualComparison) { }
                actionref(BudgetLinesList_Promoted; BudgetLinesList) { }
                actionref(BudgetResources_Promoted; BudgetResources) { }
                actionref(Statistics_Promoted; Statistics) { }
                actionref(ResourcePlanner_Promoted; ResourcePlanner) { }
                actionref(PSPScheduling_Promoted; PSPScheduling) { }
                actionref(HISRefreshValues_Promoted; HISRefreshValues) { }
                actionref(UpdateSumsnotinvoicedAmounts_Promoted; UpdateSumsnotinvoicedAmounts) { }
                actionref(TransferCostFromBudget_Promoted; TransferCostfrombudget) { }
                actionref(JobBankAccounts_Promoted; JobBankAccounts) { }
            }
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref(HISJobReporting_Promoted; HISJobReporting) { }
                actionref(Print_Promoted; Print) { }
                actionref(HISJobCosts_Promoted; HISJobCosts) { }
                actionref(HISExportComparison_Promoted; HISExportComparison) { }
            }
            group(Category_Distribution)
            {
                Caption = 'Distribution';

                actionref(TransferValuesFromDistribution_Promoted; TransferValuesFromDistribution) { }
            }
            group(Category_Forecast)
            {
                Caption = 'Forecast';

                actionref("PSP Forecast_Promoted"; "PSP Forecast") { }
                actionref("PSP Forecast w. Budget_Promoted"; "PSP Forecast w. Budget") { }
            }
        }
    }

    trigger OnInit()
    begin
        SetPageCaption();
    end;

    trigger OnOpenPage()
    var
        Job: Record Job;
        JobPSPHeader: Record KVSPSAJobPSPHeader;
        SecondJobPSPHeader: Record KVSPSAJobPSPHeader;
        JobPSPLine: Record KVSPSAJobPSPLine;
        UserSetup: Record "User Setup";
    begin
        GlobalJobsSetup.Get();
        SetActivityCodeEditable();

        // The distribution of KUMAVISION project (resource planning) is not supported on this page, its functions are internal
        if GlobalJobsSetup."KVSPSA Forecast Active" then begin
            Rec.FilterGroup(2);
            JobPSPHeader.SetFilter("Job No.", Rec.GetFilter("Job No."));
            JobPSPHeader.SetFilter("Job Budget Name", Rec.GetFilter("Job Budget Name"));
            JobPSPHeader.SetFilter("Version No.", Rec.GetFilter("Version No."));
            Rec.FilterGroup(0);
            if not JobPSPHeader.FindFirst() then
                exit;

            GlobalIsOrigin := JobPSPHeader."Origin Budget";
            if GlobalIsOrigin then begin
                SecondJobPSPHeader.SetRange("Job No.", JobPSPHeader."Job No.");
                if not SecondJobPSPHeader.Find('-') then
                    exit
                else
                    if SecondJobPSPHeader.Next() = 0 then
                        exit;

                UserSetup.Get(UserId());
                CurrPage.Editable(UserSetup."KVSPSA Allow Edit Orig. Budget");
            end;
        end;

        JobPSPLine.Copy(Rec);
        JobPSPLine.FilterGroup(2);
        if JobPSPLine.GetFilter("Job No.") = '' then
            ThrowReopenPageError();

        if Job.Get(JobPSPLine.GetFilter("Job No.")) then begin
            GlobalOpenFromJobArchived := Job.KVSPSAArchived;
            if GlobalOpenFromJobArchived then
                CurrPage.Editable := false;
        end;

        JobPSPLine.FilterGroup(0);
    end;

    trigger OnClosePage()
    var
        GeneralFunctionsPSA: Codeunit "KVSPSAGeneral Functions PSA";
    begin
        GeneralFunctionsPSA.UpdateBudgetFromPSPLines(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.");
    end;

    trigger OnAfterGetRecord()
    begin
        GlobalDescriptionIndent := 0;
        GlobalDescriptionIndent := Rec.Indentation;
        GlobalShowClearIndentation := Rec.Indentation > 0;

        // Instead of FillSumLinesForPage and CalculatePurchaseLiabilityLCY of the standard page
        ReducedPSPMgt.GetValues(Rec, TempValues);
        ReducedPSPMgt.ApplyToPSPLine(Rec, TempValues);
        CalcContributionMargins();

        MySumStyle := Rec.GetLineTypeStyle(true);
        MyLineStyle := Rec.GetLineTypeStyle(false);
        GlobalTypeChosen := Rec.Type = Rec.Type::"Work Package";

        Rec.ShowShortcutDimCode(GlobalShortcutDimCode);

        SetControlsByDistribution();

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

    trigger OnAfterGetCurrRecord()
    begin
        GlobalTypeChosen := Rec.Type = Rec.Type::"Work Package";
        GlobalShowClearIndentation := Rec.Indentation > 0;
        SetControls();

        // Budget lines may have been changed in the subpage without modifying the WBS line
        if ReducedPSPMgt.RefreshBudgetValues(Rec) then begin
            ReducedPSPMgt.GetValues(Rec, TempValues);
            ReducedPSPMgt.ApplyToPSPLine(Rec, TempValues);
            CalcContributionMargins();
        end;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        ReducedPSPMgt.RestoreStoredFields(Rec);
    end;

    var
        GlobalJobsSetup: Record "Jobs Setup";
        TempValues: Record HISReducedPSPBuffer temporary;
        ReducedPSPMgt: Codeunit HISReducedPSPMgt;
        GlobalBudgetCalcEditable: Boolean;
        GlobalBudgetDistributionMatrixVisible: Boolean;
        GlobalCalledByDistribution: Boolean;
        GlobalDistributionActive: Boolean;
        GlobalIsOrigin: Boolean;
        GlobalOpenFromJobArchived: Boolean;
        GlobalPhaseEditable: Boolean;
        GlobalPSPDistributionMatrixVisible: Boolean;
        GlobalShowClearIndentation: Boolean;
        GlobalStepEditable: Boolean;
        GlobalTaskEditable: Boolean;
        GlobalTypeChosen: Boolean;
        GlobalShortcutDimCode: array[8] of Code[20];
        HISDB1: Decimal;
        HISDB1Pct: Decimal;
        HISDB2: Decimal;
        HISDB2Pct: Decimal;
        GlobalDescriptionIndent: Integer;
        MyLineStyle: Text;
        MySumStyle: Text;

    local procedure SetControls()
    begin
        GlobalBudgetCalcEditable := Rec.Type in [Rec.Type::"Work Package", Rec.Type::"Begin-Total"];
    end;

    /// <summary>
    /// Same as OnAfterGetRecord of HISKVSPSAPSPLineswithBudget, but with the budget overheads from the in-memory values
    /// instead of the FlowFields, so sum lines use the summed overheads of their work packages.
    /// </summary>
    local procedure CalcContributionMargins()
    begin
        HISDB1 := Rec."Total Price (LCY)" - TempValues.BudgetTotalCostWithOhL1LCY;
        HISDB2 := Rec."Total Price (LCY)" - TempValues.BudgetTotalCostWithOhL2LCY;
        if Rec."Total Price (LCY)" <> 0 then begin
            HISDB1Pct := HISDB1 / Rec."Total Price (LCY)" * 100;
            HISDB2Pct := HISDB2 / Rec."Total Price (LCY)" * 100;
        end else begin
            HISDB1Pct := 0;
            HISDB2Pct := 0;
        end;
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

    local procedure SetControlsByDistribution()
    begin
        if not GlobalCalledByDistribution then
            exit;

        GlobalBudgetDistributionMatrixVisible := Rec."Distribution Level Type" = Rec."Distribution Level Type"::"Budget Line";
        GlobalPSPDistributionMatrixVisible := Rec."Distribution Level Type" = Rec."Distribution Level Type"::"WBS-Line";

        if not GlobalIsOrigin then
            exit;

        if not Rec."Is Addition" then
            exit;

        GlobalJobsSetup.TestField("KVSPSA Style Additional Lines");
        MySumStyle := GlobalJobsSetup."KVSPSA Style Additional Lines";
        MyLineStyle := GlobalJobsSetup."KVSPSA Style Additional Lines";
    end;

    local procedure SetPageCaption()
    var
        Job: Record Job;
        JobPSPLine: Record KVSPSAJobPSPLine;
        GeneralFunctionsPSA: Codeunit "KVSPSAGeneral Functions PSA";
        DelimiterTxt: Label ' - ', Locked = true;
        ValueWithParenthesesTxt: Label '%1 (%2)', Locked = true, Comment = '%1 = Value, %2 = Value';
        CaptionToSetTextBuilder: TextBuilder;
    begin
        JobPSPLine.Copy(Rec);
        JobPSPLine.FilterGroup(2);
        if CurrPage.Caption() <> '' then
            GeneralFunctionsPSA.AppendToTextBuilder(CaptionToSetTextBuilder, CurrPage.Caption(), DelimiterTxt);

        if JobPSPLine.GetFilter("Job No.") <> '' then
            if (Job.Get(JobPSPLine.GetFilter("Job No."))) and (Job.Description <> '') then
                GeneralFunctionsPSA.AppendToTextBuilder(CaptionToSetTextBuilder, StrSubstNo(ValueWithParenthesesTxt, Job."No.", Job.Description), DelimiterTxt)
            else
                GeneralFunctionsPSA.AppendToTextBuilder(CaptionToSetTextBuilder, JobPSPLine.GetFilter("Job No."), DelimiterTxt);

        if JobPSPLine.GetFilter("Job Budget Name") <> '' then
            GeneralFunctionsPSA.AppendToTextBuilder(CaptionToSetTextBuilder, JobPSPLine.GetFilter("Job Budget Name"), DelimiterTxt);

        if JobPSPLine.GetFilter("Version No.") <> '' then
            GeneralFunctionsPSA.AppendToTextBuilder(CaptionToSetTextBuilder, JobPSPLine.GetFilter("Version No."), DelimiterTxt);

        if CaptionToSetTextBuilder.Length <> 0 then
            CurrPage.Caption(CaptionToSetTextBuilder.ToText());
    end;

    local procedure GetCaption(): Text
    begin
        // Same caption as HISKVSPSAPSPLineswithBudget
        Rec.CalcFields("HISJob Decription");
        exit(StrSubstNo('%1 - %2 - %3', Rec."Job No.", Rec."HISJob Decription", Rec."Version No."));
    end;

    local procedure ThrowReopenPageError()
    var
        ReopenPageMsg: Label 'You need to reopen the %1 page for customizations to take effect.', Comment = '%1 = Current Page Caption';
    begin
        if not GuiAllowed() then
            exit;

        Message(ReopenPageMsg, CurrPage.Caption());
        Error('');
    end;
}
