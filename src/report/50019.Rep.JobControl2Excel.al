report 50019 "HISJob Control 2 Excel"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS033  2020-01-02  DAKO                 Object created.
    // 002 HIS062  2020-02-12  DAKO                 Actual Result % by Plan
    // 
    // 
    // // CellType Option: Number,Text,Date,Time

    Caption = 'Job Control 2 Excel';
    ProcessingOnly = true;
    UseRequestPage = true;

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "Bill-to Customer No.", Status, "Responsibility Center";

            trigger OnAfterGetRecord()
            var
                Column: Integer;
                i: Integer;
                j: Integer;
                ColumnSpace: Integer;
                ColAdd1: Integer;
                ColAdd2: Integer;
                ColAdd3: Integer;
                ColSK: Integer;
                rResource: Record Resource;
                FieldString: Text;
            begin
                CalcBudgetIndicators;
                CalcProfitIndicators;

                EntryNo := 1;
                EffortRangeBuffer.DeleteAll(false);
                EffortTypeInternalBuffer.DeleteAll(false);
                EffortTypeExternalBuffer.DeleteAll(false);
                EffortTypeTravelCostBuffer.DeleteAll(false);

                // Auftragseingang
                OrderValueLCY := JobStatisticMgt.CalcOrderValueLCY(Job, 0 /*Base*/, DateFilter);
                AddendumValueLCY := JobStatisticMgt.CalcOrderValueLCY(Job, 1/*Addendum*/, DateFilter);

                // Kenngrößen
                // - Plan
                // PlanOrderValueLCY := OrderValueLCY;
                PlanOrderValueLCY := OrderValueLCY + AddendumValueLCY;
                PlanBonusValueLCY := CalcBonusValuePlanLCY(Job);
                PlanCostsLCY := -CalcPlanCosts(Job);
                CalcResult(PlanOrderValueLCY, PlanCostsLCY, PlanResultLCY, PlanResultPerc);

                // - Ist
                ActualOrderValueLCY := -JobStatisticMgt.CalcActualOrderValue(Job, DateFilter, true);
                ActualBonusValueLCY := -CalcBonusValueActualLCY(Job);
                ActualCostsLCY := -CalcActualCosts(Job);
                // HIS062.dako++
                if JobReportingSetup."Calc Actual Result from Plan" then
                    CalcResult(PlanOrderValueLCY, ActualCostsLCY, ActualResultLCY, ActualResultPerc)
                else
                    // HIS062.dako--
                    CalcResult(ActualOrderValueLCY, ActualCostsLCY, ActualResultLCY, ActualResultPerc);

                if GetJobForecast(Job) then begin
                    ForecastOrderValueLCY := CalcForecastOrderValue;
                    ForecastCostsLCY := -CalcForecastCosts;
                    CalcResult(ForecastOrderValueLCY, ForecastCostsLCY, ForecastResultLCY, ForecastResultPerc);
                end else begin
                    ForecastCostsLCY := 0;
                    ForecastOrderValueLCY := 0;
                    ForecastResultLCY := 0;
                    ForecastResultPerc := '';
                end;

                CreateSoPBuffer(Job);
                CreateEffortBuffers(Job);
                Commitment := -"Purch. Liability w. OH.L2(LCY)";
                PlannedCommitment := CalcPlannedCommitment(Job);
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
                // Offene Bestellungen
                // dako++
                OpenOrderValueLCY := CalcOpenOrderValueLCY("No.");
                // dako--
                // HIS081.dako++
                // Offener Rechnungsbetrag
                OpenSalesAmountLCY := CalcOpenSalesAmtLCY(Job."No.");
                SalesAmountLCY := CalcSalesAmtLCY(Job."No.");
                // HIS081.dako--
                // Transfer Values to Buffer

                if not rResource.Get(Job."Person Responsible") then
                    rResource.Init;
                Row := Row + 1;
                Column := 1;
                EnterCell(Row, Column, Job."No.", false, false, false, 1);
                EnterCell(Row, Column, Job."Sell-to Name", false, false, false, 1);
                EnterCell(Row, Column, rResource.Name, false, false, false, 1);
                EnterCell(Row, Column, Job.Description, false, false, false, 1);
                if bShowJobFields then begin
                    EnterCell(Row, Column, Job."Description 2", false, false, false, 1);
                    EnterCell(Row, Column, Format(Job."Creation Date"), false, false, false, 2);
                    EnterCell(Row, Column, Format(Job.Status), false, false, false, 1);
                    EnterCell(Row, Column, Format(Job."Starting Date"), false, false, false, 2);
                    EnterCell(Row, Column, Format(Job."Ending Date"), false, false, false, 2);
                    EnterCell(Row, Column, Job."Global Dimension 1 Code", false, false, false, 1);
                    EnterCell(Row, Column, Job."Global Dimension 2 Code", false, false, false, 1);
                    EnterCell(Row, Column, Format(Job.Blocked), false, false, false, 1);
                    EnterCell(Row, Column, Format(Job."Last Date Modified"), false, false, false, 2);
                    EnterCell(Row, Column, Job."Sell-to Customer No.", false, false, false, 1);
                    EnterCell(Row, Column, Job."Sell-to Name", false, false, false, 1);
                    EnterCell(Row, Column, Format(Job."Quote Value (LCY)"), false, false, false, 0);
                    EnterCell(Row, Column, Format(OrderValueLCY), false, false, false, 0);
                end;
                EnterCell(Row, Column, Format(OpenOrderValueLCY), false, false, false, 0);
                // HIS081.dako++
                EnterCell(Row, Column, Format(OpenSalesAmountLCY), false, false, false, 0);
                EnterCell(Row, Column, Format(SalesAmountLCY), false, false, false, 0);
                // HIS081.dako--
                if bShowAddFields then begin
                    EnterCell(Row, Column, Format(PlanOrderValueLCY), false, false, false, 0);
                    EnterCell(Row, Column, Format(ActualOrderValueLCY), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForecastOrderValueLCY), false, false, false, 0);
                    EnterCell(Row, Column, Format(AddendumValueLCY), false, false, false, 0);
                    EnterCell(Row, Column, Format(PlanBonusValueLCY), false, false, false, 0);
                    EnterCell(Row, Column, Format(ActualBonusValueLCY), false, false, false, 0);
                    EnterCell(Row, Column, Format(PlanCostsLCY), false, false, false, 0);
                    EnterCell(Row, Column, Format(ActualCostsLCY), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForecastCostsLCY), false, false, false, 0);
                    EnterCell(Row, Column, Format(PlanResultLCY), false, false, false, 0);
                    EnterCell(Row, Column, Format(ActualResultLCY), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForecastResultLCY), false, false, false, 0);
                    EnterCell(Row, Column, PlanResultPerc, false, false, false, 0);
                    EnterCell(Row, Column, ActualResultPerc, false, false, false, 0);
                    EnterCell(Row, Column, ForecastResultPerc, false, false, false, 0);
                    EnterCell(Row, Column, Format(Commitment), false, false, false, 0);
                    EnterCell(Row, Column, Format(PlannedCommitment), false, false, false, 0);
                    EnterCell(Row, Column, Format(PlanQty_SoP), false, false, false, 0);
                    EnterCell(Row, Column, Format(PlanTotalPriceLCY_SoP), false, false, false, 0);
                    EnterCell(Row, Column, Format(ActualQty_SoP), false, false, false, 0);
                    EnterCell(Row, Column, Format(ActualTotalPriceLCY_SoP), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForecastQty_SoP), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForecastTotalPriceLCY_SoP), false, false, false, 0);
                    EnterCell(Row, Column, Format(PlanQty_IntEff), false, false, false, 0);
                    EnterCell(Row, Column, Format(PlanTotalPriceLCY_IntEff), false, false, false, 0);
                    EnterCell(Row, Column, Format(ActualQty_IntEff), false, false, false, 0);
                    EnterCell(Row, Column, Format(ActualTotalPriceLCY_IntEff), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForecastQty_IntEff), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForecastTotalPriceLCY_IntEff), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForeignPlanLCY_ExtEff), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForeignActualLCY_ExtEff), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForecastLCY_ExtEff), false, false, false, 0);
                    EnterCell(Row, Column, Format(PlanQty_TravCost), false, false, false, 0);
                    EnterCell(Row, Column, Format(PlanTotalPriceLCY_TravCost), false, false, false, 0);
                    EnterCell(Row, Column, Format(ActualQty_TravCost), false, false, false, 0);
                    EnterCell(Row, Column, Format(ActualTotalPriceLCY_TravCost), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForecastQty_TravCost), false, false, false, 0);
                    EnterCell(Row, Column, Format(ForecastTotalPriceLCY_TravCost), false, false, false, 0);
                end;


                CalcAccSchedule;
                SetGLIntegration(Job."No.");
                ColumnSpace := Column;
                j := 1;
                i := 1;
                repeat
                    repeat
                        EnterCell(Row, Column, Format(ColumnValuesDisplayed[i, j]), false, false, false, 0);
                        if Column >= NoOfColumns + ColumnSpace then begin
                            j := 9;
                            i := 11;
                        end else
                            i += 1;
                    until i > 10;
                    j += 1;
                    i := 1;
                until j > 8;

                // Formula
                if ExportInputFields then begin
                    Column += 1;
                    ColAdd1 := Column;
                    EnterFormula(Row, Column, StrSubstNo('%1%2 + (%3%4 * %5)', GetxColID(Column - 1), Row,
                                                                             GetxColID(Column - 1), Row,
                                                                             '$C$2'), false, false, '#,##0.00');

                    //Column += 2;
                    Column += 1;
                    ColAdd2 := Column;
                    EnterFormula(Row, Column, StrSubstNo('%1%2 + (%3%4 * %5)', GetxColID(Column - 1), Row,
                                                                             GetxColID(Column - 1), Row,
                                                                             '$C$2'), false, false, '#,##0.00');  // was '$D$2'),FALSE,FALSE,'#,##0.00');
                    FieldString := StrSubstNo('%1%2 + %3%4', GetxColID(ColAdd2 + 1), Row, GetxColID(ColAdd2 + 2), Row);
                    //Column += 3;
                    Column += 2;
                    EnterFormula(Row, Column,
                                 StrSubstNo('%1%2 + %3%4 + %5', GetxColID(ColAdd1), Row, GetxColID(ColAdd2), Row, FieldString),
                                 false, false, '#,##0.00');

                    //Column += 1;
                    ColSK := Column;
                    EnterCell(Row, Column, Format(ValueSK), false, false, false, 0);
                    //Column += 1;
                    ColAdd3 := Column;
                    EnterFormula(Row, Column,
                                  StrSubstNo('%1%2 + %3%4', GetxColID(ColAdd3 - 2), Row, GetxColID(ColAdd3 - 1), Row),
                                  false, false, '#,##0.00');
                    //Column += 1;
                    ColumnOrderVal := Column;
                    EnterCell(Row, Column, Format(PlanOrderValueLCY), false, false, false, 0);
                    //Column += 1;
                    EnterCell(Row, Column, Format(InvoicedValue), false, false, false, 0);
                    //Column += 1;
                    EnterFormula(Row, Column,
                                  StrSubstNo('%1%2 - %3%4', GetxColID(ColumnOrderVal), Row, GetxColID(ColAdd3), Row),
                                  false, false, '#,##0.00');
                    //Column += 1;

                    EnterFormula(Row, Column,
                                  StrSubstNo('IF(%1%2>0,((%1%2 - %3%4) / %1%2) * 100,0)', GetxColID(ColumnOrderVal), Row, GetxColID(ColAdd3), Row),
                                  false, false, '#,##0.00');
                    //Column += 1;
                    EnterFormula(Row, Column,
                                  StrSubstNo('IF(%1%2-%3%4<0,%1%2-%3%4,0)', GetxColID(ColumnOrderVal), Row, GetxColID(ColAdd3), Row),
                                  false, false, '#,##0.00');


                    RowRangeEnd := Row;
                end;
                // Formula End
                RecNo := RecNo + 1;
                Window.Update(1, Round(RecNo / TotalRecNo * 10000, 1));

            end;

            trigger OnPostDataItem()
            begin
                Window.Close;
                ExcelBuf.CreateBookAndOpenExcel('', 'Projekte', '', CompanyName, UserId);
            end;

            trigger OnPreDataItem()
            var
                RespCenterFilter: Text;
                rRespCenter: Record "Responsibility Center";
            begin
                SetSecurityFilterOnRespCenter;
                JobReportingSetup.Get;
                SetFilter(Status, '<>%1&<>%2', Status::Completed, Status::Lost);
                Window.Open(
                  'Projektcontrolling Export' +
                  '@1@@@@@@@@@@@@@@@@@@@@@\');
                Window.Update(1, 0);
                TotalRecNo := Job.Count;
                RecNo := 0;

                ExcelBuf.DeleteAll;
                Clear(ExcelBuf);
                EnterCell2(1, 1, 'Projektcontrolling', true, true, false, 1);
                EnterCell2(2, 1, 'Erstellungsdatum', true, true, false, 1);
                EnterCell2(2, 2, StrSubstNo('%1.%2.%3', Date2DMY(Today, 1), Date2DMY(Today, 2), Date2DMY(Today, 3)), true, true, false, 2);
                EnterCell2(3, 1, 'Datumsfilter', true, true, false, 1);
                EnterCell2(3, 2, Job.GetFilter("Posting Date Filter"), false, false, false, 1);

                RespCenterFilter := Job.GetFilter("Responsibility Center");
                if RespCenterFilter <> '' then begin
                    rRespCenter.Get(RespCenterFilter);
                    EnterCell2(4, 1, 'Zustädigkeit', true, true, false, 1);
                    EnterCell2(4, 2, StrSubstNo('%1 %2', rRespCenter.Code, rRespCenter.Name), false, false, false, 1);
                end;
                EnterCell2(1, 3, 'MGK %', false, false, false, 1);
                EnterCell2(2, 3, Format(JobReportingSetup."Surcharge % Material"), false, false, false, 0);


                Row := 6;
                RowHL := Row;

                InsertHeadline;
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Show Job Fields"; bShowJobFields)
                {
                    Caption = 'Show Job Fields';
                }
                field("Show Additional Sums"; bShowAddFields)
                {
                    Caption = 'Show Additional Sums';
                }
                field("Show G/L Integration Codes"; bShowGLFields)
                {
                    Caption = 'Zeige Fibu Integrationscodes';
                }
                field("Export Input Fields"; ExportInputFields)
                {
                    Caption = 'Export Input Fields';
                }
                field(Grouping; oSort)
                {
                    Caption = 'Grouping';
                    OptionCaption = 'Column Layout,Row Layout';
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        Window: Dialog;
        ExcelBuf: Record "Excel Buffer" temporary;
        Row: Integer;
        RecNo: Integer;
        TotalRecNo: Integer;
        JobForecastHeader: Record "Job Forecast Header";
        OutlineAgreementSetup: Record "Outline Agreement Setup";
        AccSchedManagement: Codeunit JobAccSchedManagement;
        JobStatisticMgt: Codeunit "Job Statistic Mgt.";
        DateFilter: Text;
        DateFilterWoStartingDate: Text;
        EntryNo: Integer;
        OrderValueLCY: Decimal;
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
        EffortRangeBuffer: Record "Job Reporting Buffer" temporary;
        EffortTypeInternalBuffer: Record "Job Reporting Buffer" temporary;
        EffortTypeExternalBuffer: Record "Job Reporting Buffer" temporary;
        EffortTypeTravelCostBuffer: Record "Job Reporting Buffer" temporary;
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
        PlanQty_TravCost: Decimal;
        PlanUnitPriceLCY_TravCost: Decimal;
        PlanTotalPriceLCY_TravCost: Decimal;
        ActualQty_TravCost: Decimal;
        ActualUnitPriceLCY_TravCost: Decimal;
        ActualTotalPriceLCY_TravCost: Decimal;
        ForecastQty_TravCost: Decimal;
        ForecastUnitPriceLCY_TravCost: Decimal;
        ForecastTotalPriceLCY_TravCost: Decimal;
        ColumnValuesDisplayed: array[10, 10] of Decimal;
        ValuePercTxt: Label '%1%';
        NoOfColumns: Integer;
        bShowAddFields: Boolean;
        bShowJobFields: Boolean;
        bShowGLFields: Boolean;
        oSort: Option Columnlayout,Rowlayout;
        JobReportingSetup: Record "Job Reporting Setup";
        ExportInputFields: Boolean;
        OpenOrderValueLCY: Decimal;
        ColumnSK: Integer;
        RowSK: Integer;
        ValueSK: Decimal;
        ColumnOrderVal: Integer;
        InvoicedValue: Decimal;
        tNumFormat: Label '#,##0.00';
        RowRangeStart: Integer;
        RowRangeEnd: Integer;
        ColRangeStart1: Integer;
        ColRangeEnd1: Integer;
        ColRangeStart2: Integer;
        ColRangeEnd2: Integer;
        ColRangeStart3: Integer;
        ColRangeEnd3: Integer;
        ColRangeEndHL: Integer;
        RowHL: Integer;
        i: Integer;
        _: Integer;
        G: Integer;
        l: Integer;
        o: Integer;
        b: Integer;
        a: Integer;
        i_Global: Integer;
        j_Global: Integer;

    local procedure EnterCell(RowNo: Integer; var ColumnNo: Integer; CellValue: Text[250]; Bold: Boolean; Itallic: Boolean; UnderLine: Boolean; CellType: Option Number,Text,Date,Time)
    begin
        ExcelBuf.Init;
        ExcelBuf.Validate("Row No.", RowNo);
        ExcelBuf.Validate("Column No.", ColumnNo);
        ExcelBuf."Cell Value as Text" := CellValue;
        ExcelBuf.Formula := '';
        ExcelBuf.Bold := Bold;
        ExcelBuf.Underline := UnderLine;
        ExcelBuf.Italic := Itallic;
        if CellType = CellType::Number then
            ExcelBuf.NumberFormat := tNumFormat;
        ExcelBuf."Cell Type" := CellType;
        ExcelBuf.Insert;
        ColumnNo += 1;
    end;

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
        PSPLinesPerEffortRangeLoc.SetFilter(DateFilter, DateFilter);
        PSPLinesPerEffortRangeLoc.SetFilter(StartingDateFilter, DateFilterWoStartingDate);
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
        BudgetLinesPerEffortTypeLoc.SetFilter(DateFilter, DateFilter);
        BudgetLinesPerEffortTypeLoc.SetFilter(StartingDateFilter, DateFilterWoStartingDate);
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
                EffortTypeLoc."Effort Source"::"Travel Costs":
                    AddTravelCosts(EffortTypeLoc,
                      BudgetLinesPerEffortTypeLoc.Sum_Quantity_Base, BudgetLinesPerEffortTypeLoc.Sum_Budget_Total_Cost_w_Oh_LCY,  // PlanMenge und PlanEK Betrag
                      BudgetLinesPerEffortTypeLoc.Sum_Usage_Qty_Base, BudgetLinesPerEffortTypeLoc.Sum_Usg_Total_Cost_with_Oh_LCY); // Verbrauch zu Verkaufsbetrag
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

            if EffortTypePar."Use Diff. in Rem Budget" then begin
                "Difference (LCY)" := "Plan Total Cost (LCY)" - "Actual Total Cost (LCY)";
            end else begin
                "Difference (LCY)" := 0;
            end;

            Insert(true);
        end;
    end;

    local procedure AddTravelCosts(EffortTypePar: Record "Effort Type"; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    begin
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
        ResultPercVar := StrSubstNo(ValuePercTxt, Format(ResultPercLoc, 0, '<Sign><Integer Thousand><Decimals,2>'));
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
            SetFilter("Starting Date", DateFilterWoStartingDate);
            SetFilter("Date Filter", DateFilter);
            SetAutoCalcFields("Budget Total Cost w. Oh. (LCY)");
            if FindSet(false, false) then begin
                repeat
                    TotalRetVal := TotalRetVal + "Budget Total Cost w. Oh. (LCY)";
                until Next = 0;
            end;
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
            SetFilter("Posting Date", DateFilter);
            CalcSums("Total Cost with Overhead (LCY)");
            exit("Total Cost with Overhead (LCY)");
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
            SetFilter("Starting Date", DateFilterWoStartingDate);
            CalcSums("FC Total Cost with Oh. (LCY)");
            exit("FC Total Cost with Oh. (LCY)");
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
            SetFilter("Starting Date", DateFilterWoStartingDate);
            CalcSums("H EAC", "FC Total Cost with Oh. (LCY)");

            QtyVar := "H EAC";
            TotalCostVar := "FC Total Cost with Oh. (LCY)";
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
            SetFilter("Starting Date", DateFilterWoStartingDate);
            CalcSums("H EAC", "FC Total Cost with Oh. (LCY)");
            QtyVar := "H EAC";
            TotalCostVar := "FC Total Cost with Oh. (LCY)";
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
                SetFilter("Starting Date", DateFilterWoStartingDate);
                SetAutoCalcFields("Budget Total Cost w. Oh. (LCY)", "Usg. Total Cost with Oh. (LCY)", "Commitment w. OH Lvl 2 (LCY)");
                if FindSet(false, false) then begin
                    repeat
                        PlannedAmtLoc :=
                           "Budget Total Cost w. Oh. (LCY)" - "Usg. Total Cost with Oh. (LCY)" - "Commitment w. OH Lvl 2 (LCY)";
                        if PlannedAmtLoc > 0 then begin
                            PlannedCommitRetVal := PlannedCommitRetVal + PlannedAmtLoc;
                        end;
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
            SetFilter("Starting Date", DateFilterWoStartingDate);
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
            SetFilter("Posting Date", DateFilter);
            CalcSums("Total Cost with Overhead (LCY)");
            exit("Total Cost with Overhead (LCY)");
        end;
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

    local procedure GetValueFromJobEvaluationEntry(var JobVar: Record Job; GLIntegrationCodeFilterPar: Text): Decimal
    var
        JobEvaluationEntryLoc: Record "Job Evaluation Entry";
        ActivationAmtLoc: Decimal;
        i: Integer;
    begin
        if GLIntegrationCodeFilterPar = '' then begin
            exit(0);
        end;

        with JobEvaluationEntryLoc do begin
            for i := 0 to 1 do begin
                Reset;
                SetRange("Job No.", JobVar."No.");
                SetFilter("G/L Integration", GLIntegrationCodeFilterPar);
                SetFilter("Posting Date", DateFilter);
                SetRange("Evaluation Type", i);
                CalcSums("Post. Evaluation Amount");
                if i = 0 then begin
                    ActivationAmtLoc := "Post. Evaluation Amount";
                end else begin
                    ActivationAmtLoc := ActivationAmtLoc - "Post. Evaluation Amount";
                end;
            end;
            exit(ActivationAmtLoc);
        end;
    end;

    local procedure SetAddFilter()
    begin
        DateFilter := Job.GetFilter("Starting Date");
    end;

    local procedure CalcAccSchedule()
    var
        JobReportingSetup: Record "Job Reporting Setup";
        AccScheduleName: Record "Job Acc. Schedule Name";
        JobAccScheduleLine: Record "Job Acc. Schedule Line";
        JobColumnLayout: Record "Job Column Layout";
        i: Integer;
        j: Integer;
    begin
        JobReportingSetup.Get;
        RowSK := 0;
        ColumnSK := 0;
        if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
            AccScheduleName.SetRange(Name, JobReportingSetup."Job Acc. Schedule Name")
        else
            AccScheduleName.SetRange(Name, JobReportingSetup."Alt. Job Acc. Schedule Name");
        if not AccScheduleName.FindFirst then
            exit;
        //ERROR('No Job Account Schedule Name found');
        i := 1;
        j := 1;

        if oSort = oSort::Columnlayout then begin
            JobAccScheduleLine.SetRange("Schedule Name", AccScheduleName.Name);
            JobAccScheduleLine.SetFilter("Date Filter", Job.GetFilter("Posting Date Filter"));
            JobAccScheduleLine.SetRange("Include in Project Control", true);
            JobAccScheduleLine.SetFilter("Job Filter", Job."No.");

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
                            // dako++
                            if (JobAccScheduleLine."Row No." = JobReportingSetup."Row No. Prime Costs") and
                               (JobColumnLayout."Column No." = JobReportingSetup."Line No. Actual Value") then begin
                                RowSK := i;
                                ColumnSK := j;
                                ValueSK := ColumnValuesDisplayed[i, j] + OpenOrderValueLCY;
                            end;
                            if (JobAccScheduleLine."Row No." = JobReportingSetup."Row No. Invoiced") and
                               (JobColumnLayout."Column No." = JobReportingSetup."Line No. Actual Value") then begin
                                InvoicedValue := ColumnValuesDisplayed[i, j];
                            end;
                            // dako--
                            //ColumnTextDisplayed[i,j] := JobAccScheduleLine.Description + ' ' + JobColumnLayout."Column Header";
                            if i = 10 then begin
                                j += 1;
                                i := 1;
                            end else
                                i += 1;
                        until JobColumnLayout.Next = 0;
                until JobAccScheduleLine.Next = 0;
        end else begin
            if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
                JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Job Column Layout Name")
            else
                JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Alt. Job Column Layout Name");

            JobColumnLayout.SetRange("Include in Project Control", true);
            if not JobColumnLayout.FindFirst then
                JobColumnLayout.SetRange("Include in Project Control");
            if JobColumnLayout.FindSet(false, false) then
                repeat
                    JobAccScheduleLine.SetRange("Schedule Name", AccScheduleName.Name);
                    JobAccScheduleLine.SetFilter("Date Filter", Job.GetFilter("Posting Date Filter"));
                    JobAccScheduleLine.SetRange("Include in Project Control", true);
                    JobAccScheduleLine.SetFilter("Job Filter", Job."No.");
                    if JobAccScheduleLine.FindSet(false, false) then
                        repeat
                            ColumnValuesDisplayed[i, j] := AccSchedManagement.CalcCell(JobAccScheduleLine, JobColumnLayout, false);
                            // dako++
                            if (JobAccScheduleLine."Row No." = JobReportingSetup."Row No. Prime Costs") and
                               (JobColumnLayout."Column No." = JobReportingSetup."Line No. Actual Value") then begin
                                RowSK := i;
                                ColumnSK := j;
                                ValueSK := ColumnValuesDisplayed[i, j];
                            end;
                            if (JobAccScheduleLine."Row No." = JobReportingSetup."Row No. Invoiced") and
                               (JobColumnLayout."Column No." = JobReportingSetup."Line No. Actual Value") then begin
                                InvoicedValue := ColumnValuesDisplayed[i, j];
                            end;
                            // dako--
                            //ColumnTextDisplayed[i,j] := JobAccScheduleLine.Description + ' ' + JobColumnLayout."Column Header";
                            if i = 10 then begin
                                j += 1;
                                i := 1;
                            end else
                                i += 1;
                        until JobAccScheduleLine.Next = 0;
                until JobColumnLayout.Next = 0;
        end;
        i_Global := i;
        j_Global := j;
    end;

    local procedure InsertHeadline()
    var
        JobReportingSetup: Record "Job Reporting Setup";
        AccScheduleName: Record "Job Acc. Schedule Name";
        JobAccScheduleLine: Record "Job Acc. Schedule Line";
        JobColumnLayout: Record "Job Column Layout";
        NextColumn: Integer;
        GLInt: Record "G/L Integration Code";
    begin
        NextColumn := 1;
        EnterCell(Row, NextColumn, 'Nr.', true, false, false, 1);
        EnterCell(Row, NextColumn, 'Kundenname', true, false, false, 1);
        EnterCell(Row, NextColumn, 'Projektleiter', true, false, false, 1);
        EnterCell(Row, NextColumn, 'Beschreibung', true, false, false, 1);
        if bShowJobFields then begin
            EnterCell(Row, NextColumn, 'Beschreibung 2', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Errichtungsdatum', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Status', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Startdatum', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Enddatum', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Glob. Dim 1', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Glob. Dim 2', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Gesperrt', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Korrigiert am', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Verk. an Debitor Nr.', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Verk. an Name', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Angebotswert (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Auftragswert (MW)', true, false, false, 1);
        end;
        EnterCell(Row, NextColumn, 'Offener Bestellwert (MW)', true, false, false, 1);
        // HIS081.dako++
        EnterCell(Row, NextColumn, 'Offener Rechnungsbetrag (MW)', true, false, false, 1);
        EnterCell(Row, NextColumn, 'Rechnungsbetrag (MW)', true, false, false, 1);
        // HIS081.dako--
        if bShowAddFields then begin
            EnterCell(Row, NextColumn, 'Plan Auftragswert (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Auftragswert (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'FC Auftragswert (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Nachtragswert (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Plan Bonuswert (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Bonuswert (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Plan Kosten (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Kosten (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'FC Kosten (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Plan Ergebnis (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Ergebnis (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'FC Ergebnis (MW)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Plan Ergebnis (%)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Ergebnis (%)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'FC Ergebnis (%)', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Obligo', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Gepl. Obligo', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Plan Menge Leistungen', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Plan Betrag Leistungen', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Menge Leistungen', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Betrag Leistungen', true, false, false, 1);
            EnterCell(Row, NextColumn, 'FC Menge Leistungen', true, false, false, 1);
            EnterCell(Row, NextColumn, 'FC Betrag Leistungen', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Plan Menge Eigenleistung', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Plan Betrag Eigenleistung', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Menge Eigenleistung', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Betrag Eigenleistung', true, false, false, 1);
            EnterCell(Row, NextColumn, 'FC Menge Eigenleistung', true, false, false, 1);
            EnterCell(Row, NextColumn, 'FC Betrag Eigenleistung', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Plan Betrag Fremdleistung', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Betrag Fremsleistung', true, false, false, 1);
            EnterCell(Row, NextColumn, 'FC Betrag Fremdleistung', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Plan Menge Reisekosten', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Plan Betrag Reisekosten', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Menge Reisekosten', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Ist Betrag Reisekosten', true, false, false, 1);
            EnterCell(Row, NextColumn, 'FC Menge Reisekosten', true, false, false, 1);
            EnterCell(Row, NextColumn, 'FC Betrag Reisekosten', true, false, false, 1);
        end;

        NoOfColumns := 0;
        JobReportingSetup.Get;
        if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
            AccScheduleName.SetRange(Name, JobReportingSetup."Job Acc. Schedule Name")
        else
            AccScheduleName.SetRange(Name, JobReportingSetup."Alt. Job Acc. Schedule Name");

        if not AccScheduleName.FindFirst then
            exit;
        //ERROR('No Job Account Schedule Name found');

        if oSort = oSort::Columnlayout then begin
            JobAccScheduleLine.SetRange("Schedule Name", AccScheduleName.Name);
            JobAccScheduleLine.SetFilter("Date Filter", Job.GetFilter("Posting Date Filter"));
            JobAccScheduleLine.SetRange("Include in Project Control", true);
            JobAccScheduleLine.SetFilter("Job Filter", Job."No.");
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
                            EnterCell(Row, NextColumn, JobAccScheduleLine.Description + ' ' + JobColumnLayout."Column Header", true, true, false, 1);
                            //NextColumn += 1;
                            NoOfColumns += 1;
                        until JobColumnLayout.Next = 0;
                until JobAccScheduleLine.Next = 0;
        end else begin
            if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
                JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Job Column Layout Name")
            else
                JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Alt. Job Column Layout Name");
            JobColumnLayout.SetRange("Include in Project Control", true);
            if not JobColumnLayout.FindFirst then
                JobColumnLayout.SetRange("Include in Project Control");
            if JobColumnLayout.FindSet(false, false) then
                repeat
                    JobAccScheduleLine.SetRange("Schedule Name", AccScheduleName.Name);
                    JobAccScheduleLine.SetFilter("Date Filter", Job.GetFilter("Posting Date Filter"));
                    JobAccScheduleLine.SetRange("Include in Project Control", true);
                    JobAccScheduleLine.SetFilter("Job Filter", Job."No.");
                    if JobAccScheduleLine.FindSet(false, false) then
                        repeat
                            EnterCell(Row, NextColumn, JobAccScheduleLine.Description + ' ' + JobColumnLayout."Column Header", true, true, false, 1);
                            //NextColumn += 1;
                            NoOfColumns += 1;
                        until JobAccScheduleLine.Next = 0;
                until JobColumnLayout.Next = 0;
        end;
        if bShowGLFields then begin
            GLInt.SetCurrentKey("Job Reporting Order");
            GLInt.SetRange("Print in Job Reporting", true);
            if GLInt.FindSet then
                repeat
                    EnterCell(Row, NextColumn, GLInt.Description, true, true, false, 1);
                    //NextColumn += 1;
                    NoOfColumns += 1;
                until GLInt.Next = 0;

        end;
        if ExportInputFields then begin
            RowRangeStart := RowHL;
            ColRangeStart1 := NextColumn;
            ColRangeEnd1 := NextColumn;
            EnterCell2(Row - 1, NextColumn, 'EINGABE', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Rest Material', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Rest Material inkl MGK', true, false, true, 1);
            EnterCell2(Row - 1, NextColumn, 'EINGABE', true, false, false, 1);
            ColRangeStart2 := NextColumn;
            ColRangeEnd2 := NextColumn;
            EnterCell(Row, NextColumn, 'Rest Fremdleistung', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Rest Fremdl. inkl MGK', true, false, true, 1);
            ColRangeStart3 := NextColumn;
            EnterCell2(Row - 1, NextColumn, 'EINGABE', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Rest Eigenleistung', true, false, true, 1);
            ColRangeEnd3 := NextColumn;
            EnterCell2(Row - 1, NextColumn, 'EINGABE', true, false, false, 1);
            EnterCell(Row, NextColumn, 'Rest ILV', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Forecast SK', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Ist-Wert SK', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Gesamt SK', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Plan Auftragswert', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Fakturiert', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Gewinn geplant', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Gewinn geplant %', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Abwertung gesamt', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Fertigstellungstermin', true, false, true, 1);
            EnterCell(Row, NextColumn, 'Kommentar', true, false, true, 1);

        end;
        ColRangeEndHL := NextColumn - 1;
    end;

    local procedure EnterFormula(RowNo: Integer; var ColumnNo: Integer; CellValue: Text[250]; Bold: Boolean; UnderLine: Boolean; NumberFormat: Text[30])
    begin
        ExcelBuf.Init;
        ExcelBuf.Validate("Row No.", RowNo);
        ExcelBuf.Validate("Column No.", ColumnNo);
        ExcelBuf."Cell Value as Text" := '';
        ExcelBuf.Formula := CellValue; // is converted to formula later.
        ExcelBuf.Bold := Bold;
        ExcelBuf.Underline := UnderLine;
        ExcelBuf.NumberFormat := NumberFormat;
        ExcelBuf.Insert;
        ColumnNo += 1;
    end;

    local procedure GetxColID(pColumn: Integer) pXColID: Text[10]
    var
        x: Integer;
        i: Integer;
        y: Integer;
        c: Char;
        t: Text[30];
    begin
        pXColID := '';
        x := pColumn;
        while x > 26 do begin
            y := x mod 26;
            if y = 0 then
                y := 26;
            c := 64 + y;
            i := i + 1;
            t[i] := c;
            x := (x - y) div 26;
        end;
        if x > 0 then begin
            c := 64 + x;
            i := i + 1;
            t[i] := c;
        end;
        for x := 1 to i do
            pXColID[x] := t[1 + i - x];
    end;

    local procedure CalcOpenOrderValueLCY(pJobNo: Code[20]): Decimal
    var
        rPurchLine: Record "Purchase Line";
    begin

        rPurchLine.SetRange("Document Type", rPurchLine."Document Type"::Order);
        rPurchLine.SetRange("Job No.", pJobNo);
        rPurchLine.SetFilter("Outstanding Qty. (Base)", '<>%1', 0);
        rPurchLine.SetFilter(Type, '<>%1', 0);
        rPurchLine.CalcSums("Outst. Amt. w. OH Lvl 2 (LCY)");
        exit(rPurchLine."Outst. Amt. w. OH Lvl 2 (LCY)");
    end;

    local procedure EnterCell2(RowNo: Integer; ColumnNo: Integer; CellValue: Text[250]; Bold: Boolean; Itallic: Boolean; UnderLine: Boolean; CellType: Option Number,Text,Date,Time)
    begin
        ExcelBuf.Init;
        ExcelBuf.Validate("Row No.", RowNo);
        ExcelBuf.Validate("Column No.", ColumnNo);
        ExcelBuf."Cell Value as Text" := CellValue;
        ExcelBuf.Formula := '';
        ExcelBuf.Bold := Bold;
        ExcelBuf.Underline := UnderLine;
        ExcelBuf.Italic := Itallic;
        if CellType = CellType::Number then
            ExcelBuf.NumberFormat := tNumFormat;
        ExcelBuf."Cell Type" := CellType;
        ExcelBuf.Insert;
    end;

    local procedure SetGLIntegration(pJobNo: Code[20])
    var
        GLIntegration: Record "G/L Integration Code";
        i: Integer;
        j: Integer;
        Job: Record Job;
    begin
        if not bShowGLFields then
            exit;
        if not Job.Get(pJobNo) then
            exit;
        i := i_Global;
        j := j_Global;

        GLIntegration.SetCurrentKey("Job Reporting Order");
        GLIntegration.SetRange("Print in Job Reporting", true);
        if GLIntegration.FindSet then
            repeat
                ColumnValuesDisplayed[i, j] := GetValueFromJobEvaluationEntry(Job, GLIntegration.Code);
                //ColumnTextDisplayed[i,j] := GLIntegration.Description;
                if i = 10 then begin
                    j += 1;
                    i := 1;
                end else
                    i += 1;
            until GLIntegration.Next = 0;
    end;
}

