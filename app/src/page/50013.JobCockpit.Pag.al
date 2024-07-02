page 50013 "HISJob Cockpit"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Job Controling';
    PageType = List;
    SourceTable = Job;

    layout
    {
        area(Content)
        {
            group(HISOptions)
            {
                ShowCaption = false;
                field(UseDateFilter; UseDateFilter)
                {
                    Caption = 'Use Date Filter';

                    trigger OnValidate()
                    begin
                        if UseDateFilter then
                            Rec.SetFilter("Posting Date Filter", '%1..%2', CalcDate('<-1M>', Today), Today)
                        else
                            Rec.SetFilter("Posting Date Filter", '%1..%2', Rec."Starting Date", Rec."Ending Date");
                        SetAddFilter();
                        CurrPage.Update();
                    end;
                }
            }
            repeater(RepeaterCtrl)
            {
                Editable = false;
                field("No."; Rec."No.")
                {
                    Editable = false;
                    TableRelation = Job."No.";
                }
                field(Description; Rec.Description) { }
                field("Description 2"; Rec."Description 2")
                {
                    Visible = false;
                }
                field("Creation Date"; Rec."Creation Date")
                {
                    Visible = false;
                }
                field(Status; Rec.Status) { }
                field("Starting Date"; Rec."Starting Date") { }
                field("Ending Date"; Rec."Ending Date") { }
                field("Global Dimension 1 Code"; Rec."Global Dimension 1 Code")
                {
                    TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
                    Visible = false;
                }
                field("Global Dimension 2 Code"; Rec."Global Dimension 2 Code")
                {
                    Visible = false;
                }
                field(Blocked; Rec.Blocked)
                {
                    Visible = false;
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                    Visible = false;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    Visible = false;
                }
                field("Sell-to Name"; Rec."Sell-to Customer Name")
                {
                    Visible = false;
                }
                field("Quote Value (LCY)"; Rec."HISQuote Value (LCY)")
                {
                    BlankZero = true;
                    Visible = false;
                }
                field("Order Value LCY"; OrderValueLCY)
                {
                    BlankZero = true;
                    Caption = 'Order Value (LCY)';
                }
                field("Plan Order Value LCY"; PlanOrderValueLCY)
                {
                    BlankZero = true;
                    Caption = 'Plan Order Value (LCY)';
                    Visible = false;
                }
                field("Actual Order Value LCY"; ActualOrderValueLCY)
                {
                    BlankZero = true;
                    Caption = 'Actual Order Value (LCY)';
                }
                field("FC Order Value LCY"; ForecastOrderValueLCY)
                {
                    BlankZero = true;
                    Caption = 'FC Order Value (LCY)';
                    Visible = false;
                }
                field("Open Order Value LCY"; OpenOrderValueLCY)
                {
                    Caption = 'Open Order Value (LCY)';
                }
                field("Open Sales Amount LCY"; OpenSalesAmountLCY)
                {
                    Caption = 'Open Sales Amount (LCY)';
                }
                field("Sales Amount LCY"; SalesAmountLCY)
                {
                    Caption = 'Sales Amount (LCY)';
                }
                field("Addendum Value LCY"; AddendumValueLCY)
                {
                    BlankZero = true;
                    Caption = 'Addendum Value (LCY)';
                }
                field("Plan Bonus Value LCY"; PlanBonusValueLCY)
                {
                    BlankZero = true;
                    Caption = 'Plan Bonus Value (LCY)';
                    Visible = false;
                }
                field("Actual Bonus Value LCY"; ActualBonusValueLCY)
                {
                    BlankZero = true;
                    Caption = 'Actual Bonus Value (LCY)';
                }
                field("Plany Cost LCY"; PlanCostsLCY)
                {
                    BlankZero = true;
                    Caption = 'Plany Cost (LCY)';
                    Visible = false;
                }
                field("Actual Costs LCY"; ActualCostsLCY)
                {
                    BlankZero = true;
                    Caption = 'Actual Costs (LCY)';
                }
                field("FC Costs LCY"; ForecastCostsLCY)
                {
                    BlankZero = true;
                    Caption = 'FC Costs (LCY)';
                    Visible = false;
                }
                field("Plan Result LCY"; PlanResultLCY)
                {
                    BlankZero = true;
                    Caption = 'Plan Result (LCY)';
                    Visible = false;
                }
                field("Actual Result LCY"; ActualResultLCY)
                {
                    BlankZero = true;
                    Caption = 'Actual Result (LCY)';
                }
                field("FC Result LCY"; ForecastResultLCY)
                {
                    BlankZero = true;
                    Caption = 'FC Result (LCY)';
                    Visible = false;
                }
                field("Plan Result %"; PlanResultPerc)
                {
                    //The property BlankZero is only supported on fields of type BigInteger, Boolean, Integer, Decimal, Duration, Enum, and Option.
                    //BlankZero = true;
                    Caption = 'Plan Result (%)';
                    Visible = false;
                }
                field("Actual Result %"; ActualResultPerc)
                {
                    //The property BlankZero is only supported on fields of type BigInteger, Boolean, Integer, Decimal, Duration, Enum, and Option.
                    //BlankZero = true;
                    Caption = 'Actual Result (%)';
                }
                field("FC Result %"; ForecastResultPerc)
                {
                    //The property BlankZero is only supported on fields of type BigInteger, Boolean, Integer, Decimal, Duration, Enum, and Option.
                    //BlankZero = true;
                    Caption = 'FC Result (%)';
                    Visible = false;
                }
                field(Commitment; Commitment)
                {
                    BlankZero = true;
                    Caption = 'Commitment';
                    Visible = false;
                }
                field("Planned Commitment"; PlannedCommitment)
                {
                    BlankZero = true;
                    Caption = 'Planned Commitment';
                }
                field("Plan Qty. SoP"; PlanQty_SoP)
                {
                    BlankZero = true;
                    Caption = 'Plan Qty. SoP';
                    Visible = false;
                }
                field("Plan Total Price SoP"; PlanTotalPriceLCY_SoP)
                {
                    BlankZero = true;
                    Caption = 'Plan Total Price SoP';
                    Visible = false;
                }
                field("Actual Qty. SoP"; ActualQty_SoP)
                {
                    BlankZero = true;
                    Caption = 'Actual Qty. SoP';
                    Visible = false;
                }
                field("Actual Total Price SoP"; ActualTotalPriceLCY_SoP)
                {
                    BlankZero = true;
                    Caption = 'Actual Total Price SoP';
                    Visible = false;
                }
                field("Forecast Qty. SoP"; ForecastQty_SoP)
                {
                    BlankZero = true;
                    Caption = 'Forecast Qty. SoP';
                    Visible = false;
                }
                field("Forecast Total Price SoP"; ForecastTotalPriceLCY_SoP)
                {
                    BlankZero = true;
                    Caption = 'Forecast Total Price SoP';
                    Visible = false;
                }
                field("Plan Qty. Internal Effort"; PlanQty_IntEff)
                {
                    BlankZero = true;
                    Caption = 'Plan Qty. Internal Effort';
                    Visible = false;
                }
                field("Plan Total Price Internal Effort"; PlanTotalPriceLCY_IntEff)
                {
                    BlankZero = true;
                    Caption = 'Plan Total Price Internal Effort';
                    Visible = false;
                }
                field("Actual Qty. Internal Effort"; ActualQty_IntEff)
                {
                    BlankZero = true;
                    Caption = 'Actual Qty. Internal Effort';
                }
                field("Actual Total Price Int. Effort"; ActualTotalPriceLCY_IntEff)
                {
                    BlankZero = true;
                    Caption = 'Actual Total Price Int. Effort';
                }
                field("Forecats Qty. Internal Effort"; ForecastQty_IntEff)
                {
                    BlankZero = true;
                    Caption = 'Forecats Qty. Internal Effort';
                    Visible = false;
                }
                field("Forecats Total Price Int. Effort"; ForecastTotalPriceLCY_IntEff)
                {
                    BlankZero = true;
                    Caption = 'Forecats Total Price Int. Effort';
                    Visible = false;
                }
                field("Foreign Plan External Effort"; ForeignPlanLCY_ExtEff)
                {
                    BlankZero = true;
                    Caption = 'Foreign Plan External Effort';
                    Visible = false;
                }
                field("Foreign Actual External Effort"; ForeignActualLCY_ExtEff)
                {
                    BlankZero = true;
                    Caption = 'Foreign Actual External Effort';
                }
                field("Forecast External Effort"; ForecastLCY_ExtEff)
                {
                    BlankZero = true;
                    Caption = 'Forecast External Effort';
                    Visible = false;
                }
                field("Plan Qty. Travel Cost"; PlanQty_TravCost)
                {
                    BlankZero = true;
                    Caption = 'Plan Qty. Travel Cost';
                    Visible = false;
                }
                field("Plan Total Price Travel Cost"; PlanTotalPriceLCY_TravCost)
                {
                    BlankZero = true;
                    Caption = 'Plan Total Price Travel Cost';
                    Visible = false;
                }
                field("Actual Qty. Travel Cost"; ActualQty_TravCost)
                {
                    BlankZero = true;
                    Caption = 'Actual Qty. Travel Cost';
                }
                field("Actual Total Price Travel Cost"; ActualTotalPriceLCY_TravCost)
                {
                    BlankZero = true;
                    Caption = 'Actual Total Price Travel Cost';
                }
                field("Forecats Qty. Travel Cost"; ForecastQty_TravCost)
                {
                    BlankZero = true;
                    Caption = 'Forecats Qty. Travel Cost';
                    Visible = false;
                }
                field("Forecast Total Price Travel Cost"; ForecastTotalPriceLCY_TravCost)
                {
                    BlankZero = true;
                    Caption = 'Forecast Total Price Travel Cost';
                    Visible = false;
                }
                field("ColumnValuesDisplayed[1,1]"; ColumnValuesDisplayed[1, 1])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 1];
                }
                field("ColumnValuesDisplayed[2,1]"; ColumnValuesDisplayed[2, 1])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 1];
                }
                field("ColumnValuesDisplayed[3,1]"; ColumnValuesDisplayed[3, 1])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 1];
                }
                field("ColumnValuesDisplayed[4,1]"; ColumnValuesDisplayed[4, 1])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 1];
                }
                field("ColumnValuesDisplayed[5,1]"; ColumnValuesDisplayed[5, 1])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 1];
                }
                field("ColumnValuesDisplayed[6,1]"; ColumnValuesDisplayed[6, 1])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 1];
                }
                field("ColumnValuesDisplayed[7,1]"; ColumnValuesDisplayed[7, 1])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 1];
                }
                field("ColumnValuesDisplayed[8,1]"; ColumnValuesDisplayed[8, 1])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 1];
                }
                field("ColumnValuesDisplayed[9,1]"; ColumnValuesDisplayed[9, 1])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 1];
                }
                field("ColumnValuesDisplayed[10,1]"; ColumnValuesDisplayed[10, 1])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 1];
                }
                field("ColumnValuesDisplayed[1,2]"; ColumnValuesDisplayed[1, 2])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 2];
                }
                field("ColumnValuesDisplayed[2,2]"; ColumnValuesDisplayed[2, 2])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 2];
                }
                field("ColumnValuesDisplayed[3,2]"; ColumnValuesDisplayed[3, 2])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 2];
                }
                field("ColumnValuesDisplayed[4,2]"; ColumnValuesDisplayed[4, 2])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 2];
                }
                field("ColumnValuesDisplayed[5,2]"; ColumnValuesDisplayed[5, 2])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 2];
                }
                field("ColumnValuesDisplayed[6,2]"; ColumnValuesDisplayed[6, 2])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 2];
                }
                field("ColumnValuesDisplayed[7,2]"; ColumnValuesDisplayed[7, 2])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 2];
                }
                field("ColumnValuesDisplayed[8,2]"; ColumnValuesDisplayed[8, 2])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 2];
                }
                field("ColumnValuesDisplayed[9,2]"; ColumnValuesDisplayed[9, 2])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 2];
                }
                field("ColumnValuesDisplayed[10,2]"; ColumnValuesDisplayed[10, 2])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 2];
                }
                field("ColumnValuesDisplayed[1,3]"; ColumnValuesDisplayed[1, 3])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 3];
                }
                field("ColumnValuesDisplayed[2,3]"; ColumnValuesDisplayed[2, 3])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 3];
                }
                field("ColumnValuesDisplayed[3,3]"; ColumnValuesDisplayed[3, 3])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 3];
                }
                field("ColumnValuesDisplayed[4,3]"; ColumnValuesDisplayed[4, 3])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 3];
                }
                field("ColumnValuesDisplayed[5,3]"; ColumnValuesDisplayed[5, 3])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 3];
                }
                field("ColumnValuesDisplayed[6,3]"; ColumnValuesDisplayed[6, 3])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 3];
                }
                field("ColumnValuesDisplayed[7,3]"; ColumnValuesDisplayed[7, 3])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 3];
                }
                field("ColumnValuesDisplayed[8,3]"; ColumnValuesDisplayed[8, 3])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 3];
                }
                field("ColumnValuesDisplayed[9,3]"; ColumnValuesDisplayed[9, 3])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 3];
                }
                field("ColumnValuesDisplayed[10,3]"; ColumnValuesDisplayed[10, 3])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 3];
                }
                field("ColumnValuesDisplayed[1,4]"; ColumnValuesDisplayed[1, 4])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 4];
                }
                field("ColumnValuesDisplayed[2,4]"; ColumnValuesDisplayed[2, 4])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 4];
                }
                field("ColumnValuesDisplayed[3,4]"; ColumnValuesDisplayed[3, 4])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 4];
                }
                field("ColumnValuesDisplayed[4,4]"; ColumnValuesDisplayed[4, 4])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 4];
                }
                field("ColumnValuesDisplayed[5,4]"; ColumnValuesDisplayed[5, 4])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 4];
                }
                field("ColumnValuesDisplayed[6,4]"; ColumnValuesDisplayed[6, 4])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 4];
                }
                field("ColumnValuesDisplayed[7,4]"; ColumnValuesDisplayed[7, 4])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 4];
                }
                field("ColumnValuesDisplayed[8,4]"; ColumnValuesDisplayed[8, 4])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 4];
                }
                field("ColumnValuesDisplayed[9,4]"; ColumnValuesDisplayed[9, 4])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 4];
                }
                field("ColumnValuesDisplayed[10,4]"; ColumnValuesDisplayed[10, 4])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 4];
                }
                field("ColumnValuesDisplayed[1,5]"; ColumnValuesDisplayed[1, 5])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 5];
                }
                field("ColumnValuesDisplayed[2,5]"; ColumnValuesDisplayed[2, 5])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 5];
                }
                field("ColumnValuesDisplayed[3,5]"; ColumnValuesDisplayed[3, 5])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 5];
                }
                field("ColumnValuesDisplayed[4,5]"; ColumnValuesDisplayed[4, 5])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 5];
                }
                field("ColumnValuesDisplayed[5,5]"; ColumnValuesDisplayed[5, 5])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 5];
                }
                field("ColumnValuesDisplayed[6,5]"; ColumnValuesDisplayed[6, 5])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 5];
                }
                field("ColumnValuesDisplayed[7,5]"; ColumnValuesDisplayed[7, 5])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 5];
                }
                field("ColumnValuesDisplayed[8,5]"; ColumnValuesDisplayed[8, 5])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 5];
                }
                field("ColumnValuesDisplayed[9,5]"; ColumnValuesDisplayed[9, 5])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 5];
                }
                field("ColumnValuesDisplayed[10,5]"; ColumnValuesDisplayed[10, 5])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 5];
                }
                field("ColumnValuesDisplayed[1,6]"; ColumnValuesDisplayed[1, 6])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 6];
                }
                field("ColumnValuesDisplayed[2,6]"; ColumnValuesDisplayed[2, 6])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 6];
                }
                field("ColumnValuesDisplayed[3,6]"; ColumnValuesDisplayed[3, 6])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 6];
                }
                field("ColumnValuesDisplayed[4,6]"; ColumnValuesDisplayed[4, 6])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 6];
                }
                field("ColumnValuesDisplayed[5,6]"; ColumnValuesDisplayed[5, 6])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 6];
                }
                field("ColumnValuesDisplayed[6,6]"; ColumnValuesDisplayed[6, 6])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 6];
                }
                field("ColumnValuesDisplayed[7,6]"; ColumnValuesDisplayed[7, 6])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 6];
                }
                field("ColumnValuesDisplayed[8,6]"; ColumnValuesDisplayed[8, 6])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 6];
                }
                field("ColumnValuesDisplayed[9,6]"; ColumnValuesDisplayed[9, 6])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 6];
                }
                field("ColumnValuesDisplayed[10,6]"; ColumnValuesDisplayed[10, 6])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 6];
                }
                field("ColumnValuesDisplayed[1,7]"; ColumnValuesDisplayed[1, 7])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 7];
                }
                field("ColumnValuesDisplayed[2,7]"; ColumnValuesDisplayed[2, 7])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 7];
                }
                field("ColumnValuesDisplayed[3,7]"; ColumnValuesDisplayed[3, 7])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 7];
                }
                field("ColumnValuesDisplayed[4,7]"; ColumnValuesDisplayed[4, 7])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 7];
                }
                field("ColumnValuesDisplayed[5,7]"; ColumnValuesDisplayed[5, 7])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 7];
                }
                field("ColumnValuesDisplayed[6,7]"; ColumnValuesDisplayed[6, 7])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 7];
                }
                field("ColumnValuesDisplayed[7,7]"; ColumnValuesDisplayed[7, 7])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 7];
                }
                field("ColumnValuesDisplayed[8,7]"; ColumnValuesDisplayed[8, 7])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 7];
                }
                field("ColumnValuesDisplayed[9,7]"; ColumnValuesDisplayed[9, 7])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 7];
                }
                field("ColumnValuesDisplayed[10,7]"; ColumnValuesDisplayed[10, 7])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 7];
                }
                field("ColumnValuesDisplayed[1,8]"; ColumnValuesDisplayed[1, 8])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 8];
                }
                field("ColumnValuesDisplayed[2,8]"; ColumnValuesDisplayed[2, 8])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 8];
                }
                field("ColumnValuesDisplayed[3,8]"; ColumnValuesDisplayed[3, 8])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 8];
                }
                field("ColumnValuesDisplayed[4,8]"; ColumnValuesDisplayed[4, 8])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 8];
                }
                field("ColumnValuesDisplayed[5,8]"; ColumnValuesDisplayed[5, 8])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 8];
                }
                field("ColumnValuesDisplayed[6,8]"; ColumnValuesDisplayed[6, 8])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 8];
                }
                field("ColumnValuesDisplayed[7,8]"; ColumnValuesDisplayed[7, 8])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 8];
                }
                field("ColumnValuesDisplayed[8,8]"; ColumnValuesDisplayed[8, 8])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 8];
                }
                field("ColumnValuesDisplayed[9,8]"; ColumnValuesDisplayed[9, 8])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 8];
                }
                field("ColumnValuesDisplayed[10,8]"; ColumnValuesDisplayed[10, 8])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 8];
                }
                field("ColumnValuesDisplayed[1,9]"; ColumnValuesDisplayed[1, 9])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[1, 9];
                }
                field("ColumnValuesDisplayed[2,9]"; ColumnValuesDisplayed[2, 9])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[2, 9];
                }
                field("ColumnValuesDisplayed[3,9]"; ColumnValuesDisplayed[3, 9])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[3, 9];
                }
                field("ColumnValuesDisplayed[4,9]"; ColumnValuesDisplayed[4, 9])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[4, 9];
                }
                field("ColumnValuesDisplayed[5,9]"; ColumnValuesDisplayed[5, 9])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[5, 9];
                }
                field("ColumnValuesDisplayed[6,9]"; ColumnValuesDisplayed[6, 9])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[6, 9];
                }
                field("ColumnValuesDisplayed[7,9]"; ColumnValuesDisplayed[7, 9])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[7, 9];
                }
                field("ColumnValuesDisplayed[8,9]"; ColumnValuesDisplayed[8, 9])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[8, 9];
                }
                field("ColumnValuesDisplayed[9,9]"; ColumnValuesDisplayed[9, 9])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[9, 9];
                }
                field("ColumnValuesDisplayed[10,9]"; ColumnValuesDisplayed[10, 9])
                {
                    BlankZero = true;
                    CaptionClass = '1,5,,' + ColumnTextDisplayed[10, 9];
                }
            }
        }
        area(FactBoxes)
        {
            part(Control60187; "KVSPSAJob FactBox")
            {
                SubPageLink = "No." = field("No.");
            }
            part(Control60190; KVSPSAADVJobAdvanceFactbox)
            {
                SubPageLink = "HISVT Job No." = field("No.");
                Visible = false;
            }
            part(Control60193; "Job No. of Prices FactBox")
            {
                SubPageLink = "No." = field("No.");
                Visible = false;
            }
            part(Control60192; "Job WIP/Recognition FactBox")
            {
                SubPageLink = "No." = field("No.");
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Job")
            {
                Caption = '&Job';
                Image = Job;
                action("Excel Export")
                {
                    Caption = 'Excel Export';
                    Image = Excel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    trigger OnAction()
                    var
                        JobLoc: Record Job;
                    begin
                        JobLoc.CopyFilters(Rec);
                        Report.RunModal(Report::"HISJob Control 2 Excel", true, false, JobLoc);
                    end;
                }
                action(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = page "KVSPSAJob Statistics PSA";
                    RunPageLink =
                        "No." = field("No."),
                        "Resource Filter" = field("Resource Filter"),
                        "Posting Date Filter" = field("Posting Date Filter"),
                        "KVSPSAPhase Filter" = field("KVSPSAPhase Filter"),
                        "KVSPSATask Filter" = field("KVSPSATask Filter"),
                        "KVSPSAStep Filter" = field("KVSPSAStep Filter"),
                        "Resource Gr. Filter" = field("Resource Gr. Filter");
                    ShortcutKey = 'F7';
                }
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = page "Comment Sheet";
                    RunPageLink =
                        "Table Name" = const(Job),
                         "No." = field("No.");
                }
                action("<Action5025857>")
                {
                    Caption = '&Beginning Text';
                    Image = BeginningText;

                    trigger OnAction()
                    begin
                        // TODO next Project
                        // Rec.KVSPSAShowPSPTextLinesForJob(Enum::KVSKBATextPosition::"Previous Text");
                    end;
                }
                action("<Action5025858>")
                {
                    Caption = '&Ending Text';
                    Image = EndingText;

                    trigger OnAction()
                    begin
                        // TODO next Project
                        // Rec.KVSPSAShowPSPTextLinesForJob(Enum::KVSKBATextPosition::"After Text");
                    end;
                }
                group(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action("Dimensions-Single")
                    {
                        Caption = 'Dimensions-Single';
                        Image = Dimensions;
                        RunObject = page "Default Dimensions";
                        RunPageLink = "Table ID" = const(167),
       "No." = field("No.");
                        ShortcutKey = 'Shift+Ctrl+D';
                    }
                    action("Dimensions-&Multiple")
                    {
                        Caption = 'Dimensions-&Multiple';
                        Image = DimensionSets;

                        trigger OnAction()
                        var
                            Job: Record Job;
                            DefaultDimensionsMultipleLoc: Page "Default Dimensions-Multiple";
                        begin
                            CurrPage.SetSelectionFilter(Job);
                            DefaultDimensionsMultipleLoc.SetMultiRecord(Job, Rec.FieldNo("No."));
                            DefaultDimensionsMultipleLoc.RunModal();
                        end;
                    }
                }
                group("E&ntries")
                {
                    Caption = 'E&ntries';
                    Image = Entries;
                    action("Ledger E&ntries")
                    {
                        Caption = 'Ledger E&ntries';
                        Image = JobLedger;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = page "Job Ledger Entries";
                        RunPageLink = "Job No." = field("No.");
                        RunPageView = sorting("Job No.", "Posting Date");
                        ShortcutKey = 'Ctrl+F7';
                    }
                    action("Time Ledger Entries")
                    {
                        Caption = 'Time Ledger Entries';
                        Image = JobLedger;
                        RunObject = page "KVSPSAJob-Time Ledger Entries";
                        RunPageLink = "Job No." = field("No.");
                    }
                    action("Invoice Ledger Entry")
                    {
                        Caption = 'Invoice Ledger Entry';
                        Image = Entry;
                        RunObject = page KVSPSAPostedInvoiceLedgEntries;
                        RunPageLink = "Job No." = field("No.");
                        RunPageView = sorting("Job No.");
                    }
                    action("Job Evaluation Entries")
                    {
                        Caption = 'Job Evaluation Entries';
                        Image = WIPEntries;
                        RunObject = page "KVSPSAJob Evaluation Entries";
                        RunPageLink = "Job No." = field("No.");
                        RunPageView = sorting("Job No.", "Posting Date");
                    }
                }
                action("Change Log")
                {
                    Caption = 'Change Log';
                    Image = ChangeLog;

                    trigger OnAction()
                    begin
                        Rec.HISShowChangeLogEntries();
                    end;
                }
                action("Sales Doc - Job Budget-Changing Log")
                {
                    Caption = 'Sales Doc - Job Budget-Changing Log';
                    Image = ChangeLog;
                    RunObject = page KVSPSASalesJobBudgetChangLog;
                    RunPageLink = "Job No." = field("No.");
                    RunPageMode = View;
                    RunPageView = sorting("Job No.", "Changing Date");
                }
                action("Interaction Log E&ntries")
                {
                    Caption = 'Interaction Log E&ntries';
                    Image = InteractionLog;
                    RunObject = page "Interaction Log Entries";
                    RunPageLink = "KVSPSAJob No." = field("No.");
#pragma warning disable AL0254
                    RunPageView = sorting("KVSPSAJob No.", Date);
#pragma warning restore AL0254
                }
                action("D&ocuments")
                {
                    Caption = 'D&ocuments';
                    Image = Navigate;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        // TODO New Project
                        // Rec.KVSPSADocumentNavigate();
                    end;
                }
                action(Steps)
                {
                    Caption = 'Steps';
                    Image = "1099Form";
                    RunObject = page KVSPSASteps;
                    RunPageLink = "Job No." = field("No.");
                }
                group("&Job Evaluation")
                {
                    Caption = '&Job Evaluation';
                    Image = WIP;
                    action("&Progress")
                    {
                        Caption = '&Progress';
                        Image = WIP;
                        RunObject = page "KVSPSAJob Progress";
                        RunPageLink = "Job No." = field("No.");
                    }
                    action("Job &Evaluation Books")
                    {
                        Caption = 'Job &Evaluation Books';
                        Image = DepreciationBooks;
                        RunObject = page "KVSPSAJob Evaluation Books";
                        RunPageLink = "Job No." = field("No.");
                    }
                    action("JobE&valuation")
                    {
                        Caption = 'JobE&valuation';
                        Image = WIP;
                        RunObject = page "KVSPSAJob Evaluation";
                        RunPageLink = "No." = field("No.");
                    }
                    action("Evaluation &Templates")
                    {
                        Caption = 'Evaluation &Templates';
                        Image = Template;
                        RunObject = page "KVSPSAJob Evaluation Template";
                        RunPageLink = "Job No." = field("No.");
                        RunPageView = sorting("Job No.", "Evaluation Book Code", "Posting Period");
                    }
                    action("&Posted Evaluation Templates")
                    {
                        Caption = '&Posted Evaluation Templates';
                        Image = PostingEntries;
                        RunObject = page KVSPSAPostedJobEvalTemplatList;
                        RunPageLink = "Job No." = field("No.");
                        RunPageView = sorting("Job No.", "Evaluation Book Code", "Posting Period");
                    }
                }
                separator(Action60064) { }
                action("C&ontacts")
                {
                    Caption = 'C&ontacts';
                    Image = ContactPerson;
                    RunObject = page "KVSPSAJob Contacts";
                    RunPageLink = "Job No." = field("No.");
                }
                action("Job-Team")
                {
                    Caption = 'Job-Team';
                    Image = Users;
                    RunObject = page "KVSPSAJob Team Setup";
                    RunPageLink = "Job No." = field("No.");
                }
                action("Budget To-dos")
                {
                    Caption = 'Budget To-dos';
                    Image = TaskList;

                    trigger OnAction()
                    var
                        PageBudgetLinesWithToDoLoc: Page "KVSPSABudget Lines with To-do";
                    begin
                        Clear(PageBudgetLinesWithToDoLoc);
                        //TODO New PSA
                        //PageBudgetLinesWithToDoLoc.DefJobNo(Rec."No.");
                        PageBudgetLinesWithToDoLoc.RunModal();
                    end;
                }
                action("Job IC Partners")
                {
                    Caption = 'Job IC Partners';
                    Image = IntercompanyOrder;
                    RunObject = page "KVSPSAJob IC Partners";
                    RunPageLink = "Job No." = field("No.");
                }
                action(KVSADVAdvancePaymentPlan)
                {
                    ApplicationArea = KVSADVS;
                    Caption = 'Advance Planning';
                    Image = PaymentDays;
                    ToolTip = 'Shows all sales-side Advance Payment Planning Charts related to this job where you can plan and create Advance Invoices.';

                    trigger OnAction()
                    var
                        AdvanceChain: Record KVSADVAdvanceChain;
                        KVSADVAdvanceChainMgtBase: Codeunit KVSADVAdvanceChainMgtBase;
                        JobIntegrationSales: Codeunit KVSADVJobIntegrationSales;
                    begin
                        Rec.TestField("KVSADVAdvance Chain No.");

                        JobIntegrationSales.FilterAllAdvanceChainsRelatedToJob(Rec."No.", KVSADVSourceAccountTypeFilter::Customer, true, AdvanceChain);
                        KVSADVAdvanceChainMgtBase.OpenAdvancePlanningChartForMultipleAdvChains(AdvanceChain);
                    end;
                }
                action("Payment Plan")
                {
                    Caption = 'Payment Plan';
                    Image = PaymentDays;

                    trigger OnAction()
                    var
                        formJobPaymPlanChart: Page KVSPSAJobPaymentPlanningChart;
                    begin
                        formJobPaymPlanChart.SetJob(Rec);
                        formJobPaymPlanChart.RunModal();
                        Clear(formJobPaymPlanChart);
                    end;
                }
            }
            group("&Prices")
            {
                Caption = '&Prices';
                Image = Price;
                action("IC Partner Resource Prices")
                {
                    Caption = 'IC Partner Resource Prices';
                    Image = SalesPrices;
                    RunObject = page KVSPSAJobICPartnerResourcePric;
                    RunPageLink = "Job No." = field("No.");
                }
            }
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;
                Enabled = false;
                Visible = false;
                action(JobAdditionRates)
                {
                    Caption = 'Job Addition Rates';
                    Enabled = false;
                    Image = LineDiscount;
                    RunObject = page HISJobAdditionRates;
                    RunPageLink = JobNo = field("No.");
                    RunPageView = sorting(JobNo, AdditionCode, GeneralProductPostingGroup, StartingDate);
                    Visible = false;
                }
            }
        }
        area(Processing)
        {
            group("Plan&ning")
            {
                Caption = 'Plan&ning';
                Image = Planning;
                action(PSP)
                {
                    Caption = 'PSP';
                    Image = ResourcePlanning;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortcutKey = 'Shift+F9';

                    trigger OnAction()
                    begin
                        Rec.KVSPSAShowPSP();
                    end;
                }
                action("PSP (List)")
                {
                    Caption = 'PSP (List)';
                    Image = ResourcePlanning;
                    RunObject = page "KVSPSA Job PSP List";
                    RunPageLink = "Job No." = field("No.");
                }
                action("PSP with budget &view")
                {
                    Caption = 'PSP with budget &view';
                    Image = ProdBOMMatrixPerVersion;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.KVSPSAShowPSPWithBudget(false);
                    end;
                }
                action("PSP with budget (Active Positions only)")
                {
                    Caption = 'PSP with budget (Active Positions only)';
                    Image = ProdBOMMatrixPerVersion;
                    trigger OnAction()
                    begin
                        Rec.KVSPSAShowPSPWithBudget(true);
                    end;
                }
                action("PSP Scheduling")
                {
                    Caption = 'PSP Scheduling';
                    Image = CalculateSimulation;
                    trigger OnAction()
                    begin
                        // TODO new PSA
                        // Rec.KVSPSAStartPSPPlanning;
                    end;
                }
                action("&Job Budget / Actual Comparison")
                {
                    Caption = '&Job Budget / Actual Comparison';
                    Image = CalculatePlan;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        // TODO new PSA
                        // Rec.KVSPSAShowPSPCompare;
                    end;
                }
                action("Budget To-Dos Overview")
                {
                    Caption = 'Budget To-Dos Overview';
                    Image = TaskList;

                    trigger OnAction()
                    var
                        PagePSPJobBudToDoOverviewLoc: Page KVSPSAPSPJobBudgetToDoOverview;
                    begin
                        Clear(PagePSPJobBudToDoOverviewLoc);
                        //TODO New PSA
                        // PagePSPJobBudToDoOverviewLoc.DefJobNo(Rec."No.");
                        PagePSPJobBudToDoOverviewLoc.RunModal();
                    end;
                }
                action("Budg. Resources")
                {
                    Caption = 'Budg. Resources';
                    Image = ListPage;
                    trigger OnAction()
                    var
                        BudgetOverviewLoc: Record "KVSPSABudget Overview";
                        PSAJobPSPHeaderLoc: Record KVSPSAJobPSPHeader;
                        BudgetOverviewPageLoc: Page "KVSPSABudget Overview";
                    begin
                        Rec.TestField("No.");
                        PSAJobPSPHeaderLoc.Reset();
                        PSAJobPSPHeaderLoc.SetRange("Job No.", Rec."No.");
                        PSAJobPSPHeaderLoc.SetRange(Active, true);
                        if PSAJobPSPHeaderLoc.IsEmpty then
                            Error(C_PSA_NoActivePSPErr);

                        Rec.CalcFields("KVSPSAActive Job Budget Name", "KVSPSAActive Version No.");
                        BudgetOverviewLoc.Reset();
                        BudgetOverviewLoc.SetRange("Job No.", Rec."No.");
                        BudgetOverviewLoc.SetRange("Job Budget Name", Rec."KVSPSAActive Job Budget Name");
                        BudgetOverviewLoc.SetRange("Version No.", Rec."KVSPSAActive Version No.");
                        BudgetOverviewPageLoc.SetTableView(BudgetOverviewLoc);
                        BudgetOverviewPageLoc.RunModal();
                    end;
                }
                action("Job Budget Calc. Defaults")
                {
                    Caption = 'Job Budget Calc. Defaults';
                    Image = CalculatePlanChange;
                    RunObject = page KVSPSAJobBudgetCalcDefaults;
                    RunPageLink = "Job No." = field("No.");
                }
                action("Capacity Plan")
                {
                    Caption = 'Capacity Plan';
                    Image = WorkCenterLoad;
                    RunObject = page "KVSPSARes. Capacity Plan";
                }
                action("Complete Jobs/Create Closing Invoice")
                {
                    Caption = 'Complete Jobs/Create Closing Invoice';
                    Image = ChangeStatus;
                    RunObject = report HISCompleteJobsCreateClsgInv;
                    RunPageOnRec = true;
                }
            }
        }
        area(Reporting)
        {
            action("Job Master Data List")
            {
                Caption = 'Job Master Data List';
                Image = "Report";

                trigger OnAction()
                begin
                    // TODO new Psa
                    // Rec.KVSPSAPrintMasterData;
                end;
            }
            action("<Action1903103106>")
            {
                Caption = 'Not invoiced Job Ledger Entry';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    // TODO new Psa
                    // Rec.KVSPSAPrintEffortToInvoice;
                end;
            }
            action("Item Requirements")
            {
                Caption = 'Item Requirements';
                Image = "Report";

                trigger OnAction()
                begin
                    // TODO new Psa
                    // Rec.KVSPSAPrintItemRequirements;
                end;
            }
            action("Job - Differing Quantities")
            {
                Caption = 'Job - Differing Quantities';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    // TODO new Psa
                    // Rec.KVSPSAPrintJobNotReleased;
                end;
            }
            action("Job Plan / Actual Comparison")
            {
                Caption = 'Job Plan / Actual Comparison';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    // TODO new Psa
                    // Rec.KVSPSAPrintJobComparison;
                end;
            }
            action("<Action5025876>")
            {
                Caption = 'Job Controlling Overview';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    // TODO new Psa
                    // Rec.KVSPSAPrintJobControllingOverview;
                end;
            }
            action(Projektauswertung)
            {
                Caption = 'Projektauswertung';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                var
                    JobLoc: Record Job;
                begin
                    Rec.TestField("No.");
                    JobLoc := Rec;
                    JobLoc.SetRecFilter();
                    Report.RunModal(Report::"HISJob Reporting", true, false, JobLoc);
                end;
            }
            group(HISHoermann)
            {
                Caption = 'Hörmann', Locked = true;
                action(DirectoryContrMgt)
                {
                    Caption = 'Directory Folder Construction Management';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
                action(ProjectLabelConstr)
                {
                    Caption = 'Project label construction folder';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
                action(OrderOpening)
                {
                    Caption = 'Order opening';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        JobLoc: Record Job;
                    begin
                        Rec.TestField("No.");
                        JobLoc := Rec;
                        JobLoc.SetRecFilter();
                        Report.RunModal(Report::"HISOrder Opening", true, false, JobLoc);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetAddFilter();
    end;

    trigger OnAfterGetRecord()
    begin
        JobReportingSetup.Get();
        if not UseDateFilter then
            Rec.SetFilter("Posting Date Filter", '%1..%2', Rec."Starting Date", Rec."Ending Date")
        else
            Rec.SetFilter("Posting Date Filter", Rec.GetFilter("Posting Date Filter"));
        if Rec.GetRangeMax("Posting Date Filter") = 0D then
            Rec.SetFilter("Posting Date Filter", Format(Rec.GetRangeMin("Posting Date Filter")) + '..' + Format(DMY2Date(31, 12, Date2DMY(WorkDate(), 3))));
        SetAddFilter();
        // TODO new Project
        // Rec.KVSPSACalcBudgetIndicators;
        // Rec.KVSPSACalcProfitIndicators;

        EntryNo := 1;
        EffortRangeBuffer.DeleteAll(false);
        EffortTypeInternalBuffer.DeleteAll(false);
        EffortTypeExternalBuffer.DeleteAll(false);
        EffortTypeTravelCostBuffer.DeleteAll(false);

        // Auftragseingang
        OrderValueLCY := JobStatisticMgt.CalcOrderValueLCY(Rec, Enum::HISOrderValueAmountType::Base, DateFilter);
        AddendumValueLCY := JobStatisticMgt.CalcOrderValueLCY(Rec, Enum::HISOrderValueAmountType::Addendum, DateFilter);

        // Offene Bestellungen
        // dako++
        OpenOrderValueLCY := CalcOpenOrderValueLCY(Rec."No.");
        // dako--
        // HIS081.dako++
        // Offener Rechnungsbetrag
        OpenSalesAmountLCY := CalcOpenSalesAmtLCY(Rec."No.");
        SalesAmountLCY := CalcSalesAmtLCY(Rec."No.");
        // HIS081.dako--

        // Kenngrößen
        // - Plan
        // PlanOrderValueLCY := OrderValueLCY;
        PlanOrderValueLCY := OrderValueLCY + AddendumValueLCY;
        PlanBonusValueLCY := CalcBonusValuePlanLCY(Rec);
        PlanCostsLCY := -CalcPlanCosts(Rec);
        CalcResult(PlanOrderValueLCY, PlanCostsLCY, PlanResultLCY, PlanResultPerc);

        // - Ist
        ActualOrderValueLCY := -JobStatisticMgt.CalcActualOrderValue(Rec, DateFilter, true);
        ActualBonusValueLCY := -CalcBonusValueActualLCY(Rec);
        ActualCostsLCY := -CalcActualCosts(Rec);
        // HIS062.dako++
        if JobReportingSetup."Calc Actual Result from Plan" then
            CalcResult(PlanOrderValueLCY, ActualCostsLCY, ActualResultLCY, ActualResultPerc)
        else
            // HIS062.dako--
            CalcResult(ActualOrderValueLCY, ActualCostsLCY, ActualResultLCY, ActualResultPerc);

        if GetJobForecast(Rec) then begin
            ForecastOrderValueLCY := CalcForecastOrderValue();
            ForecastCostsLCY := -CalcForecastCosts();
            CalcResult(ForecastOrderValueLCY, ForecastCostsLCY, ForecastResultLCY, ForecastResultPerc);
        end else begin
            ForecastCostsLCY := 0;
            ForecastOrderValueLCY := 0;
            ForecastResultLCY := 0;
            ForecastResultPerc := '';
        end;

        CreateSoPBuffer(Rec);
        CreateEffortBuffers(Rec);
        Commitment := -Rec."HISPurchLiability w OH.L2(LCY)";
        PlannedCommitment := CalcPlannedCommitment(Rec);
        EffortRangeBuffer.SetRange(Type, Enum::HISPerformanceType::SectionOfPerformance);
        EffortRangeBuffer.CalcSums("Plan Qty.", "Plan Unit Cost (LCY)",
            "Plan Total Cost (LCY)",
            "Actual Qty.",
            "Actual Unit Cost (LCY)",
            "Actual Total Cost (LCY)",
            "Forecast Qty.",
            "Forecast Unit Cost (LCY)",
            "Forecast Total Cost (LCY)");
        PlanQty_SoP := EffortRangeBuffer."Plan Qty.";
        PlanUnitPriceLCY_SoP := EffortRangeBuffer."Plan Unit Cost (LCY)";
        PlanTotalPriceLCY_SoP := EffortRangeBuffer."Plan Total Cost (LCY)";
        ActualQty_SoP := EffortRangeBuffer."Actual Qty.";
        ActualUnitPriceLCY_SoP := EffortRangeBuffer."Actual Unit Cost (LCY)";
        ActualTotalPriceLCY_SoP := EffortRangeBuffer."Actual Total Cost (LCY)";
        ForecastQty_SoP := EffortRangeBuffer."Forecast Qty.";
        ForecastUnitPriceLCY_SoP := EffortRangeBuffer."Forecast Unit Cost (LCY)";
        ForecastTotalPriceLCY_SoP := EffortRangeBuffer."Forecast Total Cost (LCY)";

        EffortTypeInternalBuffer.SetRange(Type, Enum::HISPerformanceType::InHouseEffort);
        EffortTypeInternalBuffer.CalcSums("Plan Qty.", "Plan Unit Cost (LCY)",
            "Plan Total Cost (LCY)",
            "Actual Qty.",
            "Actual Unit Cost (LCY)",
            "Actual Total Cost (LCY)",
            "Forecast Qty.",
            "Forecast Unit Cost (LCY)",
            "Forecast Total Cost (LCY)");
        PlanQty_IntEff := EffortTypeInternalBuffer."Plan Qty.";
        PlanUnitPriceLCY_IntEff := EffortTypeInternalBuffer."Plan Unit Cost (LCY)";
        PlanTotalPriceLCY_IntEff := EffortTypeInternalBuffer."Plan Total Cost (LCY)";
        ActualQty_IntEff := EffortTypeInternalBuffer."Actual Qty.";
        ActualUnitPriceLCY_IntEff := EffortTypeInternalBuffer."Actual Unit Cost (LCY)";
        ActualTotalPriceLCY_IntEff := EffortTypeInternalBuffer."Actual Total Cost (LCY)";
        ForecastQty_IntEff := EffortTypeInternalBuffer."Forecast Qty.";
        ForecastUnitPriceLCY_IntEff := EffortTypeInternalBuffer."Forecast Unit Cost (LCY)";
        ForecastTotalPriceLCY_IntEff := EffortTypeInternalBuffer."Forecast Total Cost (LCY)";

        EffortTypeExternalBuffer.SetRange(Type, Enum::HISPerformanceType::ExternalEffort);
        EffortTypeExternalBuffer.CalcSums("Plan Qty.", "Plan Unit Cost (LCY)",
                   "Plan Total Cost (LCY)",
                   "Actual Total Cost (LCY)",
                   "Forecast Total Cost (LCY)");
        ForeignPlanLCY_ExtEff := EffortTypeExternalBuffer."Plan Total Cost (LCY)";
        ForeignActualLCY_ExtEff := EffortTypeExternalBuffer."Actual Total Cost (LCY)";
        ForecastLCY_ExtEff := EffortTypeExternalBuffer."Forecast Total Cost (LCY)";

        EffortTypeTravelCostBuffer.SetRange(Type, Enum::HISPerformanceType::TravelCost);
        EffortTypeTravelCostBuffer.CalcSums("Plan Qty.", "Plan Unit Cost (LCY)",
            "Plan Total Cost (LCY)",
            "Actual Qty.",
            "Actual Unit Cost (LCY)",
            "Actual Total Cost (LCY)",
            "Forecast Qty.",
            "Forecast Unit Cost (LCY)",
            "Forecast Total Cost (LCY)");
        PlanQty_TravCost := EffortTypeTravelCostBuffer."Plan Qty.";
        PlanUnitPriceLCY_TravCost := EffortTypeTravelCostBuffer."Plan Unit Cost (LCY)";
        PlanTotalPriceLCY_TravCost := EffortTypeTravelCostBuffer."Plan Total Cost (LCY)";
        ActualQty_TravCost := EffortTypeTravelCostBuffer."Actual Qty.";
        ActualUnitPriceLCY_TravCost := EffortTypeTravelCostBuffer."Actual Unit Cost (LCY)";
        ActualTotalPriceLCY_TravCost := EffortTypeTravelCostBuffer."Actual Total Cost (LCY)";
        ForecastQty_TravCost := EffortTypeTravelCostBuffer."Forecast Qty.";
        ForecastUnitPriceLCY_TravCost := EffortTypeTravelCostBuffer."Forecast Unit Cost (LCY)";
        ForecastTotalPriceLCY_TravCost := EffortTypeTravelCostBuffer."Forecast Total Cost (LCY)";

        CalcAccSchedule();
        SetGLIntegration(Rec."No.");
    end;

    trigger OnOpenPage()
    begin
        // TODO new project
        //Rec.KVSPSASetSecurityFilterOnRespCenter;
        Rec.SetFilter(Status, '<>%1', Rec.Status::Completed);
        Rec.SetRange(HISLost, false);
        if UseDateFilter then
            Rec.SetFilter("Posting Date Filter", '%1..%2', CalcDate('<-1M>', Today), Today);
    end;

    var
        EffortRangeBuffer, EffortTypeExternalBuffer, EffortTypeInternalBuffer, EffortTypeTravelCostBuffer : Record HISJobReportingBuffer;
        JobReportingSetup: Record HISJobReportingSetup;
#pragma warning disable AL0432 // TODO: - Rolling Planning?
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
#pragma warning restore AL0432 // TODO: - Rolling Planning?
        OutlineAgreementSetup: Record "HISOutline Agreement Setup";
        AccSchedManagement: Codeunit KVSPSAJobAccSchedManagement;
        JobStatisticMgt: Codeunit "HISJob Statistic Mgt.";
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        ShowAZ: Boolean;
        UseDateFilter: Boolean;
        StartingDateFilter: Date;
        ActualBonusValueLCY: Decimal;
        ActualCostsLCY: Decimal;
        ActualOrderValueLCY: Decimal;
        ActualQty_IntEff: Decimal;
        ActualQty_SoP: Decimal;
        ActualQty_TravCost: Decimal;
        ActualResultLCY: Decimal;
        ActualTotalPriceLCY_IntEff: Decimal;
        ActualTotalPriceLCY_SoP: Decimal;
        ActualTotalPriceLCY_TravCost: Decimal;
        ActualUnitPriceLCY_IntEff: Decimal;
        ActualUnitPriceLCY_SoP: Decimal;
        ActualUnitPriceLCY_TravCost: Decimal;
        AddendumValueLCY: Decimal;
        ColumnValuesDisplayed: array[10, 10] of Decimal;
        Commitment: Decimal;
        ForecastCostsLCY: Decimal;
        ForecastLCY_ExtEff: Decimal;
        ForecastOrderValueLCY: Decimal;
        ForecastQty_IntEff: Decimal;
        ForecastQty_SoP: Decimal;
        ForecastQty_TravCost: Decimal;
        ForecastResultLCY: Decimal;
        ForecastTotalPriceLCY_IntEff: Decimal;
        ForecastTotalPriceLCY_SoP: Decimal;
        ForecastTotalPriceLCY_TravCost: Decimal;
        ForecastUnitPriceLCY_IntEff: Decimal;
        ForecastUnitPriceLCY_SoP: Decimal;
        ForecastUnitPriceLCY_TravCost: Decimal;
        ForeignActualLCY_ExtEff: Decimal;
        ForeignPlanLCY_ExtEff: Decimal;
        OpenOrderValueLCY: Decimal;
        OpenSalesAmountLCY: Decimal;
        OrderValueLCY: Decimal;
        PlanBonusValueLCY: Decimal;
        PlanCostsLCY: Decimal;
        PlannedCommitment: Decimal;
        PlanOrderValueLCY: Decimal;
        PlanQty_IntEff: Decimal;
        PlanQty_SoP: Decimal;
        PlanQty_TravCost: Decimal;
        PlanResultLCY: Decimal;
        PlanTotalPriceLCY_IntEff: Decimal;
        PlanTotalPriceLCY_SoP: Decimal;
        PlanTotalPriceLCY_TravCost: Decimal;
        PlanUnitPriceLCY_IntEff: Decimal;
        PlanUnitPriceLCY_SoP: Decimal;
        PlanUnitPriceLCY_TravCost: Decimal;
        SalesAmountLCY: Decimal;
        EntryNo: Integer;
        i_Global: Integer;
        j_Global: Integer;
        C_KVS_ValuePercTxt: Label '%1%';
        C_PSA_NoActivePSPErr: Label 'There is no active PSP.';
        ActualResultPerc: Text;
        ColumnTextDisplayed: array[10, 10] of Text;
        DateFilter: Text;
        DateFilterWoStartingDate: Text;
        ForecastResultPerc: Text;
        PlanResultPerc: Text;

    local procedure GetJobForecast(JobPar: Record Job): Boolean
    begin
        Clear(JobForecastHeader);
        JobForecastHeader.Reset();
        JobForecastHeader.SetCurrentKey("Job No.", "Forecast Status", "Release Date");
        JobForecastHeader.SetRange("Job No.", JobPar."No.");
        JobForecastHeader.SetRange("Forecast Status", JobForecastHeader."Forecast Status"::Released);
        exit(JobForecastHeader.FindLast());
    end;

    local procedure CreateSoPBuffer(JobPar: Record Job)
    var
        EffortRangeLoc: Record HISEffortRange;
        PSPLinesPerEffortRangeLoc: Query HISPSPLinesPerEffortRange;
    begin
        Clear(PSPLinesPerEffortRangeLoc);
        PSPLinesPerEffortRangeLoc.SetFilter(JobNoFilter, JobPar."No.");
        PSPLinesPerEffortRangeLoc.SetFilter(DateFilter, DateFilter);
        PSPLinesPerEffortRangeLoc.SetFilter(StartingDateFilter, DateFilterWoStartingDate);
        PSPLinesPerEffortRangeLoc.Open();
        while PSPLinesPerEffortRangeLoc.Read() do begin
            EffortRangeLoc.Get(PSPLinesPerEffortRangeLoc.Effort_Range_Code);
            AddSoP(
            EffortRangeLoc,
            PSPLinesPerEffortRangeLoc.Sum_Quantity, PSPLinesPerEffortRangeLoc.Sum_PSP_Total_Cost_with_Oh_LCY,
            PSPLinesPerEffortRangeLoc.Sum_Usage_Quantity_Base, PSPLinesPerEffortRangeLoc.Sum_Usg_Total_Cost_with_Oh_LCY);
            EntryNo := EntryNo + 1;
        end;
    end;

    local procedure CreateEffortBuffers(JobPar: Record Job)
    var
        EffortType: Record HISEffortType;
        BudgetLinesPerEffortType: Query HISBudgetLinesPerEffortType;
    begin
        Clear(BudgetLinesPerEffortType);
        BudgetLinesPerEffortType.SetFilter(JobNoFilter, JobPar."No.");
        BudgetLinesPerEffortType.SetFilter(DateFilter, DateFilter);
        BudgetLinesPerEffortType.SetFilter(StartingDateFilter, DateFilterWoStartingDate);
        BudgetLinesPerEffortType.Open();
        while BudgetLinesPerEffortType.Read() do begin
            EffortType.Get(BudgetLinesPerEffortType.Effort_Type_Code);
            case EffortType."Effort Source" of
                Enum::HISEffortSourceType::Internal:
                    AddInHouseEffort(
                    EffortType,
                    BudgetLinesPerEffortType.Sum_Quantity_Base, BudgetLinesPerEffortType.Sum_Budget_Total_Cost_w_Oh_LCY,  // PlanMenge und PlanEK Betrag
                    BudgetLinesPerEffortType.Sum_Usage_Qty_Base, BudgetLinesPerEffortType.Sum_Usg_Total_Cost_with_Oh_LCY); // Verbrauch zu Verkaufsbetrag
                Enum::HISEffortSourceType::External:
                    AddExtEffort(EffortType,
                    BudgetLinesPerEffortType.Sum_Budget_Total_Cost_w_Oh_LCY,  // PlanEK Betrag
                    BudgetLinesPerEffortType.Sum_Usg_Total_Cost_with_Oh_LCY); // Verbrauch zu EK Betrag
                                                                              // START KVS013.stw
                Enum::HISEffortSourceType::TravelCost:
                    AddTravelCosts(EffortType,
                    BudgetLinesPerEffortType.Sum_Quantity_Base, BudgetLinesPerEffortType.Sum_Budget_Total_Cost_w_Oh_LCY,  // PlanMenge und PlanEK Betrag
                    BudgetLinesPerEffortType.Sum_Usage_Qty_Base, BudgetLinesPerEffortType.Sum_Usg_Total_Cost_with_Oh_LCY); // Verbrauch zu Verkaufsbetrag
                                                                                                                           // STOP KVS013.stw
                else
                    EffortType.TestField("Effort Source");
            end;
            EntryNo := EntryNo + 1;
        end;
    end;

    local procedure AddSoP(EffortRangePar: Record HISEffortRange; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    begin
        EffortRangeBuffer.Init();
        EffortRangeBuffer."Entry No." := EntryNo;
        EffortRangeBuffer.Validate("Effort Range Code", EffortRangePar.Code);

        EffortRangeBuffer."Plan Qty." := PlanQtyPar;
        EffortRangeBuffer."Plan Total Cost (LCY)" := PlanAmtPar;
        CalcPriceByQtyTotal(EffortRangeBuffer."Plan Qty.", EffortRangeBuffer."Plan Total Cost (LCY)", EffortRangeBuffer."Plan Unit Cost (LCY)");

        EffortRangeBuffer."Actual Qty." := ActualQtyPar;
        EffortRangeBuffer."Actual Total Cost (LCY)" := ActualAmtPar;
        CalcPriceByQtyTotal(EffortRangeBuffer."Actual Qty.", EffortRangeBuffer."Actual Total Cost (LCY)", EffortRangeBuffer."Actual Unit Cost (LCY)");

        CalcForeCastSOP(EffortRangePar, EffortRangeBuffer."Forecast Qty.", EffortRangeBuffer."Forecast Unit Cost (LCY)", EffortRangeBuffer."Forecast Total Cost (LCY)");
        Rec.Insert(true);
    end;

    local procedure AddInHouseEffort(EffortTypePar: Record HISEffortType; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    begin
        EffortTypeInternalBuffer.Init();
        EffortTypeInternalBuffer."Entry No." := EntryNo;
        EffortTypeInternalBuffer.Validate("Effort Type Code", EffortTypePar.Code);

        EffortTypeInternalBuffer."Plan Qty." := PlanQtyPar;
        EffortTypeInternalBuffer."Plan Total Cost (LCY)" := PlanAmtPar;
        CalcPriceByQtyTotal(EffortTypeInternalBuffer."Plan Qty.", EffortTypeInternalBuffer."Plan Total Cost (LCY)", EffortTypeInternalBuffer."Plan Unit Cost (LCY)");

        EffortTypeInternalBuffer."Actual Qty." := ActualQtyPar;
        EffortTypeInternalBuffer."Actual Total Cost (LCY)" := ActualAmtPar;
        CalcPriceByQtyTotal(EffortTypeInternalBuffer."Actual Qty.", EffortTypeInternalBuffer."Actual Total Cost (LCY)", EffortTypeInternalBuffer."Actual Unit Cost (LCY)");

        CalcForeCastByEffortType(EffortTypePar, EffortTypeInternalBuffer."Forecast Qty.", EffortTypeInternalBuffer."Forecast Unit Cost (LCY)", EffortTypeInternalBuffer."Forecast Total Cost (LCY)");
        EffortTypeInternalBuffer.Insert(true);
    end;

    local procedure AddExtEffort(EffortTypePar: Record HISEffortType; PlanAmtPar: Decimal; ActualAmtPar: Decimal)
    begin
        EffortTypeExternalBuffer.Init();
        EffortTypeExternalBuffer."Entry No." := EntryNo;
        EffortTypeExternalBuffer.Validate("Effort Type Code", EffortTypePar.Code);

        EffortTypeExternalBuffer."Plan Total Cost (LCY)" := PlanAmtPar;
        CalcPriceByQtyTotal(EffortTypeExternalBuffer."Plan Qty.", EffortTypeExternalBuffer."Plan Total Cost (LCY)", EffortTypeExternalBuffer."Plan Unit Cost (LCY)");

        EffortTypeExternalBuffer."Actual Total Cost (LCY)" := ActualAmtPar;
        CalcPriceByQtyTotal(EffortTypeExternalBuffer."Actual Qty.", EffortTypeExternalBuffer."Actual Total Cost (LCY)", EffortTypeExternalBuffer."Actual Unit Cost (LCY)");

        CalcForeCastByEffortType(EffortTypePar, EffortTypeExternalBuffer."Forecast Qty.", EffortTypeExternalBuffer."Forecast Unit Cost (LCY)", EffortTypeExternalBuffer."Forecast Total Cost (LCY)");

        if EffortTypePar."Use Diff. in Rem Budget" then
            EffortTypeExternalBuffer."Difference (LCY)" := EffortTypeExternalBuffer."Plan Total Cost (LCY)" - EffortTypeExternalBuffer."Actual Total Cost (LCY)"
        else
            EffortTypeExternalBuffer."Difference (LCY)" := 0;

        EffortTypeExternalBuffer.Insert(true);
    end;

    local procedure AddTravelCosts(EffortTypePar: Record HISEffortType; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    begin
        EffortTypeTravelCostBuffer.Init();
        EffortTypeTravelCostBuffer."Entry No." := EntryNo;
        EffortTypeTravelCostBuffer.Validate("Effort Type Code", EffortTypePar.Code);
        if not EffortTypePar."Print Amount Only" then
            EffortTypeTravelCostBuffer."Plan Qty." := PlanQtyPar;
        EffortTypeTravelCostBuffer."Plan Total Cost (LCY)" := PlanAmtPar;
        CalcPriceByQtyTotal(EffortTypeTravelCostBuffer."Plan Qty.", EffortTypeTravelCostBuffer."Plan Total Cost (LCY)", EffortTypeTravelCostBuffer."Plan Unit Cost (LCY)");

        if not EffortTypePar."Print Amount Only" then
            EffortTypeTravelCostBuffer."Actual Qty." := ActualQtyPar;
        EffortTypeTravelCostBuffer."Actual Total Cost (LCY)" := ActualAmtPar;
        CalcPriceByQtyTotal(EffortTypeTravelCostBuffer."Actual Qty.", EffortTypeTravelCostBuffer."Actual Total Cost (LCY)", EffortTypeTravelCostBuffer."Actual Unit Cost (LCY)");

        CalcForeCastByEffortType(EffortTypePar, EffortTypeTravelCostBuffer."Forecast Qty.", EffortTypeTravelCostBuffer."Forecast Unit Cost (LCY)", EffortTypeTravelCostBuffer."Forecast Total Cost (LCY)");
        EffortTypeTravelCostBuffer.Insert(true);
    end;

    local procedure CalcResult(SalePar: Decimal; CostPar: Decimal; var ResultVar: Decimal; var ResultPercVar: Text)
    var
        ResultPercLoc: Decimal;
    begin
        ResultVar := SalePar + CostPar;
        if SalePar <> 0 then
            ResultPercLoc := Round(ResultVar / SalePar * 100, 0.1)
        else
            ResultPercLoc := 0;
        ResultPercVar := StrSubstNo(C_KVS_ValuePercTxt, Format(ResultPercLoc, 0, '<Sign><Integer Thousand><Decimals,2>'));
    end;

    local procedure CalcPriceByQtyTotal(QtyPar: Decimal; TotalPar: Decimal; var UnitVar: Decimal)
    begin
        if QtyPar <> 0 then
            UnitVar := TotalPar / QtyPar
        else
            UnitVar := 0;
        UnitVar := Round(UnitVar, 0.01);
    end;

    local procedure CalcPlanCosts(JobPar: Record Job) TotalRetVal: Decimal
    var
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        PSAJobPSPLineLoc.Reset();
        PSAJobPSPLineLoc.SetRange("Job No.", JobPar."No.");
        PSAJobPSPLineLoc.SetRange(Active, true);
        PSAJobPSPLineLoc.SetRange(Type, PSAJobPSPLineLoc.Type::"Work Package");
        PSAJobPSPLineLoc.SetFilter("Starting Date", DateFilterWoStartingDate);
        PSAJobPSPLineLoc.SetFilter("Date Filter", DateFilter);
        PSAJobPSPLineLoc.SetAutoCalcFields(HISBudgetTotalCostWithOhLCY);
        if PSAJobPSPLineLoc.FindSet(false) then
            repeat
                TotalRetVal := TotalRetVal + PSAJobPSPLineLoc.HISBudgetTotalCostWithOhLCY;
            until PSAJobPSPLineLoc.Next() = 0;
    end;

    local procedure CalcActualCosts(JobPar: Record Job): Decimal
    var
        JobLEdgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLEdgerEntryAdd.Reset();
        JobLEdgerEntryAdd.SetRange(JobNo, JobPar."No.");
        JobLEdgerEntryAdd.SetRange(EntryType, Enum::"Job Journal Line Entry Type"::Usage);
        JobLEdgerEntryAdd.SetFilter(PostingDate, DateFilter);
        JobLEdgerEntryAdd.CalcSums(TotalCostWithOverheadLCY);
        exit(JobLEdgerEntryAdd.TotalCostWithOverheadLCY);
    end;

    local procedure CalcForecastOrderValue(): Decimal
    var
#pragma warning disable AL0432
        JobForecastLineLoc: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432
    begin
        JobForecastLineLoc.Reset();
        JobForecastLineLoc.SetRange("Job Forecast No.", JobForecastHeader."No.");
        JobForecastLineLoc.SetRange(Type, JobForecastLineLoc.Type::"Work Package");
        JobForecastLineLoc.CalcSums("Sales Profit EAC");
        exit(JobForecastLineLoc."Sales Profit EAC");
    end;

    local procedure CalcForecastCosts(): Decimal
    var
#pragma warning disable AL0432
        JobForecastLineLoc: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432
    begin
        JobForecastLineLoc.Reset();
        JobForecastLineLoc.SetRange("Job Forecast No.", JobForecastHeader."No.");
        JobForecastLineLoc.SetRange(Type, JobForecastLineLoc.Type::"Work Package");
        JobForecastLineLoc.SetFilter("Starting Date", DateFilterWoStartingDate);
#pragma warning disable AL0432
        JobForecastLineLoc.CalcSums(HISFCTotalCostWithOhLCY);
        exit(JobForecastLineLoc.HISFCTotalCostWithOhLCY);
#pragma warning restore AL0432
    end;

    local procedure CalcForeCastSOP(EffortRangePar: Record HISEffortRange; var QtyVar: Decimal; var UnitCostVar: Decimal; var TotalCostVar: Decimal)
    var
#pragma warning disable AL0432
        JobForecastLineLoc: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432
    begin
        QtyVar := 0;
        UnitCostVar := 0;
        TotalCostVar := 0;
        if JobForecastHeader."No." = '' then
            exit;

        JobForecastLineLoc.Reset();
        JobForecastLineLoc.SetRange("Job Forecast No.", JobForecastHeader."No.");
#pragma warning disable AL0432
        JobForecastLineLoc.SetRange("HISEffort Range Code", EffortRangePar.Code);
#pragma warning restore AL0432
        JobForecastLineLoc.SetFilter("Starting Date", DateFilterWoStartingDate);

#pragma warning disable AL0432
        JobForecastLineLoc.CalcSums("H EAC", HISFCTotalCostWithOhLCY);
#pragma warning restore AL0432
        QtyVar := JobForecastLineLoc."H EAC";
#pragma warning disable AL0432
        TotalCostVar := JobForecastLineLoc.HISFCTotalCostWithOhLCY;
#pragma warning restore AL0432

        CalcPriceByQtyTotal(QtyVar, TotalCostVar, UnitCostVar);
    end;

    local procedure CalcForeCastByEffortType(EffortTypePar: Record HISEffortType; var QtyVar: Decimal; var UnitCostVar: Decimal; var TotalCostVar: Decimal)
    var
        JobForecastDetailLineLoc: Record HISJobForecastDetailLine;
    begin
        QtyVar := 0;
        UnitCostVar := 0;
        TotalCostVar := 0;
        if JobForecastHeader."No." = '' then
            exit;

        JobForecastDetailLineLoc.Reset();
        JobForecastDetailLineLoc.SetRange("Job Forecast No.", JobForecastHeader."No.");
        JobForecastDetailLineLoc.SetRange("Effort Type Code", EffortTypePar.Code);
        // START KVS014.stw
        JobForecastDetailLineLoc.SetFilter("Starting Date", DateFilterWoStartingDate);
        // STOP KVS014.stw
        // START KVS007.stw
        JobForecastDetailLineLoc.CalcSums("H EAC", FCTotalCostWithOhLCY);
        QtyVar := JobForecastDetailLineLoc."H EAC";
        TotalCostVar := JobForecastDetailLineLoc.FCTotalCostWithOhLCY;
        // STOP KVS007.stw
        CalcPriceByQtyTotal(QtyVar, TotalCostVar, UnitCostVar);
    end;

    local procedure CalcPlannedCommitment(JobPar: Record Job) PlannedCommitRetVal: Decimal
    var
        EffortTypeLoc: Record HISEffortType;
        PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
        PlannedAmtLoc: Decimal;
    begin
        EffortTypeLoc.Reset();
        EffortTypeLoc.SetRange("Effort Source", EffortTypeLoc."Effort Source"::External);
        if not EffortTypeLoc.FindSet(false) then
            exit(0);

        repeat
            PSAJobBudgetLineLoc.Reset();
            PSAJobBudgetLineLoc.SetRange("Job No.", JobPar."No.");
            PSAJobBudgetLineLoc.SetRange(Active, true);
            PSAJobBudgetLineLoc.SetRange("HISEffort Type Code", EffortTypeLoc.Code);
            PSAJobBudgetLineLoc.SetFilter("Starting Date", DateFilterWoStartingDate);
            PSAJobBudgetLineLoc.SetAutoCalcFields(HISBudgetTotalCostWithOhLCY, HISUsageTotalCostWithOhLCY, HISCommitmentWOHLvl2LCY);
            if PSAJobBudgetLineLoc.FindSet(false) then
                repeat
                    PlannedAmtLoc :=
                        PSAJobBudgetLineLoc.HISBudgetTotalCostWithOhLCY -
                        PSAJobBudgetLineLoc.HISUsageTotalCostWithOhLCY -
                        PSAJobBudgetLineLoc.HISCommitmentWOHLvl2LCY;
                    if PlannedAmtLoc > 0 then
                        PlannedCommitRetVal := PlannedCommitRetVal + PlannedAmtLoc;
                until PSAJobBudgetLineLoc.Next() = 0;
        until EffortTypeLoc.Next() = 0;
        exit(PlannedCommitRetVal);
    end;

    local procedure CalcBonusValuePlanLCY(JobPar: Record Job): Decimal
    var
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        if OutlineAgreementSetup."Work Package Accruals" = '' then
            exit(0);
        PSAJobPSPLineLoc.Reset();
        PSAJobPSPLineLoc.SetRange("Job No.", JobPar."No.");
        PSAJobPSPLineLoc.SetRange(Active, true);
        PSAJobPSPLineLoc.SetRange("No.", OutlineAgreementSetup."Work Package Accruals");
        // START KVS014.stw
        PSAJobPSPLineLoc.SetFilter("Starting Date", DateFilterWoStartingDate);
        // STOP KVS014.stw
        PSAJobPSPLineLoc.CalcSums("Total Price (LCY)");
        exit(PSAJobPSPLineLoc."Total Price (LCY)");
    end;

    local procedure CalcBonusValueActualLCY(JobPar: Record Job): Decimal
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        if OutlineAgreementSetup."Work Package Accruals" = '' then
            exit(0);

        JobLedgerEntryAdd.Reset();
        JobLedgerEntryAdd.SetRange(JobNo, JobPar."No.");
        JobLedgerEntryAdd.SetRange(WorkPackageCode, OutlineAgreementSetup."Work Package Accruals");
        JobLedgerEntryAdd.SetFilter(PostingDate, DateFilter);
        JobLedgerEntryAdd.CalcSums(TotalCostWithOverheadLCY);
        exit(JobLedgerEntryAdd.TotalCostWithOverheadLCY);
    end;

    local procedure GetValueFromJobEvaluationEntry(var JobVar: Record Job; GLIntegrationCodeFilterPar: Text): Decimal
    var
        JobEvaluationEntryLoc: Record "KVSPSAJob Evaluation Entry";
        ActivationAmtLoc: Decimal;
        i: Integer;
    begin
        if GLIntegrationCodeFilterPar = '' then
            exit(0);

        // START KVS019.stw
        for i := 0 to 1 do begin
            JobEvaluationEntryLoc.Reset();
            // STOP KVS019.stw
            JobEvaluationEntryLoc.SetRange("Job No.", JobVar."No.");
            JobEvaluationEntryLoc.SetFilter("G/L Integration", GLIntegrationCodeFilterPar);
            // START KVS007.stw
            JobEvaluationEntryLoc.SetFilter("Posting Date", DateFilter);
            // STOP KVS007.stw
            // START KVS019.stw
            JobEvaluationEntryLoc.SetRange("Evaluation Type", i);
            // STOP KVS019.stw
            JobEvaluationEntryLoc.CalcSums("Post. Evaluation Amount");
            // START KVS019.stw
            if i = 0 then
                ActivationAmtLoc := JobEvaluationEntryLoc."Post. Evaluation Amount"
            else
                ActivationAmtLoc := ActivationAmtLoc - JobEvaluationEntryLoc."Post. Evaluation Amount";
        end;
        exit(ActivationAmtLoc);
    end;

    local procedure CalcOpenSalesAmtLCY(pJobNo: Code[20]): Decimal
    var
        lCustLEntry: Record "Cust. Ledger Entry";
        OpenAmt: Decimal;
    begin
        lCustLEntry.SetRange("KVSPSAJob No.", pJobNo);
        lCustLEntry.SetRange(Open, true);
        lCustLEntry.SetAutoCalcFields("Remaining Amt. (LCY)");
        if lCustLEntry.FindSet() then
            repeat
                OpenAmt += lCustLEntry."Remaining Amt. (LCY)";
            until lCustLEntry.Next() = 0;
        exit(OpenAmt);
    end;

    local procedure CalcSalesAmtLCY(pJobNo: Code[20]): Decimal
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        SalesAmt: Decimal;
    begin
        CustLedgerEntry.SetRange("KVSPSAJob No.", pJobNo);
        CustLedgerEntry.SetAutoCalcFields("Amount (LCY)");
        if CustLedgerEntry.FindSet() then
            repeat
                SalesAmt += CustLedgerEntry."Amount (LCY)";
            until CustLedgerEntry.Next() = 0;
        exit(SalesAmt);
    end;

    local procedure SetAddFilter()
    begin
        if not UseDateFilter then
            DateFilter := Rec.GetFilter("Starting Date")
        else
            DateFilter := Rec.GetFilter("Posting Date Filter");
        if Rec.GetRangeMax("Posting Date Filter") = 0D then
            DateFilter := Format(Rec.GetRangeMin("Posting Date Filter")) + '..' + Format(DMY2Date(31, 12, Date2DMY(WorkDate(), 3)));
        if Rec.GetRangeMax("Posting Date Filter") <> 0D then
            DateFilterWoStartingDate := '..' + Format(Rec.GetRangeMax("Posting Date Filter"))
        else
            DateFilterWoStartingDate := '';
    end;

    internal procedure SetSelection(var JobPar: Record Job)
    begin
        CurrPage.SetSelectionFilter(JobPar);
    end;

    internal procedure GetSelectionFilter(): Text
    var
        JobLoc: Record Job;
        RecRefLoc: RecordRef;
    begin
        CurrPage.SetSelectionFilter(JobLoc);
        RecRefLoc.GetTable(JobLoc);
        exit(SelectionFilterManagement.GetSelectionFilter(RecRefLoc, JobLoc.FieldNo("No.")));
    end;

    local procedure CalcAccSchedule()
    var
        AnalysisView: Record "Analysis View";
        GLSetup: Record "General Ledger Setup";
        JobReportingSetup: Record HISJobReportingSetup;
        JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line";
        AccScheduleName: Record "KVSPSAJob Acc. Schedule Name";
        JobColumnLayout: Record "KVSPSAJob Column Layout";
        i: Integer;
        j: Integer;
    begin
        JobReportingSetup.Get();
        if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
            AccScheduleName.SetRange(Name, JobReportingSetup."Job Acc. Schedule Name")
        else
            AccScheduleName.SetRange(Name, JobReportingSetup."Alt. Job Acc. Schedule Name");

        if not AccScheduleName.FindFirst() then
            exit;

        GLSetup.Get();
        if AccScheduleName."Analysis View Name" <> '' then
            AnalysisView.Get(AccScheduleName."Analysis View Name")
        else begin
            AnalysisView.Init();
            AnalysisView."Dimension 1 Code" := GLSetup."Global Dimension 1 Code";
            AnalysisView."Dimension 2 Code" := GLSetup."Global Dimension 2 Code";
        end;
        JobAccScheduleLine.SetRange("Schedule Name", AccScheduleName.Name);
        JobAccScheduleLine.SetFilter("Date Filter", Rec.GetFilter("Posting Date Filter"));
        JobAccScheduleLine.SetRange("HISInclude in Project Control", true);
        JobAccScheduleLine.SetFilter("Job Filter", Rec."No.");
        i := 1;
        j := 1;
        if JobAccScheduleLine.FindSet(false) then
            repeat
                if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
                    JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Job Column Layout Name")
                else
                    JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Alt. Job Column Layout Name");
                JobColumnLayout.SetRange("HISInclude in Project Control", true);
                if not JobColumnLayout.FindFirst() then
                    JobColumnLayout.SetRange("HISInclude in Project Control");
                if JobColumnLayout.FindSet(false) then
                    repeat
                        // TODO New Project
                        // ColumnValuesDisplayed[i, j] := AccSchedManagement.CalcCell(JobAccScheduleLine, JobColumnLayout, false);
                        ColumnTextDisplayed[i, j] := JobAccScheduleLine.Description + ' ' + JobColumnLayout."Column Header";
                        if i = 10 then begin
                            j += 1;
                            i := 1;
                        end else
                            i += 1;
                    until (JobColumnLayout.Next() = 0);
            until (JobAccScheduleLine.Next() = 0);
        i_Global := i;
        j_Global := j;
    end;

    local procedure CalcOpenOrderValueLCY(pJobNo: Code[20]): Decimal
    var
        rPurchLine: Record "Purchase Line";
    begin

        rPurchLine.SetRange("Document Type", rPurchLine."Document Type"::Order);
        rPurchLine.SetRange("Job No.", pJobNo);
        rPurchLine.SetFilter("Outstanding Qty. (Base)", '<>%1', 0);
        rPurchLine.SetFilter(Type, '<>%1', 0);
        rPurchLine.CalcSums("Outstanding Amt. Ex. VAT (LCY)");
        exit(rPurchLine."Outstanding Amt. Ex. VAT (LCY)");
    end;

    local procedure SetGLIntegration(pJobNo: Code[20])
    var
        Job: Record Job;
        GLIntegration: Record "KVSPSAG/L Integration Code";
        i: Integer;
        j: Integer;
    begin
        if not Job.Get(pJobNo) then
            exit;
        i := i_Global;
        j := j_Global;

        GLIntegration.SetCurrentKey("HISJob Reporting Order");
        GLIntegration.SetRange("HISPrint in Job Reporting", true);
        if GLIntegration.FindSet() then
            repeat
                ColumnValuesDisplayed[i, j] := GetValueFromJobEvaluationEntry(Job, GLIntegration.Code);
                ColumnTextDisplayed[i, j] := GLIntegration.Description;
                if i = 10 then begin
                    j += 1;
                    i := 1;
                end else
                    i += 1;
            until GLIntegration.Next() = 0;
    end;
}
