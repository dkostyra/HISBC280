page 50013 HISJobCockpit
{
    ApplicationArea = All;
    Caption = 'Job Controling';
    PageType = List;
    SourceTable = Job;
    UsageCategory = Lists;
    InsertAllowed = false;
    DeleteAllowed = false;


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
                        if UseDateFilter then begin
                            DateFilterFrom := CalcDate('<-1M>', Today);
                            DateFilterTo := Today;
                            Rec.SetFilter("Posting Date Filter", '%1..%2', DateFilterFrom, DateFilterTo);
                        end else begin
                            DateFilterFrom := 0D;
                            DateFilterTo := 0D;
                            Rec.SetFilter("Posting Date Filter", '%1..%2', GetEffectiveStartingDate(Rec), GetEffectiveEndingDate(Rec));
                        end;
                        SetAddFilter();
                        CurrPage.Update();
                    end;
                }
                field(DateFilterFrom; DateFilterFrom)
                {
                    Caption = 'Date Filter From';
                    Editable = UseDateFilter;

                    trigger OnValidate()
                    begin
                        Rec.SetFilter("Posting Date Filter", '%1..%2', DateFilterFrom, DateFilterTo);
                        SetAddFilter();
                        CurrPage.Update();
                    end;
                }
                field(DateFilterTo; DateFilterTo)
                {
                    Caption = 'Date Filter To';
                    Editable = UseDateFilter;

                    trigger OnValidate()
                    begin
                        Rec.SetFilter("Posting Date Filter", '%1..%2', DateFilterFrom, DateFilterTo);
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
                    Caption = 'Plan Result (%)';
                    Visible = false;
                }
                field("Actual Result %"; ActualResultPerc)
                {
                    Caption = 'Actual Result (%)';
                }
                field("FC Result %"; ForecastResultPerc)
                {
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
            part(KVSPSAJobFactBox; "KVSPSAJob FactBox")
            {
                SubPageLink = "No." = field("No.");
            }
            part(PSAADVJobAdvanceFactbox; KVSPSAADVJobAdvanceFactbox)
            {
                SubPageLink = "HISVT Job No." = field("No.");
                Visible = false;
            }
            part(JobNoOfPricesFactbox; "Job No. of Prices FactBox")
            {
                SubPageLink = "No." = field("No.");
                Visible = false;
            }
            part(JobWIPRecognitionFactbox; "Job WIP/Recognition FactBox")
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
            group(Job)
            {
                Caption = 'Job';
                Image = Job;
                action(ExcelExport)
                {
                    Caption = 'Excel Export';
                    Image = Excel;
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
                action(Comments)
                {
                    Caption = 'Comments';
                    Image = ViewComments;
                    RunObject = page "Comment Sheet";
                    RunPageLink =
                        "Table Name" = const(Job),
                         "No." = field("No.");
                }
                action(BeginningText)
                {
                    Caption = 'Beginning Text';
                    Image = BeginningText;

                    trigger OnAction()
                    begin
                        Rec.KVSPSAShowPSPTextLinesForJob(Enum::KVSKBATextPosition::"Previous Text");
                    end;
                }
                action(EndingText)
                {
                    Caption = 'Ending Text';
                    Image = EndingText;

                    trigger OnAction()
                    begin
                        Rec.KVSPSAShowPSPTextLinesForJob(Enum::KVSKBATextPosition::"After Text");
                    end;
                }
                group(Dimensions)
                {
                    Caption = 'Dimensions';
                    Image = Dimensions;
                    action(DimensionsSingle)
                    {
                        Caption = 'Dimensions-Single';
                        Image = Dimensions;
                        RunObject = page "Default Dimensions";
                        RunPageLink = "Table ID" = const(Database::Job),
                            "No." = field("No.");
                        ShortcutKey = 'Shift+Ctrl+D';
                    }
                    action(DimensionsMultiple)
                    {
                        Caption = 'Dimensions-Multiple';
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
                group(Entries)
                {
                    Caption = 'Entries';
                    Image = Entries;
                    action(LedgerEntries)
                    {
                        Caption = 'Ledger Entries';
                        Image = JobLedger;
                        RunObject = page "Job Ledger Entries";
                        RunPageLink = "Job No." = field("No.");
                        RunPageView = sorting("Job No.", "Posting Date");
                        ShortcutKey = 'Ctrl+F7';
                    }
                    action(TimeLedgerEntries)
                    {
                        Caption = 'Time Ledger Entries';
                        Image = JobLedger;
                        RunObject = page "KVSPSAJob-Time Ledger Entries";
                        RunPageLink = "Job No." = field("No.");
                    }
                    action(InvoiceLedgerEntry)
                    {
                        Caption = 'Invoice Ledger Entry';
                        Image = Entry;
                        RunObject = page KVSPSAPostedInvoiceLedgEntries;
                        RunPageLink = "Job No." = field("No.");
                        RunPageView = sorting("Job No.");
                    }
                    action(JobEvaluationEntries)
                    {
                        Caption = 'Job Evaluation Entries';
                        Image = WIPEntries;
                        RunObject = page "KVSPSAJob Evaluation Entries";
                        RunPageLink = "Job No." = field("No.");
                        RunPageView = sorting("Job No.", "Posting Date");
                    }
                }
                action(ChangeLog)
                {
                    Caption = 'Change Log';
                    Image = ChangeLog;

                    trigger OnAction()
                    begin
                        Rec.HISShowChangeLogEntries();
                    end;
                }
                action(SalesDocJobBudgetChangingLog)
                {
                    Caption = 'Sales Doc - Job Budget-Changing Log';
                    Image = ChangeLog;
                    RunObject = page KVSPSASalesJobBudgetChangLog;
                    RunPageLink = "Job No." = field("No.");
                    RunPageMode = View;
                    RunPageView = sorting("Job No.", "Changing Date");
                }
                action(InteractionLogEntries)
                {
                    Caption = 'Interaction Log Entries';
                    Image = InteractionLog;
                    RunObject = page "Interaction Log Entries";
                    RunPageLink = "KVSPSAJob No." = field("No.");
                }
                action(Documents)
                {
                    Caption = 'Documents';
                    Image = Navigate;

                    trigger OnAction()
                    begin
                        Rec.KVSPSADocumentNavigate();
                    end;
                }
                action(Steps)
                {
                    Caption = 'Steps';
                    Image = "1099Form";
                    RunObject = page KVSPSASteps;
                    RunPageLink = "Job No." = field("No.");
                }
                group(JobEvaluationGrp)
                {
                    Caption = 'Job Evaluation';
                    Image = WIP;
                    action(Progress)
                    {
                        Caption = 'Progress';
                        Image = WIP;
                        RunObject = page "KVSPSAJob Progress";
                        RunPageLink = "Job No." = field("No.");
                    }
                    action(JobEvaluationBooks)
                    {
                        Caption = 'Job Evaluation Books';
                        Image = DepreciationBooks;
                        RunObject = page "KVSPSAJob Evaluation Books";
                        RunPageLink = "Job No." = field("No.");
                    }
                    action(JobEvaluation)
                    {
                        Caption = 'Job Evaluation';
                        Image = WIP;
                        RunObject = page "KVSPSAJob Evaluation";
                        RunPageLink = "No." = field("No.");
                    }
                    action(EvaluationTemplates)
                    {
                        Caption = 'Evaluation Templates';
                        Image = Template;
                        RunObject = page "KVSPSAJob Evaluation Template";
                        RunPageLink = "Job No." = field("No.");
                        RunPageView = sorting("Job No.", "Evaluation Book Code", "Posting Period");
                    }
                    action(PostedEvaluationTemplates)
                    {
                        Caption = 'Posted Evaluation Templates';
                        Image = PostingEntries;
                        RunObject = page KVSPSAPostedJobEvalTemplatList;
                        RunPageLink = "Job No." = field("No.");
                        RunPageView = sorting("Job No.", "Evaluation Book Code", "Posting Period");
                    }
                }
                action(Contacts)
                {
                    Caption = 'Contacts';
                    Image = ContactPerson;
                    RunObject = page "KVSPSAJob Contacts";
                    RunPageLink = "Job No." = field("No.");
                }
                action(JobTeam)
                {
                    Caption = 'Job-Team';
                    Image = Users;
                    RunObject = page "KVSPSAJob Team Setup";
                    RunPageLink = "Job No." = field("No.");
                }
                action(BudgetToDos)
                {
                    Caption = 'Budget To-dos';
                    Image = TaskList;

                    trigger OnAction()
                    var
                        PageBudgetLinesWithToDoLoc: Page "KVSPSABudget Lines with To-do";
                    begin
                        Clear(PageBudgetLinesWithToDoLoc);
                        PageBudgetLinesWithToDoLoc.SetJobNo(Rec."No.");
                        PageBudgetLinesWithToDoLoc.RunModal();
                    end;
                }
                action(JobICPartners)
                {
                    Caption = 'Job IC Partners';
                    Image = IntercompanyOrder;
                    RunObject = page "KVSPSAJob IC Partners";
                    RunPageLink = "Job No." = field("No.");
                }
                action(KVSADVAdvancePaymentPlan)
                {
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
                action(PaymentPlan)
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
                Caption = 'Prices';
                Image = Price;
                action(ICPartnerResourcePrices)
                {
                    Caption = 'IC Partner Resource Prices';
                    Image = SalesPrices;
                    RunObject = page KVSPSAJobICPartnerResourcePric;
                    RunPageLink = "Job No." = field("No.");
                }
            }
            group(Hoermann)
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
                    RunPageView = sorting(JobNo, WorkPackageCode, AdditionCode, GeneralProductPostingGroup, StartingDate, EndingDate);
                    Visible = false;
                }
            }
        }
        area(Processing)
        {
            group("Plan&ning")
            {
                Caption = 'Planning';
                Image = Planning;
                action(PSP)
                {
                    Caption = 'PSP';
                    Image = ResourcePlanning;
                    ShortcutKey = 'Shift+F9';

                    trigger OnAction()
                    begin
                        Rec.KVSPSAShowPSP();
                    end;
                }
                action(PSPList)
                {
                    Caption = 'PSP (List)';
                    Image = ResourcePlanning;
                    RunObject = page "KVSPSA Job PSP List";
                    RunPageLink = "Job No." = field("No.");
                }
                action(PSPWithBudgetView)
                {
                    Caption = 'PSP with budget view';
                    Image = ProdBOMMatrixPerVersion;

                    trigger OnAction()
                    begin
                        Rec.KVSPSAShowPSPWithBudget(false);
                    end;
                }
                action(PSPWithBudgetActivePositionsOnly)
                {
                    Caption = 'PSP with budget (Active Positions only)';
                    Image = ProdBOMMatrixPerVersion;
                    trigger OnAction()
                    begin
                        Rec.KVSPSAShowPSPWithBudget(true);
                    end;
                }
                action(PSPScheduling)
                {
                    Caption = 'PSP Scheduling';
                    Image = CalculateSimulation;
                    trigger OnAction()
                    begin
                        Rec.KVSPSAStartPSPPlanning();
                    end;
                }
                action(JobBudgetActualComparison)
                {
                    Caption = 'Job Budget / Actual Comparison';
                    Image = CalculatePlan;

                    trigger OnAction()
                    begin
                        Rec.KVSPSAShowPSPCompare();
                    end;
                }
                action(BudgResources)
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
                action(JobBudgetCalcDefaults)
                {
                    Caption = 'Job Budget Calc. Defaults';
                    Image = CalculatePlanChange;
                    RunObject = page KVSPSAJobBudgetCalcDefaults;
                    RunPageLink = "Job No." = field("No.");
                }
                action(CapacityPlan)
                {
                    Caption = 'Capacity Plan';
                    Image = WorkCenterLoad;
                    RunObject = page "KVSPSARes. Capacity Plan";
                }
                action(CompleteJobsCreateClosingInvoice)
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
            action(JobMasterDataList)
            {
                Caption = 'Job Master Data List';
                Image = "Report";

                trigger OnAction()
                begin
                    Rec.KVSPSAPrintMasterData();
                end;
            }
            action(NotInvoicedLedgerEntry)
            {
                Caption = 'Not invoiced Job Ledger Entry';
                Image = "Report";

                trigger OnAction()
                begin
                    Rec.KVSPSAPrintEffortToInvoice();
                end;
            }
            action(ItemRequirements)
            {
                Caption = 'Item Requirements';
                Image = "Report";

                trigger OnAction()
                begin
                    Rec.KVSPSAPrintItemRequirements();
                end;
            }
            action(JobDifferingQuantities)
            {
                Caption = 'Job - Differing Quantities';
                Image = "Report";

                trigger OnAction()
                begin
                    Rec.KVSPSAPrintJobNotReleased();
                end;
            }
            action(JobPlanActualComparison)
            {
                Caption = 'Job Plan / Actual Comparison';
                Image = "Report";

                trigger OnAction()
                begin
                    Rec.KVSPSAPrintJobComparison();
                end;
            }
            action(JobControllingOverview)
            {
                Caption = 'Job Controlling Overview';
                Image = "Report";

                trigger OnAction()
                begin
                    Rec.KVSPSAPrintJobControllingOverview();
                end;
            }
            action(JobReporting)
            {
                Caption = 'Projektauswertung';
                Image = "Report";

                trigger OnAction()
                var
                    JobLoc: Record Job;
                begin
                    Rec.TestField("No.");
                    JobLoc := Rec;
                    JobLoc.SetRecFilter();
                    Report.RunModal(Report::HISJobReporting, true, false, JobLoc);
                end;
            }
            group(HISHoermann)
            {
                Caption = 'Hörmann', Locked = true;
                action(HISDirectoryContrMgt)
                {
                    Caption = 'Directory Folder Construction Management';
                    Image = "Report";

                    trigger OnAction()
                    var
                        JobReportingMgt: Codeunit HISJobReportingMgt;
                    begin
                        JobReportingMgt.PrintDirectoryConstrMgt(Rec);
                    end;
                }
                action(HISProjectLabelConstr)
                {
                    Caption = 'Project label construction folder';
                    Image = "Report";

                    trigger OnAction()
                    var
                        JobReportingMgt: Codeunit HISJobReportingMgt;
                    begin
                        JobReportingMgt.PrintProjectLblConstrFolder(Rec);
                    end;
                }
                action(OrderOpening)
                {
                    Caption = 'Order opening';
                    Image = "Report";

                    trigger OnAction()
                    var
                        JobLoc: Record Job;
                    begin
                        Rec.TestField("No.");
                        JobLoc := Rec;
                        JobLoc.SetRecFilter();
                        Report.RunModal(Report::HISOrderOpening, true, false, JobLoc);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Category_Process';
                actionref(PSP_Promoted; PSP) { }
                actionref(PSPWithBudgetView_Promoted; PSPWithBudgetView) { }
                actionref(ExcelExport_Promoted; ExcelExport) { }
                actionref(JobBudgetActualComparison_Promoted; JobBudgetActualComparison) { }
                actionref(Statistics_Promoted; Statistics) { }
                actionref(LedgerEntries_Promoted; LedgerEntries) { }
                actionref(Documents_Promoted; Documents) { }
            }
            group(Category_Report)
            {
                Caption = 'Category_Report';
                actionref(JobReporting_Promoted; JobReporting) { }
                actionref(DirectoryContrMgt_Promoted; HISDirectoryContrMgt) { }
                actionref(ProjectLabelConstr_Promoted; HISProjectLabelConstr) { }
                actionref(OrderOpening_Promoted; OrderOpening) { }
                actionref(NotInvoicedLedgerEntry_Promoted; NotInvoicedLedgerEntry) { }
                actionref(JobDifferingQuantities_Promoted; JobDifferingQuantities) { }
                actionref(JobPlanActualComparison_Promoted; JobPlanActualComparison) { }
                actionref(JobControllingOverview_Promoted; JobControllingOverview) { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.KVSPSASetSecurityFilterOnRespCenter();
        Rec.SetFilter(Status, '<>%1', Enum::"Job Status"::Completed);
        Rec.SetRange(HISLost, false);
        if UseDateFilter then begin
            DateFilterFrom := CalcDate('<-1M>', Today);
            DateFilterTo := Today;
            Rec.SetFilter("Posting Date Filter", '%1..%2', DateFilterFrom, DateFilterTo);
        end;
    end;

    trigger OnAfterGetRecord()
    var
        ForecastCalculations: Codeunit HISForecastCalculations;
    begin
        JobReportingSetup.Get();
        if not UseDateFilter then
            Rec.SetFilter("Posting Date Filter", '%1..%2', GetEffectiveStartingDate(Rec), GetEffectiveEndingDate(Rec))
        else
            Rec.SetFilter("Posting Date Filter", '%1..%2', DateFilterFrom, DateFilterTo);

        SetAddFilter();
        Rec.KVSPSACalcIndicators();

        EntryNo := 1;
        TempEffortRangeBuffer.DeleteAll(false);
        TempEffortTypeInternalBuffer.DeleteAll(false);
        TempEffortTypeExternalBuffer.DeleteAll(false);
        TempEffortTypeTravelCostBuffer.DeleteAll(false);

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

        //    ForecastCalculations.CalcForecastValues(Rec, ForecastOrderValueLCY, ForecastCostsLCY, ForecastResultLCY, ForecastResultPerc, DateFilterWoStartingDate);

        CreateSoPBuffer(Rec);
        CreateEffortBuffers(Rec);
        Commitment := -Rec."HISPurchLiability w OH.L2(LCY)";
        PlannedCommitment := CalcPlannedCommitment(Rec);
        TempEffortRangeBuffer.SetRange(Type, Enum::HISPerformanceType::SectionOfPerformance);
        TempEffortRangeBuffer.CalcSums("Plan Qty.", "Plan Unit Cost (LCY)",
            "Plan Total Cost (LCY)",
            "Actual Qty.",
            "Actual Unit Cost (LCY)",
            "Actual Total Cost (LCY)",
            "Forecast Qty.",
            "Forecast Unit Cost (LCY)",
            "Forecast Total Cost (LCY)");
        PlanQty_SoP := TempEffortRangeBuffer."Plan Qty.";
        PlanTotalPriceLCY_SoP := TempEffortRangeBuffer."Plan Total Cost (LCY)";
        ActualQty_SoP := TempEffortRangeBuffer."Actual Qty.";
        ActualTotalPriceLCY_SoP := TempEffortRangeBuffer."Actual Total Cost (LCY)";
        ForecastQty_SoP := TempEffortRangeBuffer."Forecast Qty.";
        ForecastTotalPriceLCY_SoP := TempEffortRangeBuffer."Forecast Total Cost (LCY)";

        TempEffortTypeInternalBuffer.SetRange(Type, Enum::HISPerformanceType::InHouseEffort);
        TempEffortTypeInternalBuffer.CalcSums("Plan Qty.", "Plan Unit Cost (LCY)",
            "Plan Total Cost (LCY)",
            "Actual Qty.",
            "Actual Unit Cost (LCY)",
            "Actual Total Cost (LCY)",
            "Forecast Qty.",
            "Forecast Unit Cost (LCY)",
            "Forecast Total Cost (LCY)");
        PlanQty_IntEff := TempEffortTypeInternalBuffer."Plan Qty.";
        PlanTotalPriceLCY_IntEff := TempEffortTypeInternalBuffer."Plan Total Cost (LCY)";
        ActualQty_IntEff := TempEffortTypeInternalBuffer."Actual Qty.";
        ActualTotalPriceLCY_IntEff := TempEffortTypeInternalBuffer."Actual Total Cost (LCY)";
        ForecastQty_IntEff := TempEffortTypeInternalBuffer."Forecast Qty.";
        ForecastTotalPriceLCY_IntEff := TempEffortTypeInternalBuffer."Forecast Total Cost (LCY)";

        TempEffortTypeExternalBuffer.SetRange(Type, Enum::HISPerformanceType::ExternalEffort);
        TempEffortTypeExternalBuffer.CalcSums("Plan Qty.", "Plan Unit Cost (LCY)",
                   "Plan Total Cost (LCY)",
                   "Actual Total Cost (LCY)",
                   "Forecast Total Cost (LCY)");
        ForeignPlanLCY_ExtEff := TempEffortTypeExternalBuffer."Plan Total Cost (LCY)";
        ForeignActualLCY_ExtEff := TempEffortTypeExternalBuffer."Actual Total Cost (LCY)";
        ForecastLCY_ExtEff := TempEffortTypeExternalBuffer."Forecast Total Cost (LCY)";

        TempEffortTypeTravelCostBuffer.SetRange(Type, Enum::HISPerformanceType::TravelCost);
        TempEffortTypeTravelCostBuffer.CalcSums("Plan Qty.", "Plan Unit Cost (LCY)",
            "Plan Total Cost (LCY)",
            "Actual Qty.",
            "Actual Unit Cost (LCY)",
            "Actual Total Cost (LCY)",
            "Forecast Qty.",
            "Forecast Unit Cost (LCY)",
            "Forecast Total Cost (LCY)");
        PlanQty_TravCost := TempEffortTypeTravelCostBuffer."Plan Qty.";
        PlanTotalPriceLCY_TravCost := TempEffortTypeTravelCostBuffer."Plan Total Cost (LCY)";
        ActualQty_TravCost := TempEffortTypeTravelCostBuffer."Actual Qty.";
        ActualTotalPriceLCY_TravCost := TempEffortTypeTravelCostBuffer."Actual Total Cost (LCY)";
        ForecastQty_TravCost := TempEffortTypeTravelCostBuffer."Forecast Qty.";
        ForecastTotalPriceLCY_TravCost := TempEffortTypeTravelCostBuffer."Forecast Total Cost (LCY)";

        CalcAccSchedule();

        SetGLIntegration(Rec."No.");
    end;

    trigger OnAfterGetCurrRecord()
    begin
        SetAddFilter();
    end;

    var
        TempEffortRangeBuffer, TempEffortTypeExternalBuffer, TempEffortTypeInternalBuffer, TempEffortTypeTravelCostBuffer : Record HISJobReportingBuffer;
        JobReportingSetup: Record HISJobReportingSetup;
        OutlineAgreementSetup: Record "HISOutline Agreement Setup";
        JobStatisticMgt: Codeunit "HISJob Statistic Mgt.";
        AccSchedManagement: Codeunit KVSPSAJobAccSchedManagement;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        UseDateFilter: Boolean;
        DateFilterFrom: Date;
        DateFilterTo: Date;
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
        SalesAmountLCY: Decimal;
        EntryNo: Integer;
        i_Global: Integer;
        j_Global: Integer;
        C_PSA_NoActivePSPErr: Label 'There is no active PSP.';
        ActualResultPerc: Text;
        ColumnTextDisplayed: array[10, 10] of Text;
        DateFilter: Text;
        DateFilterWoStartingDate: Text;
        ForecastResultPerc: Text;
        PlanResultPerc: Text;

    internal procedure GetSelectionFilter(): Text
    var
        JobLoc: Record Job;
        RecRefLoc: RecordRef;
    begin
        CurrPage.SetSelectionFilter(JobLoc);
        RecRefLoc.GetTable(JobLoc);
        exit(SelectionFilterManagement.GetSelectionFilter(RecRefLoc, JobLoc.FieldNo("No.")));
    end;

    internal procedure SetSelection(var JobPar: Record Job)
    begin
        CurrPage.SetSelectionFilter(JobPar);
    end;

    local procedure AddExtEffort(EffortTypePar: Record HISEffortType; PlanAmount: Decimal; ActualAmount: Decimal)
    var
        ForecastCalculations: Codeunit HISForecastCalculations;
    begin
        TempEffortTypeExternalBuffer.Init();
        TempEffortTypeExternalBuffer."Entry No." := EntryNo;
        TempEffortTypeExternalBuffer.Validate(EffortTypeCode, EffortTypePar.Code);

        TempEffortTypeExternalBuffer."Plan Total Cost (LCY)" := PlanAmount;
        CalcPriceByQtyTotal(TempEffortTypeExternalBuffer."Plan Qty.", TempEffortTypeExternalBuffer."Plan Total Cost (LCY)", TempEffortTypeExternalBuffer."Plan Unit Cost (LCY)");

        TempEffortTypeExternalBuffer."Actual Total Cost (LCY)" := ActualAmount;
        CalcPriceByQtyTotal(TempEffortTypeExternalBuffer."Actual Qty.", TempEffortTypeExternalBuffer."Actual Total Cost (LCY)", TempEffortTypeExternalBuffer."Actual Unit Cost (LCY)");

        //      ForecastCalculations.CalcForeCastByEffortType(Rec, EffortTypePar, TempEffortTypeExternalBuffer."Forecast Qty.", TempEffortTypeExternalBuffer."Forecast Unit Cost (LCY)", TempEffortTypeExternalBuffer."Forecast Total Cost (LCY)", DateFilterWoStartingDate);

        if EffortTypePar."Use Diff. in Rem Budget" then
            TempEffortTypeExternalBuffer."Difference (LCY)" := TempEffortTypeExternalBuffer."Plan Total Cost (LCY)" - TempEffortTypeExternalBuffer."Actual Total Cost (LCY)"
        else
            TempEffortTypeExternalBuffer."Difference (LCY)" := 0;

        TempEffortTypeExternalBuffer.Insert(true);
    end;

    local procedure AddInHouseEffort(EffortTypePar: Record HISEffortType; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    var
        ForecastCalculations: Codeunit HISForecastCalculations;
    begin
        TempEffortTypeInternalBuffer.Init();
        TempEffortTypeInternalBuffer."Entry No." := EntryNo;
        TempEffortTypeInternalBuffer.Validate(EffortTypeCode, EffortTypePar.Code);

        TempEffortTypeInternalBuffer."Plan Qty." := PlanQtyPar;
        TempEffortTypeInternalBuffer."Plan Total Cost (LCY)" := PlanAmtPar;
        CalcPriceByQtyTotal(TempEffortTypeInternalBuffer."Plan Qty.", TempEffortTypeInternalBuffer."Plan Total Cost (LCY)", TempEffortTypeInternalBuffer."Plan Unit Cost (LCY)");

        TempEffortTypeInternalBuffer."Actual Qty." := ActualQtyPar;
        TempEffortTypeInternalBuffer."Actual Total Cost (LCY)" := ActualAmtPar;
        CalcPriceByQtyTotal(TempEffortTypeInternalBuffer."Actual Qty.", TempEffortTypeInternalBuffer."Actual Total Cost (LCY)", TempEffortTypeInternalBuffer."Actual Unit Cost (LCY)");

        //      ForecastCalculations.CalcForeCastByEffortType(Rec, EffortTypePar, TempEffortTypeInternalBuffer."Forecast Qty.", TempEffortTypeInternalBuffer."Forecast Unit Cost (LCY)", TempEffortTypeInternalBuffer."Forecast Total Cost (LCY)", DateFilterWoStartingDate);
        TempEffortTypeInternalBuffer.Insert(true);
    end;

    local procedure AddSoP(EffortRangePar: Record HISEffortRange; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    var
        ForecastCalculations: Codeunit HISForecastCalculations;
    begin
        TempEffortRangeBuffer.Init();
        TempEffortRangeBuffer."Entry No." := EntryNo;
        TempEffortRangeBuffer.Validate(EffortRangeCode, EffortRangePar.Code);

        TempEffortRangeBuffer."Plan Qty." := PlanQtyPar;
        TempEffortRangeBuffer."Plan Total Cost (LCY)" := PlanAmtPar;
        CalcPriceByQtyTotal(TempEffortRangeBuffer."Plan Qty.", TempEffortRangeBuffer."Plan Total Cost (LCY)", TempEffortRangeBuffer."Plan Unit Cost (LCY)");

        TempEffortRangeBuffer."Actual Qty." := ActualQtyPar;
        TempEffortRangeBuffer."Actual Total Cost (LCY)" := ActualAmtPar;
        CalcPriceByQtyTotal(TempEffortRangeBuffer."Actual Qty.", TempEffortRangeBuffer."Actual Total Cost (LCY)", TempEffortRangeBuffer."Actual Unit Cost (LCY)");

        //     ForecastCalculations.CalcForeCastSOP(Rec, EffortRangePar, TempEffortRangeBuffer."Forecast Qty.", TempEffortRangeBuffer."Forecast Unit Cost (LCY)", TempEffortRangeBuffer."Forecast Total Cost (LCY)", DateFilterWoStartingDate);
        TempEffortRangeBuffer.Insert(true);
    end;

    local procedure AddTravelCosts(EffortTypePar: Record HISEffortType; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    var
        ForecastCalculations: Codeunit HISForecastCalculations;
    begin
        TempEffortTypeTravelCostBuffer.Init();
        TempEffortTypeTravelCostBuffer."Entry No." := EntryNo;
        TempEffortTypeTravelCostBuffer.Validate(EffortTypeCode, EffortTypePar.Code);
        if not EffortTypePar."Print Amount Only" then
            TempEffortTypeTravelCostBuffer."Plan Qty." := PlanQtyPar;
        TempEffortTypeTravelCostBuffer."Plan Total Cost (LCY)" := PlanAmtPar;
        CalcPriceByQtyTotal(TempEffortTypeTravelCostBuffer."Plan Qty.", TempEffortTypeTravelCostBuffer."Plan Total Cost (LCY)", TempEffortTypeTravelCostBuffer."Plan Unit Cost (LCY)");

        if not EffortTypePar."Print Amount Only" then
            TempEffortTypeTravelCostBuffer."Actual Qty." := ActualQtyPar;
        TempEffortTypeTravelCostBuffer."Actual Total Cost (LCY)" := ActualAmtPar;
        CalcPriceByQtyTotal(TempEffortTypeTravelCostBuffer."Actual Qty.", TempEffortTypeTravelCostBuffer."Actual Total Cost (LCY)", TempEffortTypeTravelCostBuffer."Actual Unit Cost (LCY)");

        //    ForecastCalculations.CalcForeCastByEffortType(Rec, EffortTypePar, TempEffortTypeTravelCostBuffer."Forecast Qty.", TempEffortTypeTravelCostBuffer."Forecast Unit Cost (LCY)", TempEffortTypeTravelCostBuffer."Forecast Total Cost (LCY)", DateFilterWoStartingDate);
        TempEffortTypeTravelCostBuffer.Insert(true);
    end;

    local procedure CalcAccSchedule()
    var
        AnalysisView: Record "Analysis View";
        GLSetup: Record "General Ledger Setup";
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
        JobAccScheduleLine.SetRange(HISIncludeInProjectControl, true);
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
                        ColumnValuesDisplayed[i, j] := AccSchedManagement.CalcCell(JobAccScheduleLine, JobColumnLayout, false);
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

    local procedure CalcActualCosts(JobPar: Record Job): Decimal
    var
        JobLEdgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLEdgerEntryAdd.Reset();
        JobLEdgerEntryAdd.SetRange(JobNo, JobPar."No.");
        JobLEdgerEntryAdd.SetRange(EntryType, Enum::"Job Journal Line Entry Type"::Usage);
        JobLEdgerEntryAdd.SetFilter(PostingDate, DateFilter);
        JobLEdgerEntryAdd.CalcSums(TotalCostWithOhL2LCY);
        exit(JobLEdgerEntryAdd.TotalCostWithOhL2LCY);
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
        JobLedgerEntryAdd.CalcSums(TotalCostWithOhL2LCY);
        exit(JobLedgerEntryAdd.TotalCostWithOhL2LCY);
    end;

    local procedure CalcBonusValuePlanLCY(JobPar: Record Job): Decimal
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        if OutlineAgreementSetup."Work Package Accruals" = '' then
            exit(0);
        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("Job No.", JobPar."No.");
        KVSPSAJobPSPLine.SetRange(Active, true);
        KVSPSAJobPSPLine.SetRange("No.", OutlineAgreementSetup."Work Package Accruals");
        // START KVS014.stw
        KVSPSAJobPSPLine.SetFilter("Starting Date", DateFilterWoStartingDate);
        // STOP KVS014.stw
        KVSPSAJobPSPLine.CalcSums("Total Price (LCY)");
        exit(KVSPSAJobPSPLine."Total Price (LCY)");
    end;

    local procedure CalcOpenOrderValueLCY(pJobNo: Code[20]): Decimal
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.SetRange("Document Type", PurchaseLine."Document Type"::Order);
        PurchaseLine.SetRange("Job No.", pJobNo);
        PurchaseLine.SetFilter("Outstanding Qty. (Base)", '<>%1', 0);
        PurchaseLine.SetFilter(Type, '<>%1', 0);
        PurchaseLine.CalcSums("Outstanding Amt. Ex. VAT (LCY)");
        exit(PurchaseLine."Outstanding Amt. Ex. VAT (LCY)");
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
        PSAJobPSPLineLoc.SetAutoCalcFields(HISBudgetTotalCostWithOhL2LCY);
        if PSAJobPSPLineLoc.FindSet(false) then
            repeat
                TotalRetVal := TotalRetVal + PSAJobPSPLineLoc.HISBudgetTotalCostWithOhL2LCY;
            until PSAJobPSPLineLoc.Next() = 0;
    end;

    local procedure CalcPlannedCommitment(JobPar: Record Job) PlannedCommitRetVal: Decimal
    var
        EffortTypeLoc: Record HISEffortType;
        PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
        PlannedAmtLoc: Decimal;
    begin
        EffortTypeLoc.Reset();
        EffortTypeLoc.SetRange(EffortSource, EffortTypeLoc.EffortSource::External);
        if not EffortTypeLoc.FindSet(false) then
            exit(0);

        repeat
            PSAJobBudgetLineLoc.Reset();
            PSAJobBudgetLineLoc.SetRange("Job No.", JobPar."No.");
            PSAJobBudgetLineLoc.SetRange(Active, true);
            PSAJobBudgetLineLoc.SetRange(HISEffortTypeCode, EffortTypeLoc.Code);
            PSAJobBudgetLineLoc.SetFilter("Starting Date", DateFilterWoStartingDate);
            PSAJobBudgetLineLoc.SetAutoCalcFields(HISBudgetTotalCostWithOhL2LCY, HISUsageTotalCostWithOhL2LCY, HISCommitmentWOHLvl2LCY);
            if PSAJobBudgetLineLoc.FindSet(false) then
                repeat
                    PlannedAmtLoc :=
                        PSAJobBudgetLineLoc.HISBudgetTotalCostWithOhL2LCY -
                        PSAJobBudgetLineLoc.HISUsageTotalCostWithOhL2LCY -
                        PSAJobBudgetLineLoc.HISCommitmentWOHLvl2LCY;
                    if PlannedAmtLoc > 0 then
                        PlannedCommitRetVal := PlannedCommitRetVal + PlannedAmtLoc;
                until PSAJobBudgetLineLoc.Next() = 0;
        until EffortTypeLoc.Next() = 0;
        exit(PlannedCommitRetVal);
    end;

    local procedure CalcPriceByQtyTotal(QtyPar: Decimal; TotalPar: Decimal; var UnitVar: Decimal)
    begin
        if QtyPar <> 0 then
            UnitVar := TotalPar / QtyPar
        else
            UnitVar := 0;
        UnitVar := Round(UnitVar, 0.01);
    end;

    local procedure CalcResult(SalePar: Decimal; CostPar: Decimal; var ResultVar: Decimal; var ResultPercVar: Text)
    var
        ResultPercLoc: Decimal;
        ValuePercTok: Label '%1%', Locked = true;
    begin
        ResultVar := SalePar + CostPar;
        if SalePar <> 0 then
            ResultPercLoc := Round(ResultVar / SalePar * 100, 0.1)
        else
            ResultPercLoc := 0;
        ResultPercVar := StrSubstNo(ValuePercTok, Format(ResultPercLoc, 0, '<Sign><Integer Thousand><Decimals,2>'));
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
            case EffortType.EffortSource of
                Enum::HISEffortSourceType::Internal:
                    AddInHouseEffort(
                        EffortType,
                        BudgetLinesPerEffortType.Sum_Quantity_Base, BudgetLinesPerEffortType.Sum_BudgetTotalCostWithOhL2LCY,  // PlanMenge und PlanEK Betrag
                        BudgetLinesPerEffortType.Sum_Usage_Qty_Base, BudgetLinesPerEffortType.Sum_UsageTotalCostWithOhL2LCY); // Verbrauch zu Verkaufsbetrag
                Enum::HISEffortSourceType::External:
                    AddExtEffort(
                        EffortType,
                        BudgetLinesPerEffortType.Sum_BudgetTotalCostWithOhL2LCY,  // PlanEK Betrag
                        BudgetLinesPerEffortType.Sum_UsageTotalCostWithOhL2LCY); // Verbrauch zu EK Betrag
                Enum::HISEffortSourceType::TravelCost:
                    AddTravelCosts(
                        EffortType,
                        BudgetLinesPerEffortType.Sum_Quantity_Base, BudgetLinesPerEffortType.Sum_BudgetTotalCostWithOhL2LCY,  // PlanMenge und PlanEK Betrag
                        BudgetLinesPerEffortType.Sum_Usage_Qty_Base, BudgetLinesPerEffortType.Sum_UsageTotalCostWithOhL2LCY); // Verbrauch zu Verkaufsbetrag
                else
                    EffortType.TestField(EffortSource);
            end;
            EntryNo := EntryNo + 1;
        end;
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
                PSPLinesPerEffortRangeLoc.Sum_Quantity, PSPLinesPerEffortRangeLoc.Sum_PSPTotalCostWithOhL2LCY,
                PSPLinesPerEffortRangeLoc.Sum_Usage_Quantity_Base, PSPLinesPerEffortRangeLoc.Sum_UsageTotalCostWithOhL2LCY);
            EntryNo := EntryNo + 1;
        end;
    end;

    local procedure GetValueFromJobEvaluationEntry(var JobVar: Record Job; GLIntegrationCodeFilterPar: Text): Decimal
    var
        JobEvaluationEntryLoc: Record "KVSPSAJob Evaluation Entry";
        ActivationAmtLoc: Decimal;
        i: Integer;
    begin
        if GLIntegrationCodeFilterPar = '' then
            exit(0);

        for i := 0 to 1 do begin
            JobEvaluationEntryLoc.Reset();
            JobEvaluationEntryLoc.SetRange("Job No.", JobVar."No.");
            JobEvaluationEntryLoc.SetFilter("G/L Integration", GLIntegrationCodeFilterPar);
            JobEvaluationEntryLoc.SetFilter("Posting Date", DateFilter);
            JobEvaluationEntryLoc.SetRange("Evaluation Type", i);
            JobEvaluationEntryLoc.CalcSums("Post. Evaluation Amount");
            if i = 0 then
                ActivationAmtLoc := JobEvaluationEntryLoc."Post. Evaluation Amount"
            else
                ActivationAmtLoc := ActivationAmtLoc - JobEvaluationEntryLoc."Post. Evaluation Amount";
        end;
        exit(ActivationAmtLoc);
    end;

    local procedure GetEffectiveStartingDate(JobPar: Record Job): Date
    begin
        if JobPar."Starting Date" <> 0D then
            exit(JobPar."Starting Date");
        exit(DMY2Date(01, 01, Date2DMY(WorkDate(), 3)));
    end;

    local procedure GetEffectiveEndingDate(JobPar: Record Job): Date
    begin
        if JobPar."Ending Date" <> 0D then
            exit(JobPar."Ending Date");
        exit(DMY2Date(31, 12, Date2DMY(WorkDate(), 3)));
    end;

    local procedure SetAddFilter()
    begin
        if not UseDateFilter then
            DateFilter := Format(GetEffectiveStartingDate(Rec)) + '..' + Format(GetEffectiveEndingDate(Rec))
        else
            DateFilter := Rec.GetFilter("Posting Date Filter");
        DateFilterWoStartingDate := '..' + Format(GetEffectiveEndingDate(Rec));
    end;

    local procedure SetGLIntegration(pJobNo: Code[20])
    var
        JobLoc: Record Job;
        GLIntegration: Record "KVSPSAG/L Integration Code";
        i: Integer;
        j: Integer;
    begin
        if not JobLoc.Get(pJobNo) then
            exit;
        i := i_Global;
        j := j_Global;

        GLIntegration.SetCurrentKey("HISJob Reporting Order");
        GLIntegration.SetRange("HISPrint in Job Reporting", true);
        if GLIntegration.FindSet() then
            repeat
                ColumnValuesDisplayed[i, j] := GetValueFromJobEvaluationEntry(JobLoc, GLIntegration.Code);
                ColumnTextDisplayed[i, j] := GLIntegration.Description;
                if i = 10 then begin
                    j += 1;
                    i := 1;
                end else
                    i += 1;
            until GLIntegration.Next() = 0;
    end;
}