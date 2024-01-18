page 50013 "HISJob Cockpit"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS033  2019-12-03  DAKO                 Object created.
    // 002 HIS062  2020-02-12  DAKO                 Calc. Actual Result optional with Plan value

    Caption = 'Job Controling';
    PageType = List;
    SourceTable = Job;

    layout
    {
        area(content)
        {
            group(Control50000)
            {
                ShowCaption = false;
                field(UseDateFilter; UseDateFilter)
                {
                    Caption = 'Use Date Filter';

                    trigger OnValidate()
                    begin
                        if UseDateFilter then
                            SetFilter("Posting Date Filter", '%1..%2', CalcDate('<-1M>', Today), Today)
                        else
                            SetFilter("Posting Date Filter", '%1..%2', "Starting Date", "Ending Date");
                        SetAddFilter;
                        CurrPage.Update;
                    end;
                }
            }
            repeater(Group)
            {
                Editable = false;
                field("No."; "No.")
                {
                    Editable = false;
                    TableRelation = Job."No.";
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                    Visible = false;
                }
                field("Creation Date"; "Creation Date")
                {
                    Visible = false;
                }
                field(Status; Status)
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                    TableRelation = "Dimension Value".Code WHERE ("Global Dimension No." = CONST (1));
                    Visible = false;
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                    Visible = false;
                }
                field(Blocked; Blocked)
                {
                    Visible = false;
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                    Visible = false;
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    Visible = false;
                }
                field("Sell-to Name"; "Sell-to Name")
                {
                    Visible = false;
                }
                field("Quote Value (LCY)"; "Quote Value (LCY)")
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
        area(factboxes)
        {
            part(Control60187; "Job FactBox")
            {
                SubPageLink = "No." = FIELD ("No.");
            }
            part(Control60190; "Job Adv.-Invoice Plan FactBox")
            {
                SubPageLink = "Job No." = FIELD ("No.");
                Visible = false;
            }
            part(Control60193; "Job No. of Prices FactBox")
            {
                SubPageLink = "No." = FIELD ("No.");
                Visible = false;
            }
            part(Control60192; "Job WIP/Recognition FactBox")
            {
                SubPageLink = "No." = FIELD ("No.");
                Visible = false;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Job")
            {
                Caption = '&Job';
                Image = Job;
                action("Excel Export")
                {
                    Image = Excel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        JobLoc: Record Job;
                    begin
                        JobLoc.CopyFilters(Rec);
                        REPORT.RunModal(REPORT::"Job Control 2 Excel", true, false, JobLoc);
                    end;
                }
                action(Statistics)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    Promoted = true;
                    PromotedCategory = Process;
                    RunObject = Page "Job Statistics PSA";
                    RunPageLink = "No." = FIELD ("No."),
                                  "Resource Filter" = FIELD ("Resource Filter"),
                                  "Posting Date Filter" = FIELD ("Posting Date Filter"),
                                  "Phase Filter" = FIELD ("Phase Filter"),
                                  "Task Filter" = FIELD ("Task Filter"),
                                  "Step Filter" = FIELD ("Step Filter"),
                                  "Resource Gr. Filter" = FIELD ("Resource Gr. Filter");
                    ShortCutKey = 'F7';
                }
                action("Co&mments")
                {
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Comment Sheet";
                    RunPageLink = "Table Name" = CONST (Job),
                                  "No." = FIELD ("No.");
                }
                action("<Action5025857>")
                {
                    Caption = '&Beginning Text';
                    Image = BeginningText;

                    trigger OnAction()
                    begin
                        // Start psa08.rd
                        ShowJOBTextLines(0);
                        // Stop psa08.rd
                    end;
                }
                action("<Action5025858>")
                {
                    Caption = '&Ending Text';
                    Image = EndingText;

                    trigger OnAction()
                    begin
                        // Start psa08.rd
                        ShowJOBTextLines(1);
                        // Stop psa08.rd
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
                        RunObject = Page "Default Dimensions";
                        RunPageLink = "Table ID" = CONST (167),
                                      "No." = FIELD ("No.");
                        ShortCutKey = 'Shift+Ctrl+D';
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
                            DefaultDimensionsMultipleLoc.SetMultiRecord(Job, FieldNo("No."));
                            DefaultDimensionsMultipleLoc.RunModal;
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
                        RunObject = Page "Job Ledger Entries";
                        RunPageLink = "Job No." = FIELD ("No.");
                        RunPageView = SORTING ("Job No.", "Posting Date");
                        ShortCutKey = 'Ctrl+F7';
                    }
                    action("Time Ledger Entries")
                    {
                        Caption = 'Time Ledger Entries';
                        Image = JobLedger;
                        RunObject = Page "Job-Time Ledger Entries";
                        RunPageLink = "Job No." = FIELD ("No.");
                    }
                    action("Invoice Ledger Entry")
                    {
                        Caption = 'Invoice Ledger Entry';
                        Image = Entry;
                        RunObject = Page "Posted Invoice Ledger Entries";
                        RunPageLink = "Job No." = FIELD ("No.");
                        RunPageView = SORTING ("Job No.");
                    }
                    action("Job Evaluation Entries")
                    {
                        Caption = 'Job Evaluation Entries';
                        Image = WIPEntries;
                        RunObject = Page "Job Evaluation Entries";
                        RunPageLink = "Job No." = FIELD ("No.");
                        RunPageView = SORTING ("Job No.", "Posting Date");
                    }
                }
                action("Change Log")
                {
                    Caption = 'Change Log';
                    Image = ChangeLog;

                    trigger OnAction()
                    begin
                        // START PSA036.stw
                        ShowChangeLogEntries;
                        // STOP PSA036.stw
                    end;
                }
                action("Sales Doc - Job Budget-Changing Log")
                {
                    Caption = 'Sales Doc - Job Budget-Changing Log';
                    Image = ChangeLog;
                    RunObject = Page "Sales - JobBudget Changing Log";
                    RunPageLink = "Job No." = FIELD ("No.");
                    RunPageMode = View;
                    RunPageView = SORTING ("Job No.", "Changing Date");
                }
                separator(Action60075)
                {
                }
                action("Interaction Log E&ntries")
                {
                    Caption = 'Interaction Log E&ntries';
                    Image = InteractionLog;
                    RunObject = Page "Interaction Log Entries";
                    RunPageLink = "Job No." = FIELD ("No.");
                    RunPageView = SORTING ("Job No.", Date);
                }
                action("D&ocuments")
                {
                    Caption = 'D&ocuments';
                    Image = Navigate;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        // START PSA038.stw
                        DocumentNavigate;
                        // STOP PSA038.stw
                    end;
                }
                action(Steps)
                {
                    Caption = 'Steps';
                    Image = "1099Form";
                    RunObject = Page Steps;
                    RunPageLink = "Job No." = FIELD ("No.");
                }
                action(Licenses)
                {
                    Caption = 'Licenses';
                    Description = 'SUPS001';
                    Image = SerialNo;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                    RunObject = Page Page72033;
                    RunPageLink = Field2 = FIELD ("No.");
                    RunPageView = SORTING (Field1, Field2);
                }
                group("&Job Evaluation")
                {
                    Caption = '&Job Evaluation';
                    Image = WIP;
                    action("&Progress")
                    {
                        Caption = '&Progress';
                        Image = WIP;
                        RunObject = Page "Job Progress";
                        RunPageLink = "Job No." = FIELD ("No.");
                    }
                    action("Job &Evaluation Books")
                    {
                        Caption = 'Job &Evaluation Books';
                        Image = DepreciationBooks;
                        RunObject = Page "Job Evaluation Books";
                        RunPageLink = "Job No." = FIELD ("No.");
                    }
                    action("JobE&valuation")
                    {
                        Caption = 'JobE&valuation';
                        Image = WIP;
                        RunObject = Page "Job Evaluation";
                        RunPageLink = "No." = FIELD ("No.");
                    }
                    action("Evaluation &Templates")
                    {
                        Caption = 'Evaluation &Templates';
                        Image = Template;
                        RunObject = Page "Job Evaluation Template";
                        RunPageLink = "Job No." = FIELD ("No.");
                        RunPageView = SORTING ("Job No.", "Evaluation Book Code", "Posting Period");
                    }
                    action("&Posted Evaluation Templates")
                    {
                        Caption = '&Posted Evaluation Templates';
                        Image = PostingEntries;
                        RunObject = Page "Posted Job Eval. Template List";
                        RunPageLink = "Job No." = FIELD ("No.");
                        RunPageView = SORTING ("Job No.", "Evaluation Book Code", "Posting Period");
                    }
                }
                separator(Action60064)
                {
                }
                action("C&ontacts")
                {
                    Caption = 'C&ontacts';
                    Image = ContactPerson;
                    RunObject = Page "Job Contacts";
                    RunPageLink = "Job No." = FIELD ("No.");
                }
                action("Job-Team")
                {
                    Caption = 'Job-Team';
                    Image = Users;
                    RunObject = Page "Job Team Setup";
                    RunPageLink = "Job No." = FIELD ("No.");
                }
                action("Budget To-dos")
                {
                    Caption = 'Budget To-dos';
                    Image = TaskList;

                    trigger OnAction()
                    var
                        PageBudgetLinesWithToDoLoc: Page "Budget Lines with To-do";
                    begin
                        // Start psa25.dde
                        Clear(PageBudgetLinesWithToDoLoc);
                        PageBudgetLinesWithToDoLoc.DefJobNo("No.");
                        PageBudgetLinesWithToDoLoc.RunModal;
                        // Start psa25.dde
                    end;
                }
                action("Job IC Partners")
                {
                    Caption = 'Job IC Partners';
                    Image = IntercompanyOrder;
                    RunObject = Page "Job IC Partners";
                    RunPageLink = "Job No." = FIELD ("No.");
                }
                separator(Action60059)
                {
                }
                action("Pre Payment Plan")
                {
                    Caption = 'Pre Payment Plan';
                    Image = PaymentDays;
                    Visible = ShowAZ;

                    trigger OnAction()
                    var
                        AdvPlanEntry: Page "Advance Planning Chart";
                    begin
                        AdvPlanEntry.JobPlan(Rec);
                        AdvPlanEntry.Run;
                    end;
                }
                action("Adv. Cust. Ledger Entries")
                {
                    Caption = 'Adv. Cust. Ledger Entries';
                    Image = CustomerLedger;
                    RunObject = Page "Cust.Advance Ledger Entries";
                    RunPageLink = "Customer No." = FIELD ("Bill-to Customer No."),
                                  "Adv. Source Type" = CONST (Job),
                                  "Adv. Source No." = FIELD ("No.");
                    RunPageView = SORTING ("Customer No.", "Advance Document Type", Advance, "Adv. Source Type", "Adv. Source No.", "Posting Date")
                                  WHERE ("Advance Document Type" = FILTER (<> " "));
                    Visible = ShowAZ;
                }
                action("Ad&v. Statistic")
                {
                    Caption = 'Ad&v. Statistic';
                    Image = Statistics;
                    Visible = ShowAZ;

                    trigger OnAction()
                    var
                        AdvStatistic: Page "Adv. SourceNo. Statistics";
                    begin
                        Clear(AdvStatistic);
                        AdvStatistic.SetSource(1, "No.");
                        AdvStatistic.RunModal;
                    end;
                }
                action("Payment Plan")
                {
                    Caption = 'Payment Plan';
                    Image = PaymentDays;

                    trigger OnAction()
                    var
                        formJobPaymPlanChart: Page "Job Payment Planning Chart";
                    begin
                        formJobPaymPlanChart.SetJob(Rec);
                        formJobPaymPlanChart.RunModal;
                        Clear(formJobPaymPlanChart);
                    end;
                }
            }
            group("&Prices")
            {
                Caption = '&Prices';
                Image = Price;
                action(Resource)
                {
                    Caption = 'Resource';
                    Image = Resource;
                    RunObject = Page "Job Resource Prices";
                    RunPageLink = "Job No." = FIELD ("No.");
                }
                action(Item)
                {
                    Caption = 'Item';
                    Image = Item;
                    RunObject = Page "Job Item Prices";
                    RunPageLink = "Job No." = FIELD ("No.");
                }
                action("G/L Account")
                {
                    Caption = 'G/L Account';
                    Image = JobPrice;
                    RunObject = Page "Job G/L Account Prices";
                    RunPageLink = "Job No." = FIELD ("No.");
                }
                action("IC Partner Resource Prices")
                {
                    Caption = 'IC Partner Resource Prices';
                    Image = SalesPrices;
                    RunObject = Page "Job IC Partner Resource Prices";
                    RunPageLink = "Job No." = FIELD ("No.");
                }
            }
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Enabled = false;
                Visible = false;
                action(JobAdditionRates)
                {
                    Caption = 'Job Addition Rates';
                    Enabled = false;
                    Image = LineDiscount;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                    RunObject = Page "Job Addition Rates";
                    RunPageLink = "Job No." = FIELD ("No.");
                    RunPageView = SORTING ("Job No.", "Addition Code", "Gen. Product Posting Group", "Starting Date");
                    Visible = false;
                }
            }
        }
        area(processing)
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
                    ShortCutKey = 'Shift+F9';

                    trigger OnAction()
                    begin
                        // START PSA036.stw
                        ShowPSP;
                        // STOP PSA036.stw
                    end;
                }
                action("PSP (List)")
                {
                    Caption = 'PSP (List)';
                    Image = ResourcePlanning;
                    RunObject = Page "PSA Job PSP List";
                    RunPageLink = "Job No." = FIELD ("No.");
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
                        // START PSA036.stw
                        ShowPSPWithBudget(false);
                        // STOP PSA036.stw
                    end;
                }
                action("PSP with budget (Active Positions only)")
                {
                    Caption = 'PSP with budget (Active Positions only)';
                    Image = ProdBOMMatrixPerVersion;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        // START PSA036.stw
                        ShowPSPWithBudget(true);
                        // STOP PSA036.stw
                    end;
                }
                action("PSP Scheduling")
                {
                    Caption = 'PSP Scheduling';
                    Image = CalculateSimulation;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    begin
                        // START PSA038.stw
                        StartPSPPlanning;
                        // STOP PSA038.stw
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
                        // START PSA036.stw
                        ShowPSPCompare;
                        // STOP PSA036.stw
                    end;
                }
                action("Budget To-Dos Overview")
                {
                    Caption = 'Budget To-Dos Overview';
                    Image = TaskList;

                    trigger OnAction()
                    var
                        PagePSPJobBudToDoOverviewLoc: Page "PSP - Job Budget To-Do Overvie";
                    begin
                        // Start psa25.dde
                        Clear(PagePSPJobBudToDoOverviewLoc);
                        PagePSPJobBudToDoOverviewLoc.DefJobNo("No.");
                        PagePSPJobBudToDoOverviewLoc.RunModal;
                        // Stop psa25.dde
                    end;
                }
                action("Budg. Resources")
                {
                    Caption = 'Budg. Resources';
                    Image = ListPage;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    var
                        BudgetOverviewLoc: Record "Budget Overview";
                        BudgetOverviewPageLoc: Page "Budget Overview";
                        PSAJobPSPHeaderLoc: Record "PSA Job PSP-Header";
                    begin
                        // Start PSA056.dde
                        TestField("No.");
                        PSAJobPSPHeaderLoc.Reset;
                        PSAJobPSPHeaderLoc.SetRange("Job No.", "No.");
                        PSAJobPSPHeaderLoc.SetRange(Active, true);
                        if PSAJobPSPHeaderLoc.IsEmpty then begin
                            Error(C_PSA_NoActivePSPErr);
                        end;

                        CalcFields("Active Job Budget Name", "Active Version No.");
                        BudgetOverviewLoc.Reset;
                        BudgetOverviewLoc.SetRange("Job No.", "No.");
                        BudgetOverviewLoc.SetRange("Job Budget Name", "Active Job Budget Name");
                        BudgetOverviewLoc.SetRange("Version No.", "Active Version No.");
                        BudgetOverviewPageLoc.SetTableView(BudgetOverviewLoc);
                        BudgetOverviewPageLoc.RunModal;
                        // Stop PSA056.dde
                    end;
                }
                action("Create PSP from job &template")
                {
                    Caption = 'Create PSP from job &template';
                    Image = NewSparkle;

                    trigger OnAction()
                    begin
                        InsertPSPFromTemplatePages;
                    end;
                }
                action("Job Budget Calc. Defaults")
                {
                    Caption = 'Job Budget Calc. Defaults';
                    Image = CalculatePlanChange;
                    RunObject = Page "Job Budget Calc. Defaults";
                    RunPageLink = "Job No." = FIELD ("No.");
                }
                action("<Action5025889>")
                {
                    Caption = 'MS Project E&xport';
                    Image = Export;

                    trigger OnAction()
                    begin
                        // START PSA036.stw
                        MSProjectExport;
                        // STOP PSA036.stw
                    end;
                }
                action("Capacity Plan")
                {
                    Caption = 'Capacity Plan';
                    Image = WorkCenterLoad;
                    RunObject = Page "Res. Capacity Plan";
                }
                action("Complete Jobs/Create Closing Invoice")
                {
                    Caption = 'Complete Jobs/Create Closing Invoice';
                    Image = ChangeStatus;
                    RunObject = Report "Compl. Jobs/Create Clsg Inv.";
                    RunPageOnRec = true;
                }
            }
        }
        area(reporting)
        {
            action("Job Master Data List")
            {
                Caption = 'Job Master Data List';
                Image = "Report";

                trigger OnAction()
                begin
                    // START PSA036.stw
                    PrintMasterData;
                    // STOP PSA036.stw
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
                    // START PSA036.stw
                    PrintEffortToInvoice;
                    // STOP PSA036.stw
                end;
            }
            action("Item Requirements")
            {
                Caption = 'Item Requirements';
                Image = "Report";
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";

                trigger OnAction()
                begin
                    // START PSA036.stw
                    PrintItemRequirements;
                    // STOP PSA036.stw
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
                    // START PSA036.stw
                    PrintJobNotReleased;
                    // STOP PSA036.stw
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
                    // START PSA036.stw
                    PrintJobComparison;
                    // STOP PSA036.stw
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
                    // START PSA036.stw
                    PrintJobControllingOverview;
                    // STOP PSA036.stw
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
                    TestField("No.");
                    JobLoc := Rec;
                    JobLoc.SetRecFilter;
                    REPORT.RunModal(REPORT::"Job Reporting", true, false, JobLoc);
                end;
            }
            group(Action60013)
            {
                Caption = 'Hörmann';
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
                        // start kvs007.nu
                        TestField("No.");
                        JobLoc := Rec;
                        JobLoc.SetRecFilter;
                        REPORT.RunModal(REPORT::"Order Opening", true, false, JobLoc);
                        // stop kvs007.nu
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        SetAddFilter;
    end;

    trigger OnAfterGetRecord()
    begin
        JobReportingSetup.Get;
        if not UseDateFilter then
            SetFilter("Posting Date Filter", '%1..%2', "Starting Date", "Ending Date")
        else
            SetFilter("Posting Date Filter", GetFilter("Posting Date Filter"));
        if GetRangeMax("Posting Date Filter") = 0D then
            SetFilter("Posting Date Filter", Format(GetRangeMin("Posting Date Filter")) + '..' + Format(DMY2Date(31, 12, Date2DMY(WorkDate, 3))));
        SetAddFilter; // DAKO New
        CalcBudgetIndicators;
        CalcProfitIndicators;

        EntryNo := 1;
        EffortRangeBuffer.DeleteAll(false);
        EffortTypeInternalBuffer.DeleteAll(false);
        EffortTypeExternalBuffer.DeleteAll(false);
        EffortTypeTravelCostBuffer.DeleteAll(false);

        // Auftragseingang
        OrderValueLCY := JobStatisticMgt.CalcOrderValueLCY(Rec, 0 /*Base*/, DateFilter);
        AddendumValueLCY := JobStatisticMgt.CalcOrderValueLCY(Rec, 1/*Addendum*/, DateFilter);

        // Offene Bestellungen
        // dako++
        OpenOrderValueLCY := CalcOpenOrderValueLCY("No.");
        // dako--
        // HIS081.dako++
        // Offener Rechnungsbetrag
        OpenSalesAmountLCY := CalcOpenSalesAmtLCY("No.");
        SalesAmountLCY := CalcSalesAmtLCY("No.");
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
            ForecastOrderValueLCY := CalcForecastOrderValue;
            ForecastCostsLCY := -CalcForecastCosts;
            CalcResult(ForecastOrderValueLCY, ForecastCostsLCY, ForecastResultLCY, ForecastResultPerc);
        end else begin
            ForecastCostsLCY := 0;
            ForecastOrderValueLCY := 0;
            ForecastResultLCY := 0;
            ForecastResultPerc := '';
        end;

        CreateSoPBuffer(Rec);
        CreateEffortBuffers(Rec);
        Commitment := -"Purch. Liability w. OH.L2(LCY)";
        PlannedCommitment := CalcPlannedCommitment(Rec);
        EffortRangeBuffer.SetRange(Type, EffortRangeBuffer.Type::"Section Of Performance");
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

        EffortTypeInternalBuffer.SetRange(Type, EffortTypeInternalBuffer.Type::"In House Effort");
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

        EffortTypeExternalBuffer.SetRange(Type, EffortTypeExternalBuffer.Type::"External Effort");
        EffortTypeExternalBuffer.CalcSums("Plan Qty.", "Plan Unit Cost (LCY)",
                                          "Plan Total Cost (LCY)",
                                          "Actual Total Cost (LCY)",
                                          "Forecast Total Cost (LCY)");
        ForeignPlanLCY_ExtEff := EffortTypeExternalBuffer."Plan Total Cost (LCY)";
        ForeignActualLCY_ExtEff := EffortTypeExternalBuffer."Actual Total Cost (LCY)";
        ForecastLCY_ExtEff := EffortTypeExternalBuffer."Forecast Total Cost (LCY)";

        EffortTypeTravelCostBuffer.SetRange(Type, EffortTypeTravelCostBuffer.Type::"Travel Costs");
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

        CalcAccSchedule;
        // HIS081.DAKO++
        SetGLIntegration("No.");
        // HIS081.DAKO--

    end;

    trigger OnOpenPage()
    var
        LicPermission: Record "License Permission";
    begin
        // START PSA032.stw
        SetSecurityFilterOnRespCenter;
        // STOP PSA032.stw

        // Start psa34.mr
        //LicPermission.GET(
        //  LicPermission."Object Type"::Codeunit,
        //  CODEUNIT::"Auto. Posting Sales");
        //ShowAZ := LicPermission."Execute Permission" = LicPermission."Execute Permission"::Yes;
        // Stop psa34.mr
        SetFilter(Status, '<>%1&<>%2', Status::Completed, Status::Lost);
        if UseDateFilter then
            SetFilter("Posting Date Filter", '%1..%2', CalcDate('<-1M>', Today), Today);
    end;

    var
        JobReportingSetup: Record "Job Reporting Setup";
        JobForecastHeader: Record "Job Forecast Header";
        AnalysisView: Record "Analysis View";
        GLSetup: Record "General Ledger Setup";
        OutlineAgreementSetup: Record "Outline Agreement Setup";
        AccSchedManagement: Codeunit JobAccSchedManagement;
        JobStatisticMgt: Codeunit "Job Statistic Mgt.";
        DateFilter: Text;
        DateFilterWoStartingDate: Text;
        EntryNo: Integer;
        OrderValueLCY: Decimal;
        OpenOrderValueLCY: Decimal;
        OpenSalesAmountLCY: Decimal;
        SalesAmountLCY: Decimal;
        AddendumValueLCY: Decimal;
        PlanOrderValueLCY: Decimal;
        PlanBonusValueLCY: Decimal;
        PlanCostsLCY: Decimal;
        PlanResultLCY: Decimal;
        PlanResultPerc: Text;
        ActualOrderValueLCY: Decimal;
        ActualBonusValueLCY: Decimal;
        ActualCostsLCY: Decimal;
        ActualResultLCY: Decimal;
        ActualResultPerc: Text;
        ForecastOrderValueLCY: Decimal;
        ForecastCostsLCY: Decimal;
        ForecastResultLCY: Decimal;
        ForecastResultPerc: Text;
        Commitment: Decimal;
        PlannedCommitment: Decimal;
        ForeCastTxt: Text;
        LastClosingDate: Date;
        LastClosingAmount: Decimal;
        Dim1Filter: Text;
        Dim2Filter: Text;
        Dim3Filter: Text;
        Dim4Filter: Text;
        UpdateJobAccEntries: Boolean;
        GLIntegrationValue: Decimal;
        MaxRemBudgetFilter: Decimal;
        MinRemBudgetFilter: Decimal;
        MinJobResultFullCostFilter: Decimal;
        MaxJobResultFullCostFilter: Decimal;
        JobAccScheduleName: Code[10];
        EffortRangeBuffer: Record "Job Reporting Buffer" temporary;
        EffortTypeInternalBuffer: Record "Job Reporting Buffer" temporary;
        EffortTypeExternalBuffer: Record "Job Reporting Buffer" temporary;
        EffortTypeTravelCostBuffer: Record "Job Reporting Buffer" temporary;
        StartingDateFilter: Date;
        SellToFilter: Code[20];
        ShortcutDim1Filter: Code[20];
        ShortcutDim2Filter: Code[20];
        Shown: Boolean;
        PlanQty_SoP: Decimal;
        PlanUnitPriceLCY_SoP: Decimal;
        PlanTotalPriceLCY_SoP: Decimal;
        ActualQty_SoP: Decimal;
        ActualUnitPriceLCY_SoP: Decimal;
        ActualTotalPriceLCY_SoP: Decimal;
        ForecastQty_SoP: Decimal;
        ForecastUnitPriceLCY_SoP: Decimal;
        ForecastTotalPriceLCY_SoP: Decimal;
        PlanQty_IntEff: Decimal;
        PlanUnitPriceLCY_IntEff: Decimal;
        PlanTotalPriceLCY_IntEff: Decimal;
        ActualQty_IntEff: Decimal;
        ActualUnitPriceLCY_IntEff: Decimal;
        ActualTotalPriceLCY_IntEff: Decimal;
        ForecastQty_IntEff: Decimal;
        ForecastUnitPriceLCY_IntEff: Decimal;
        ForecastTotalPriceLCY_IntEff: Decimal;
        ForeignPlanLCY_ExtEff: Decimal;
        ForeignActualLCY_ExtEff: Decimal;
        ForecastLCY_ExtEff: Decimal;
        DifferenceLCY_ExtEff: Decimal;
        PlanQty_TravCost: Decimal;
        PlanUnitPriceLCY_TravCost: Decimal;
        PlanTotalPriceLCY_TravCost: Decimal;
        ActualQty_TravCost: Decimal;
        ActualUnitPriceLCY_TravCost: Decimal;
        ActualTotalPriceLCY_TravCost: Decimal;
        ForecastQty_TravCost: Decimal;
        ForecastUnitPriceLCY_TravCost: Decimal;
        ForecastTotalPriceLCY_TravCost: Decimal;
        ShowAZ: Boolean;
        C_PSA_NoActivePSPErr: Label 'There is no active PSP.';
        C_KVS_ValuePercTxt: Label '%1%';
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
        ColumnValuesDisplayed: array[10, 10] of Decimal;
        ColumnTextDisplayed: array[10, 10] of Text;
        i_Global: Integer;
        j_Global: Integer;
        UseDateFilter: Boolean;

    local procedure GetJobForecast(JobPar: Record Job): Boolean
    begin
        with JobForecastHeader do begin
            Clear(JobForecastHeader);
            Reset;
            SetCurrentKey("Job No.", "Forecast Status", "Release Date");
            SetRange("Job No.", JobPar."No.");
            SetRange("Forecast Status", "Forecast Status"::Released);
            exit(FindLast);
        end;
    end;

    local procedure CreateSoPBuffer(JobPar: Record Job)
    var
        EffortRangeLoc: Record "Effort Range";
        PSPLinesPerEffortRangeLoc: Query "PSP Lines Per Effort Range";
    begin
        Clear(PSPLinesPerEffortRangeLoc);
        PSPLinesPerEffortRangeLoc.SetFilter(JobNoFilter, JobPar."No.");
        // START KVS007.stw + KVS014.stw
        PSPLinesPerEffortRangeLoc.SetFilter(DateFilter, DateFilter);
        PSPLinesPerEffortRangeLoc.SetFilter(StartingDateFilter, DateFilterWoStartingDate);
        // STOP KVS007.stw + KVS014.stw
        PSPLinesPerEffortRangeLoc.Open;
        while PSPLinesPerEffortRangeLoc.Read do begin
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
        EffortTypeLoc: Record "Effort Type";
        BudgetLinesPerEffortTypeLoc: Query "Budget Lines Per Effort Type";
    begin
        Clear(BudgetLinesPerEffortTypeLoc);
        BudgetLinesPerEffortTypeLoc.SetFilter(JobNoFilter, JobPar."No.");
        // START KVS007.stw
        BudgetLinesPerEffortTypeLoc.SetFilter(DateFilter, DateFilter);
        BudgetLinesPerEffortTypeLoc.SetFilter(StartingDateFilter, DateFilterWoStartingDate);
        // STOP KVS007.stw
        BudgetLinesPerEffortTypeLoc.Open;
        while BudgetLinesPerEffortTypeLoc.Read do begin
            EffortTypeLoc.Get(BudgetLinesPerEffortTypeLoc.Effort_Type_Code);
            case EffortTypeLoc."Effort Source" of
                EffortTypeLoc."Effort Source"::Internal:
                    AddInHouseEffort(
                      EffortTypeLoc,
                      BudgetLinesPerEffortTypeLoc.Sum_Quantity_Base, BudgetLinesPerEffortTypeLoc.Sum_Budget_Total_Cost_w_Oh_LCY,  // PlanMenge und PlanEK Betrag
                      BudgetLinesPerEffortTypeLoc.Sum_Usage_Qty_Base, BudgetLinesPerEffortTypeLoc.Sum_Usg_Total_Cost_with_Oh_LCY); // Verbrauch zu Verkaufsbetrag
                EffortTypeLoc."Effort Source"::External:
                    AddExtEffort(EffortTypeLoc,
                      BudgetLinesPerEffortTypeLoc.Sum_Budget_Total_Cost_w_Oh_LCY,  // PlanEK Betrag
                      BudgetLinesPerEffortTypeLoc.Sum_Usg_Total_Cost_with_Oh_LCY); // Verbrauch zu EK Betrag
                                                                                   // START KVS013.stw
                EffortTypeLoc."Effort Source"::"Travel Costs":
                    AddTravelCosts(EffortTypeLoc,
                      BudgetLinesPerEffortTypeLoc.Sum_Quantity_Base, BudgetLinesPerEffortTypeLoc.Sum_Budget_Total_Cost_w_Oh_LCY,  // PlanMenge und PlanEK Betrag
                      BudgetLinesPerEffortTypeLoc.Sum_Usage_Qty_Base, BudgetLinesPerEffortTypeLoc.Sum_Usg_Total_Cost_with_Oh_LCY); // Verbrauch zu Verkaufsbetrag
                                                                                                                                   // STOP KVS013.stw
                else
                    EffortTypeLoc.TestField("Effort Source");
            end;
            EntryNo := EntryNo + 1;
        end;
    end;

    local procedure AddSoP(EffortRangePar: Record "Effort Range"; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    begin
        with EffortRangeBuffer do begin

            Init;
            "Entry No." := EntryNo;
            Validate("Effort Range Code", EffortRangePar.Code);

            "Plan Qty." := PlanQtyPar;
            "Plan Total Cost (LCY)" := PlanAmtPar;
            CalcPriceByQtyTotal("Plan Qty.", "Plan Total Cost (LCY)", "Plan Unit Cost (LCY)");

            "Actual Qty." := ActualQtyPar;
            "Actual Total Cost (LCY)" := ActualAmtPar;
            CalcPriceByQtyTotal("Actual Qty.", "Actual Total Cost (LCY)", "Actual Unit Cost (LCY)");

            CalcForeCastSOP(EffortRangePar, "Forecast Qty.", "Forecast Unit Cost (LCY)", "Forecast Total Cost (LCY)");
            Insert(true);
        end;
    end;

    local procedure AddInHouseEffort(EffortTypePar: Record "Effort Type"; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    begin
        with EffortTypeInternalBuffer do begin
            Init;
            "Entry No." := EntryNo;
            Validate("Effort Type Code", EffortTypePar.Code);

            "Plan Qty." := PlanQtyPar;
            "Plan Total Cost (LCY)" := PlanAmtPar;
            CalcPriceByQtyTotal("Plan Qty.", "Plan Total Cost (LCY)", "Plan Unit Cost (LCY)");

            "Actual Qty." := ActualQtyPar;
            "Actual Total Cost (LCY)" := ActualAmtPar;
            CalcPriceByQtyTotal("Actual Qty.", "Actual Total Cost (LCY)", "Actual Unit Cost (LCY)");

            CalcForeCastByEffortType(EffortTypePar, "Forecast Qty.", "Forecast Unit Cost (LCY)", "Forecast Total Cost (LCY)");
            Insert(true);
        end;
    end;

    local procedure AddExtEffort(EffortTypePar: Record "Effort Type"; PlanAmtPar: Decimal; ActualAmtPar: Decimal)
    begin
        with EffortTypeExternalBuffer do begin
            Init;
            "Entry No." := EntryNo;
            Validate("Effort Type Code", EffortTypePar.Code);

            "Plan Total Cost (LCY)" := PlanAmtPar;
            CalcPriceByQtyTotal("Plan Qty.", "Plan Total Cost (LCY)", "Plan Unit Cost (LCY)");

            "Actual Total Cost (LCY)" := ActualAmtPar;
            CalcPriceByQtyTotal("Actual Qty.", "Actual Total Cost (LCY)", "Actual Unit Cost (LCY)");

            CalcForeCastByEffortType(EffortTypePar, "Forecast Qty.", "Forecast Unit Cost (LCY)", "Forecast Total Cost (LCY)");

            // START KVS016.stw
            if EffortTypePar."Use Diff. in Rem Budget" then begin
                "Difference (LCY)" := "Plan Total Cost (LCY)" - "Actual Total Cost (LCY)";
            end else begin
                "Difference (LCY)" := 0;
            end;
            // STOP KVS016.stw

            Insert(true);
        end;
    end;

    local procedure AddTravelCosts(EffortTypePar: Record "Effort Type"; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    begin
        // START KVS013.stw
        with EffortTypeTravelCostBuffer do begin
            Init;
            "Entry No." := EntryNo;
            Validate("Effort Type Code", EffortTypePar.Code);
            if not EffortTypePar."Print Amount Only" then begin
                "Plan Qty." := PlanQtyPar;
            end;
            "Plan Total Cost (LCY)" := PlanAmtPar;
            CalcPriceByQtyTotal("Plan Qty.", "Plan Total Cost (LCY)", "Plan Unit Cost (LCY)");

            if not EffortTypePar."Print Amount Only" then begin
                "Actual Qty." := ActualQtyPar;
            end;
            "Actual Total Cost (LCY)" := ActualAmtPar;
            CalcPriceByQtyTotal("Actual Qty.", "Actual Total Cost (LCY)", "Actual Unit Cost (LCY)");

            CalcForeCastByEffortType(EffortTypePar, "Forecast Qty.", "Forecast Unit Cost (LCY)", "Forecast Total Cost (LCY)");
            Insert(true);
        end;
        // STOP KVS013.stw
    end;

    local procedure CalcResult(SalePar: Decimal; CostPar: Decimal; var ResultVar: Decimal; var ResultPercVar: Text)
    var
        ResultPercLoc: Decimal;
    begin
        ResultVar := SalePar + CostPar;
        if SalePar <> 0 then begin
            ResultPercLoc := Round(ResultVar / SalePar * 100, 0.1);
        end else begin
            ResultPercLoc := 0;
        end;
        ResultPercVar := StrSubstNo(C_KVS_ValuePercTxt, Format(ResultPercLoc, 0, '<Sign><Integer Thousand><Decimals,2>'));
    end;

    local procedure CalcPriceByQtyTotal(QtyPar: Decimal; TotalPar: Decimal; var UnitVar: Decimal)
    begin
        if QtyPar <> 0 then begin
            UnitVar := TotalPar / QtyPar;
        end else begin
            UnitVar := 0;
        end;
        UnitVar := Round(UnitVar, 0.01);
    end;

    local procedure CalcPlanCosts(JobPar: Record Job) TotalRetVal: Decimal
    var
        PSAJobPSPLineLoc: Record "PSA Job PSP Line";
    begin
        with PSAJobPSPLineLoc do begin
            Reset;
            SetRange("Job No.", JobPar."No.");
            SetRange(Active, true);
            SetRange(Type, Type::"Work Package");
            // START KVS014.stw
            SetFilter("Starting Date", DateFilterWoStartingDate);
            // STOP KVS014.stw
            // START KVS012.stw
            SetFilter("Date Filter", DateFilter);
            SetAutoCalcFields("Budget Total Cost w. Oh. (LCY)");
            if FindSet(false, false) then begin
                repeat
                    TotalRetVal := TotalRetVal + "Budget Total Cost w. Oh. (LCY)";
                until Next = 0;
            end;
            // STOP KVS012.stw
        end;
    end;

    local procedure CalcActualCosts(JobPar: Record Job): Decimal
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        with JobLedgerEntryLoc do begin
            Reset;
            SetRange("Job No.", JobPar."No.");
            SetRange("Entry Type", "Entry Type"::Usage);
            // START KVS007.stw
            SetFilter("Posting Date", DateFilter);
            // STOP KVS007.stw
            // START KVS004.stw
            // CALCSUMS("Total Cost (LCY)");
            // EXIT("Total Cost (LCY)");
            CalcSums("Total Cost with Overhead (LCY)");
            exit("Total Cost with Overhead (LCY)");
            // STOP KVS004.stw
        end;
    end;

    local procedure CalcForecastOrderValue(): Decimal
    var
        JobForecastLineLoc: Record "Job Forecast Line";
    begin
        with JobForecastLineLoc do begin
            Reset;
            SetRange("Job Forecast No.", JobForecastHeader."No.");
            SetRange(Type, Type::"Work Package");
            CalcSums("Sales Profit EAC");
            exit("Sales Profit EAC");
        end;
    end;

    local procedure CalcForecastCosts(): Decimal
    var
        JobForecastLineLoc: Record "Job Forecast Line";
    begin
        with JobForecastLineLoc do begin
            Reset;
            SetRange("Job Forecast No.", JobForecastHeader."No.");
            SetRange(Type, Type::"Work Package");
            // START KVS007.stw
            // START KVS014.stw
            SetFilter("Starting Date", DateFilterWoStartingDate);
            // STOP KVS014.stw
            CalcSums("FC Total Cost with Oh. (LCY)");
            exit("FC Total Cost with Oh. (LCY)");
            // STOP KVS007.stw
        end;
    end;

    local procedure CalcForeCastSOP(EffortRangePar: Record "Effort Range"; var QtyVar: Decimal; var UnitCostVar: Decimal; var TotalCostVar: Decimal)
    var
        JobForecastLineLoc: Record "Job Forecast Line";
    begin
        QtyVar := 0;
        UnitCostVar := 0;
        TotalCostVar := 0;
        if JobForecastHeader."No." = '' then begin
            exit;
        end;

        with JobForecastLineLoc do begin
            Reset;
            SetRange("Job Forecast No.", JobForecastHeader."No.");
            SetRange("Effort Range Code", EffortRangePar.Code);
            // START KVS014.stw
            SetFilter("Starting Date", DateFilterWoStartingDate);
            // STOP KVS014.stw
            // START KVS007.stw
            CalcSums("H EAC", "FC Total Cost with Oh. (LCY)");

            QtyVar := "H EAC";
            TotalCostVar := "FC Total Cost with Oh. (LCY)";
            // STOP KVS007.stw
            CalcPriceByQtyTotal(QtyVar, TotalCostVar, UnitCostVar);
        end;
    end;

    local procedure CalcForeCastByEffortType(EffortTypePar: Record "Effort Type"; var QtyVar: Decimal; var UnitCostVar: Decimal; var TotalCostVar: Decimal)
    var
        JobForecastDetailLineLoc: Record "Job Forecast Detail Line";
    begin
        QtyVar := 0;
        UnitCostVar := 0;
        TotalCostVar := 0;
        if JobForecastHeader."No." = '' then begin
            exit;
        end;

        with JobForecastDetailLineLoc do begin
            Reset;
            SetRange("Job Forecast No.", JobForecastHeader."No.");
            SetRange("Effort Type Code", EffortTypePar.Code);
            // START KVS014.stw
            SetFilter("Starting Date", DateFilterWoStartingDate);
            // STOP KVS014.stw
            // START KVS007.stw
            CalcSums("H EAC", "FC Total Cost with Oh. (LCY)");
            QtyVar := "H EAC";
            TotalCostVar := "FC Total Cost with Oh. (LCY)";
            // STOP KVS007.stw
            CalcPriceByQtyTotal(QtyVar, TotalCostVar, UnitCostVar);
        end;
    end;

    local procedure CalcPlannedCommitment(JobPar: Record Job) PlannedCommitRetVal: Decimal
    var
        EffortTypeLoc: Record "Effort Type";
        PSAJobBudgetLineLoc: Record "PSA Job Budget Line";
        PlannedAmtLoc: Decimal;
    begin
        EffortTypeLoc.Reset;
        EffortTypeLoc.SetRange("Effort Source", EffortTypeLoc."Effort Source"::External);
        if not EffortTypeLoc.FindSet(false, false) then begin
            exit(0);
        end;

        repeat
            with PSAJobBudgetLineLoc do begin
                Reset;
                SetRange("Job No.", JobPar."No.");
                SetRange(Active, true);
                SetRange("Effort Type Code", EffortTypeLoc.Code);
                // START KVS014.stw
                SetFilter("Starting Date", DateFilterWoStartingDate);
                // STOP KVS014.stw
                // START KVS005.stw + KVS007.stw
                SetAutoCalcFields("Budget Total Cost w. Oh. (LCY)", "Usg. Total Cost with Oh. (LCY)", "Commitment w. OH Lvl 2 (LCY)");
                if FindSet(false, false) then begin
                    repeat
                        PlannedAmtLoc :=
                           "Budget Total Cost w. Oh. (LCY)" - "Usg. Total Cost with Oh. (LCY)"
                           // START KVS005.stw
                           - "Commitment w. OH Lvl 2 (LCY)";
                        // - PSAJobBudgetLineLoc."Qty. in Purchase Order (Base)" * PSAJobBudgetLineLoc."Unit Cost (LCY)";
                        // STOP KVS005.stw + KVS007.stw
                        // START KVS005.stw
                        if PlannedAmtLoc > 0 then begin
                            PlannedCommitRetVal := PlannedCommitRetVal + PlannedAmtLoc;
                        end;
                        // STOP KVS005.stw
                    until Next = 0;
                end;
            end;
        until EffortTypeLoc.Next = 0;
        exit(PlannedCommitRetVal);
    end;

    local procedure CalcBonusValuePlanLCY(JobPar: Record Job): Decimal
    var
        PSAJobPSPLineLoc: Record "PSA Job PSP Line";
    begin
        if OutlineAgreementSetup."Work Package Accruals" = '' then begin
            exit(0);
        end;
        with PSAJobPSPLineLoc do begin
            Reset;
            SetRange("Job No.", JobPar."No.");
            SetRange(Active, true);
            SetRange("No.", OutlineAgreementSetup."Work Package Accruals");
            // START KVS014.stw
            SetFilter("Starting Date", DateFilterWoStartingDate);
            // STOP KVS014.stw
            CalcSums("Total Price (LCY)");
            exit("Total Price (LCY)");
        end;
    end;

    local procedure CalcBonusValueActualLCY(JobPar: Record Job): Decimal
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        if OutlineAgreementSetup."Work Package Accruals" = '' then begin
            exit(0);
        end;

        with JobLedgerEntryLoc do begin
            Reset;
            SetRange("Job No.", JobPar."No.");
            SetRange("Work Package Code", OutlineAgreementSetup."Work Package Accruals");
            // START KVS007.stw
            SetFilter("Posting Date", DateFilter);
            CalcSums("Total Cost with Overhead (LCY)");
            exit("Total Cost with Overhead (LCY)");
            // STOP KVS007.stw
        end;
    end;

    local procedure GetValueFromJobEvaluationEntry(var JobVar: Record Job; GLIntegrationCodeFilterPar: Text): Decimal
    var
        JobEvaluationEntryLoc: Record "Job Evaluation Entry";
        ActivationAmtLoc: Decimal;
        i: Integer;
    begin
        // START KVS003.stw
        if GLIntegrationCodeFilterPar = '' then begin
            exit(0);
        end;

        with JobEvaluationEntryLoc do begin
            // START KVS019.stw
            for i := 0 to 1 do begin
                Reset;
                // STOP KVS019.stw
                SetRange("Job No.", JobVar."No.");
                SetFilter("G/L Integration", GLIntegrationCodeFilterPar);
                // START KVS007.stw
                SetFilter("Posting Date", DateFilter);
                // STOP KVS007.stw
                // START KVS019.stw
                SetRange("Evaluation Type", i);
                // STOP KVS019.stw
                CalcSums("Post. Evaluation Amount");
                // START KVS019.stw
                if i = 0 then begin
                    ActivationAmtLoc := "Post. Evaluation Amount";
                end else begin
                    ActivationAmtLoc := ActivationAmtLoc - "Post. Evaluation Amount";
                end;
            end;
            // STOP KVS019.stw
            // START KVS019.stw
            exit(ActivationAmtLoc);
            // STOP KVS019.stw
        end;
        // STOP KVS003.stw
    end;

    local procedure CalcOpenSalesAmtLCY(pJobNo: Code[20]): Decimal
    var
        lCustLEntry: Record "Cust. Ledger Entry";
        OpenAmt: Decimal;
    begin
        // HIS081.dako++
        lCustLEntry.SetRange("Job No.", pJobNo);
        lCustLEntry.SetRange(Open, true);
        lCustLEntry.SetAutoCalcFields("Remaining Amt. (LCY)");
        if lCustLEntry.FindSet then
            repeat
                OpenAmt += lCustLEntry."Remaining Amt. (LCY)";
            until lCustLEntry.Next = 0;
        exit(OpenAmt);
        // HIS081.dako--
    end;

    local procedure CalcSalesAmtLCY(pJobNo: Code[20]): Decimal
    var
        lCustLEntry: Record "Cust. Ledger Entry";
        SalesAmt: Decimal;
    begin
        // HIS081.dako++
        lCustLEntry.SetRange("Job No.", pJobNo);
        //lCustLEntry.SETRANGE(Open,TRUE);
        lCustLEntry.SetAutoCalcFields("Amount (LCY)");
        if lCustLEntry.FindSet then
            repeat
                SalesAmt += lCustLEntry."Amount (LCY)";
            until lCustLEntry.Next = 0;
        exit(SalesAmt);
        // HIS081.dako--
    end;

    local procedure SetAddFilter()
    begin
        if not UseDateFilter then
            DateFilter := GetFilter("Starting Date")
        else
            DateFilter := GetFilter("Posting Date Filter");
        if GetRangeMax("Posting Date Filter") = 0D then
            DateFilter := Format(GetRangeMin("Posting Date Filter")) + '..' + Format(DMY2Date(31, 12, Date2DMY(WorkDate, 3)));
        if GetRangeMax("Posting Date Filter") <> 0D then
            DateFilterWoStartingDate := '..' + Format(GetRangeMax("Posting Date Filter"))
        else
            DateFilterWoStartingDate := '';
    end;

    [Scope('Internal')]
    procedure SetSelection(var JobPar: Record Job)
    begin
        CurrPage.SetSelectionFilter(JobPar);
    end;

    [Scope('Internal')]
    procedure GetSelectionFilter(): Text
    var
        RecRefLoc: RecordRef;
        JobLoc: Record Job;
    begin
        // START PSA038.stw
        CurrPage.SetSelectionFilter(JobLoc);
        RecRefLoc.GetTable(JobLoc);
        exit(SelectionFilterManagement.GetSelectionFilter(RecRefLoc, JobLoc.FieldNo("No.")));
        // STOP PSA038.stw
    end;

    local procedure CalcAccSchedule()
    var
        JobReportingSetup: Record "Job Reporting Setup";
        AccScheduleName: Record "Job Acc. Schedule Name";
        JobAccScheduleLine: Record "Job Acc. Schedule Line";
        JobColumnLayout: Record "Job Column Layout";
        GLSetup: Record "General Ledger Setup";
        AnalysisView: Record "Analysis View";
        i: Integer;
        j: Integer;
    begin
        JobReportingSetup.Get;
        if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
            AccScheduleName.SetRange(Name, JobReportingSetup."Job Acc. Schedule Name")
        else
            AccScheduleName.SetRange(Name, JobReportingSetup."Alt. Job Acc. Schedule Name");

        if not AccScheduleName.FindFirst then
            exit;
        //ERROR('No Job Account Schedule Name found');
        GLSetup.Get();
        if AccScheduleName."Analysis View Name" <> '' then
            AnalysisView.Get(AccScheduleName."Analysis View Name")
        else begin
            AnalysisView.Init;
            AnalysisView."Dimension 1 Code" := GLSetup."Global Dimension 1 Code";
            AnalysisView."Dimension 2 Code" := GLSetup."Global Dimension 2 Code";
        end;
        JobAccScheduleLine.SetRange("Schedule Name", AccScheduleName.Name);
        JobAccScheduleLine.SetFilter("Date Filter", GetFilter("Posting Date Filter"));
        JobAccScheduleLine.SetRange("Include in Project Control", true);
        JobAccScheduleLine.SetFilter("Job Filter", "No.");
        i := 1;
        j := 1;
        if JobAccScheduleLine.FindSet(false, false) then
            repeat
                if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
                    JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Job Column Layout Name")
                else
                    JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Alt. Job Column Layout Name");
                JobColumnLayout.SetRange("Include in Project Control", true);
                if not JobColumnLayout.FindFirst then
                    JobColumnLayout.SetRange("Include in Project Control");
                if JobColumnLayout.FindSet(false, false) then
                    repeat
                        ColumnValuesDisplayed[i, j] := AccSchedManagement.CalcCell(JobAccScheduleLine, JobColumnLayout, false);
                        ColumnTextDisplayed[i, j] := JobAccScheduleLine.Description + ' ' + JobColumnLayout."Column Header";
                        if i = 10 then begin
                            j += 1;
                            i := 1;
                        end else
                            i += 1;
                    until (JobColumnLayout.Next = 0);
            until (JobAccScheduleLine.Next = 0);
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
        GLIntegration: Record "G/L Integration Code";
        i: Integer;
        j: Integer;
        Job: Record Job;
    begin
        // HIS081.DAKO++
        if not Job.Get(pJobNo) then
            exit;
        i := i_Global;
        j := j_Global;

        GLIntegration.SetCurrentKey("Job Reporting Order");
        GLIntegration.SetRange("Print in Job Reporting", true);
        if GLIntegration.FindSet then
            repeat
                ColumnValuesDisplayed[i, j] := GetValueFromJobEvaluationEntry(Job, GLIntegration.Code);
                ColumnTextDisplayed[i, j] := GLIntegration.Description;
                if i = 10 then begin
                    j += 1;
                    i := 1;
                end else
                    i += 1;
            until GLIntegration.Next = 0;
        // HIS081.DAKO--
    end;
}

