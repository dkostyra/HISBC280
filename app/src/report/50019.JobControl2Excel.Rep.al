report 50019 "HISJob Control 2 Excel"
{
    ApplicationArea = All;
    Caption = 'Job Control 2 Excel';
    ProcessingOnly = true;
    UseRequestPage = true;

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", "Bill-to Customer No.", Status, "KVSPSAResponsibility Center";

            trigger OnPreDataItem() // DI Job
            var
                rRespCenter: Record "Responsibility Center";
                RespCenterFilter: Text;
            begin
                // TODO new project
                // Job.KVSPSASetSecurityFilterOnRespCenter;
                JobReportingSetup.Get();
                SetFilter(Status, '<>%1&', Enum::"Job Status"::Completed);
                Window.Open(
                  'Projektcontrolling Export' +
                  '@1@@@@@@@@@@@@@@@@@@@@@\');
                Window.Update(1, 0);
                TotalRecNo := Job.Count;
                RecNo := 0;

                ExcelBuffer.DeleteAll();
                Clear(ExcelBuffer);
                EnterCell2(1, 1, 'Projektcontrolling', true, true, false, 1);
                EnterCell2(2, 1, 'Erstellungsdatum', true, true, false, 1);
                EnterCell2(2, 2, StrSubstNo('%1.%2.%3', Date2DMY(Today, 1), Date2DMY(Today, 2), Date2DMY(Today, 3)), true, true, false, 2);
                EnterCell2(3, 1, 'Datumsfilter', true, true, false, 1);
                EnterCell2(3, 2, Job.GetFilter("Posting Date Filter"), false, false, false, 1);

                RespCenterFilter := Job.GetFilter("KVSPSAResponsibility Center");
                if RespCenterFilter <> '' then begin
                    rRespCenter.Get(RespCenterFilter);
                    EnterCell2(4, 1, 'Zustädigkeit', true, true, false, 1);
                    EnterCell2(4, 2, StrSubstNo('%1 %2', rRespCenter.Code, rRespCenter.Name), false, false, false, 1);
                end;
                EnterCell2(1, 3, 'MGK %', false, false, false, 1);
                EnterCell2(2, 3, Format(JobReportingSetup."Surcharge % Material"), false, false, false, 0);

                Row := 6;
                RowHL := Row;

                InsertHeadline();
            end;

            trigger OnAfterGetRecord() // DI Job
            var
                rResource: Record Resource;
                ColAdd1: Integer;
                ColAdd2: Integer;
                ColAdd3: Integer;
                ColSK: Integer;
                Column: Integer;
                ColumnSpace: Integer;
                i: Integer;
                j: Integer;
                FieldString: Text;
            begin
                // TODO new project
                // Job.KVSPSACalcBudgetIndicators;
                // Job.KVSPSACalcProfitIndicators;

                EntryNo := 1;
                EffortRangeBuffer.DeleteAll(false);
                EffortTypeInternalBuffer.DeleteAll(false);
                EffortTypeExternalBuffer.DeleteAll(false);
                EffortTypeTravelCostBuffer.DeleteAll(false);

                // Auftragseingang
                OrderValueLCY := JobStatisticMgt.CalcOrderValueLCY(Job, Enum::HISOrderValueAmountType::Base, DateFilter);
                AddendumValueLCY := JobStatisticMgt.CalcOrderValueLCY(Job, Enum::HISOrderValueAmountType::Addendum, DateFilter);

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
                if JobReportingSetup."Calc Actual Result from Plan" then
                    CalcResult(PlanOrderValueLCY, ActualCostsLCY, ActualResultLCY, ActualResultPerc)
                else
                    CalcResult(ActualOrderValueLCY, ActualCostsLCY, ActualResultLCY, ActualResultPerc);

                if GetJobForecast(Job) then begin
                    ForecastOrderValueLCY := CalcForecastOrderValue();
                    ForecastCostsLCY := -CalcForecastCosts();
                    CalcResult(ForecastOrderValueLCY, ForecastCostsLCY, ForecastResultLCY, ForecastResultPerc);
                end else begin
                    ForecastCostsLCY := 0;
                    ForecastOrderValueLCY := 0;
                    ForecastResultLCY := 0;
                    ForecastResultPerc := '';
                end;

                CreateSoPBuffer(Job);
                CreateEffortBuffers(Job);
                Commitment := -Job."HISPurchLiability w OH.L2(LCY)";
                PlannedCommitment := CalcPlannedCommitment(Job);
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
                    rResource.Init();
                Row := Row + 1;
                Column := 1;
                EnterCell(Row, Column, Job."No.", false, false, false, 1);
                EnterCell(Row, Column, Job."Sell-to Customer Name", false, false, false, 1);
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
                    EnterCell(Row, Column, Job."Sell-to Customer Name", false, false, false, 1);
                    EnterCell(Row, Column, Format(Job."HISQuote Value (LCY)"), false, false, false, 0);
                    EnterCell(Row, Column, Format(OrderValueLCY), false, false, false, 0);
                end;
                EnterCell(Row, Column, Format(OpenOrderValueLCY), false, false, false, 0);
                EnterCell(Row, Column, Format(OpenSalesAmountLCY), false, false, false, 0);
                EnterCell(Row, Column, Format(SalesAmountLCY), false, false, false, 0);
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

                CalcAccSchedule();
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

            trigger OnPostDataItem() // DI Job
            var
                FileManagement: Codeunit "File Management";
                ExcelFileName: Label '%1 Jobs %2';
                FileNameWithoutExtension: Text;
            begin
                Window.Close();
                FileNameWithoutExtension := StrSubstNo(ExcelFileName, CompanyName, CurrentDateTime);
                FileNameWithoutExtension := FileManagement.StripNotsupportChrInFileName(FileNameWithoutExtension);
                ExcelBuffer.SetFriendlyFilename(FileNameWithoutExtension);
                ExcelBuffer.OpenExcel();
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                field("Show Job Fields"; bShowJobFields)
                {
                    ApplicationArea = All;
                    Caption = 'Show Job Fields';
                }
                field("Show Additional Sums"; bShowAddFields)
                {
                    ApplicationArea = All;
                    Caption = 'Show Additional Sums';
                }
                field("Show G/L Integration Codes"; bShowGLFields)
                {
                    ApplicationArea = All;
                    Caption = 'Zeige Fibu Integrationscodes';
                }
                field("Export Input Fields"; ExportInputFields)
                {
                    ApplicationArea = All;
                    Caption = 'Export Input Fields';
                }
                field(Grouping; oSort)
                {
                    ApplicationArea = All;
                    Caption = 'Grouping';
                    OptionCaption = 'Column Layout,Row Layout';
                }
            }
        }
    }

    labels { }

    var
        Window: Dialog;
        ExcelBuffer: Record "Excel Buffer" temporary;
        Row: Integer;
        RecNo: Integer;
        TotalRecNo: Integer;
#pragma warning disable AL0432
        JobForecastHeader: Record "KVSPSAJob Forecast Header";
#pragma warning restore AL0432
        OutlineAgreementSetup: Record "HISOutline Agreement Setup";
        AccSchedManagement: Codeunit KVSPSAJobAccSchedManagement;
        JobStatisticMgt: Codeunit "HISJob Statistic Mgt.";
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
        EffortRangeBuffer, EffortTypeExternalBuffer, EffortTypeInternalBuffer, EffortTypeTravelCostBuffer : Record HISJobReportingBuffer;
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
        JobReportingSetup: Record HISJobReportingSetup;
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
        ExcelBuffer.Init();
        ExcelBuffer.Validate("Row No.", RowNo);
        ExcelBuffer.Validate("Column No.", ColumnNo);
        ExcelBuffer."Cell Value as Text" := CellValue;
        ExcelBuffer.Formula := '';
        ExcelBuffer.Bold := Bold;
        ExcelBuffer.Underline := UnderLine;
        ExcelBuffer.Italic := Itallic;
        if CellType = CellType::Number then
            ExcelBuffer.NumberFormat := tNumFormat;
        ExcelBuffer."Cell Type" := CellType;
        ExcelBuffer.Insert();
        ColumnNo += 1;
    end;

    local procedure GetJobForecast(Job: Record Job): Boolean
    begin
        Clear(JobForecastHeader);
        JobForecastHeader.Reset();
        JobForecastHeader.SetCurrentKey("Job No.", "Forecast Status", "Release Date");
        JobForecastHeader.SetRange("Job No.", Job."No.");
        JobForecastHeader.SetRange("Forecast Status", JobForecastHeader."Forecast Status"::Released);
        exit(JobForecastHeader.FindLast());
    end;

    local procedure CreateSoPBuffer(Job: Record Job)
    var
        EffortRange: Record HISEffortRange;
        PSPLinesPerEffortRange: Query HISPSPLinesPerEffortRange;
    begin
        Clear(PSPLinesPerEffortRange);
        PSPLinesPerEffortRange.SetFilter(JobNoFilter, Job."No.");
        PSPLinesPerEffortRange.SetFilter(DateFilter, DateFilter);
        PSPLinesPerEffortRange.SetFilter(StartingDateFilter, DateFilterWoStartingDate);
        PSPLinesPerEffortRange.Open();
        while PSPLinesPerEffortRange.Read() do begin
            EffortRange.Get(PSPLinesPerEffortRange.Effort_Range_Code);
            AddSoP(
              EffortRange,
              PSPLinesPerEffortRange.Sum_Quantity, PSPLinesPerEffortRange.Sum_PSP_Total_Cost_with_Oh_LCY,
              PSPLinesPerEffortRange.Sum_Usage_Quantity_Base, PSPLinesPerEffortRange.Sum_Usg_Total_Cost_with_Oh_LCY);
            EntryNo := EntryNo + 1;
        end;
    end;

    local procedure CreateEffortBuffers(Job: Record Job)
    var
        EffortType: Record HISEffortType;
        BudgetLinesPerEffortType: Query HISBudgetLinesPerEffortType;
    begin
        Clear(BudgetLinesPerEffortType);
        BudgetLinesPerEffortType.SetFilter(JobNoFilter, Job."No.");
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
                Enum::HISEffortSourceType::TravelCost:
                    AddTravelCosts(EffortType,
                      BudgetLinesPerEffortType.Sum_Quantity_Base, BudgetLinesPerEffortType.Sum_Budget_Total_Cost_w_Oh_LCY,  // PlanMenge und PlanEK Betrag
                      BudgetLinesPerEffortType.Sum_Usage_Qty_Base, BudgetLinesPerEffortType.Sum_Usg_Total_Cost_with_Oh_LCY); // Verbrauch zu Verkaufsbetrag
                else
                    EffortType.TestField("Effort Source");
            end;
            EntryNo := EntryNo + 1;
        end;
    end;

    local procedure AddSoP(EffortRange: Record HISEffortRange; PlanQuantity: Decimal; PlanAmount: Decimal; ActualQuantity: Decimal; ActualAmount: Decimal)
    begin

        EffortRangeBuffer.Init();
        EffortRangeBuffer."Entry No." := EntryNo;
        EffortRangeBuffer.Validate("Effort Range Code", EffortRange.Code);

        EffortRangeBuffer."Plan Qty." := PlanQuantity;
        EffortRangeBuffer."Plan Total Cost (LCY)" := PlanAmount;
        CalcPriceByQtyTotal(EffortRangeBuffer."Plan Qty.", EffortRangeBuffer."Plan Total Cost (LCY)", EffortRangeBuffer."Plan Unit Cost (LCY)");

        EffortRangeBuffer."Actual Qty." := ActualQuantity;
        EffortRangeBuffer."Actual Total Cost (LCY)" := ActualAmount;
        CalcPriceByQtyTotal(EffortRangeBuffer."Actual Qty.", EffortRangeBuffer."Actual Total Cost (LCY)", EffortRangeBuffer."Actual Unit Cost (LCY)");

        CalcForeCastSOP(EffortRange, EffortRangeBuffer."Forecast Qty.", EffortRangeBuffer."Forecast Unit Cost (LCY)", EffortRangeBuffer."Forecast Total Cost (LCY)");
        EffortRangeBuffer.Insert(true);
    end;

    local procedure AddInHouseEffort(EffortType: Record HISEffortType; PlanQuantity: Decimal; PlanAmount: Decimal; ActualQuantity: Decimal; ActualAmount: Decimal)
    begin
        EffortTypeInternalBuffer.Init();
        EffortTypeInternalBuffer."Entry No." := EntryNo;
        EffortTypeInternalBuffer.Validate("Effort Type Code", EffortType.Code);

        EffortTypeInternalBuffer."Plan Qty." := PlanQuantity;
        EffortTypeInternalBuffer."Plan Total Cost (LCY)" := PlanAmount;
        CalcPriceByQtyTotal(EffortTypeInternalBuffer."Plan Qty.", EffortTypeInternalBuffer."Plan Total Cost (LCY)", EffortTypeInternalBuffer."Plan Unit Cost (LCY)");

        EffortTypeInternalBuffer."Actual Qty." := ActualQuantity;
        EffortTypeInternalBuffer."Actual Total Cost (LCY)" := ActualAmount;
        CalcPriceByQtyTotal(EffortTypeInternalBuffer."Actual Qty.", EffortTypeInternalBuffer."Actual Total Cost (LCY)", EffortTypeInternalBuffer."Actual Unit Cost (LCY)");

        CalcForeCastByEffortType(EffortType, EffortTypeInternalBuffer."Forecast Qty.", EffortTypeInternalBuffer."Forecast Unit Cost (LCY)", EffortTypeInternalBuffer."Forecast Total Cost (LCY)");
        EffortTypeInternalBuffer.Insert(true);
    end;

    local procedure AddExtEffort(EffortType: Record HISEffortType; PlanAmount: Decimal; ActualAmount: Decimal)
    begin
        EffortTypeExternalBuffer.Init();
        EffortTypeExternalBuffer."Entry No." := EntryNo;
        EffortTypeExternalBuffer.Validate("Effort Type Code", EffortType.Code);

        EffortTypeExternalBuffer."Plan Total Cost (LCY)" := PlanAmount;
        CalcPriceByQtyTotal(EffortTypeExternalBuffer."Plan Qty.", EffortTypeExternalBuffer."Plan Total Cost (LCY)", EffortTypeExternalBuffer."Plan Unit Cost (LCY)");

        EffortTypeExternalBuffer."Actual Total Cost (LCY)" := ActualAmount;
        CalcPriceByQtyTotal(EffortTypeExternalBuffer."Actual Qty.", EffortTypeExternalBuffer."Actual Total Cost (LCY)", EffortTypeExternalBuffer."Actual Unit Cost (LCY)");

        CalcForeCastByEffortType(EffortType, EffortTypeExternalBuffer."Forecast Qty.", EffortTypeExternalBuffer."Forecast Unit Cost (LCY)", EffortTypeExternalBuffer."Forecast Total Cost (LCY)");

        if EffortType."Use Diff. in Rem Budget" then
            EffortTypeExternalBuffer."Difference (LCY)" := EffortTypeExternalBuffer."Plan Total Cost (LCY)" - EffortTypeExternalBuffer."Actual Total Cost (LCY)"
        else
            EffortTypeExternalBuffer."Difference (LCY)" := 0;

        EffortTypeExternalBuffer.Insert(true);
    end;

    local procedure AddTravelCosts(EffortType: Record HISEffortType; PlanQuantity: Decimal; PlanAmount: Decimal; ActualQuantity: Decimal; ActualAmount: Decimal)
    begin
        EffortTypeTravelCostBuffer.Init();
        EffortTypeTravelCostBuffer."Entry No." := EntryNo;
        EffortTypeTravelCostBuffer.Validate("Effort Type Code", EffortType.Code);
        if not EffortType."Print Amount Only" then
            EffortTypeTravelCostBuffer."Plan Qty." := PlanQuantity;
        EffortTypeTravelCostBuffer."Plan Total Cost (LCY)" := PlanAmount;
        CalcPriceByQtyTotal(EffortTypeTravelCostBuffer."Plan Qty.", EffortTypeTravelCostBuffer."Plan Total Cost (LCY)", EffortTypeTravelCostBuffer."Plan Unit Cost (LCY)");

        if not EffortType."Print Amount Only" then
            EffortTypeTravelCostBuffer."Actual Qty." := ActualQuantity;
        EffortTypeTravelCostBuffer."Actual Total Cost (LCY)" := ActualAmount;
        CalcPriceByQtyTotal(EffortTypeTravelCostBuffer."Actual Qty.", EffortTypeTravelCostBuffer."Actual Total Cost (LCY)", EffortTypeTravelCostBuffer."Actual Unit Cost (LCY)");

        CalcForeCastByEffortType(EffortType, EffortTypeTravelCostBuffer."Forecast Qty.", EffortTypeTravelCostBuffer."Forecast Unit Cost (LCY)", EffortTypeTravelCostBuffer."Forecast Total Cost (LCY)");
        EffortTypeTravelCostBuffer.Insert(true);
    end;

    local procedure CalcResult(SaleAmount: Decimal; CostAmount: Decimal; var Result: Decimal; var ResultPercentAsText: Text)
    var
        ResultPercentAsDecimal: Decimal;
    begin
        Result := SaleAmount + CostAmount;
        if SaleAmount <> 0 then
            ResultPercentAsDecimal := Round(Result / SaleAmount * 100, 0.1)
        else
            ResultPercentAsDecimal := 0;
        ResultPercentAsText := StrSubstNo(ValuePercTxt, Format(ResultPercentAsDecimal, 0, '<Sign><Integer Thousand><Decimals,2>'));
    end;

    local procedure CalcPriceByQtyTotal(Quantity: Decimal; TotalAmount: Decimal; var UnitAmount: Decimal)
    begin
        if Quantity <> 0 then
            UnitAmount := TotalAmount / Quantity
        else
            UnitAmount := 0;
        UnitAmount := Round(UnitAmount, 0.01);
    end;

    local procedure CalcPlanCosts(Job: Record Job) TotalValue: Decimal
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("Job No.", Job."No.");
        KVSPSAJobPSPLine.SetRange(Active, true);
        KVSPSAJobPSPLine.SetRange(Type, KVSPSAJobPSPLine.Type::"Work Package");
        KVSPSAJobPSPLine.SetFilter("Starting Date", DateFilterWoStartingDate);
        KVSPSAJobPSPLine.SetFilter("Date Filter", DateFilter);
        KVSPSAJobPSPLine.SetAutoCalcFields(HISBudgetTotalCostWithOhLCY);
        if KVSPSAJobPSPLine.FindSet(false) then
            repeat
                TotalValue := TotalValue + KVSPSAJobPSPLine.HISBudgetTotalCostWithOhLCY;
            until KVSPSAJobPSPLine.Next() = 0;
    end;

    local procedure CalcActualCosts(Job: Record Job): Decimal
    var
        HISJobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        HISJobLedgerEntryAdd.Reset();
        HISJobLedgerEntryAdd.SetRange(JobNo, Job."No.");
        HISJobLedgerEntryAdd.SetRange(EntryType, Enum::"Job Journal Line Entry Type"::Usage);
        HISJobLedgerEntryAdd.SetFilter(PostingDate, DateFilter);
        HISJobLedgerEntryAdd.CalcSums(TotalCostWithOverheadLCY);
        exit(HISJobLedgerEntryAdd.TotalCostWithOverheadLCY);
    end;

    local procedure CalcForecastOrderValue(): Decimal
    var
#pragma warning disable AL0432
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432
    begin
        KVSPSAJobForecastLine.Reset();
        KVSPSAJobForecastLine.SetRange("Job Forecast No.", JobForecastHeader."No.");
        KVSPSAJobForecastLine.SetRange(Type, KVSPSAJobForecastLine.Type::"Work Package");
        KVSPSAJobForecastLine.CalcSums("Sales Profit EAC");
        exit(KVSPSAJobForecastLine."Sales Profit EAC");
    end;

    local procedure CalcForecastCosts(): Decimal
    var
#pragma warning disable AL0432
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432
    begin
        KVSPSAJobForecastLine.Reset();
        KVSPSAJobForecastLine.SetRange("Job Forecast No.", JobForecastHeader."No.");
        KVSPSAJobForecastLine.SetRange(Type, KVSPSAJobForecastLine.Type::"Work Package");
        KVSPSAJobForecastLine.SetFilter("Starting Date", DateFilterWoStartingDate);
#pragma warning disable AL0432
        KVSPSAJobForecastLine.CalcSums(HISFCTotalCostWithOhLCY);
        exit(KVSPSAJobForecastLine.HISFCTotalCostWithOhLCY);
#pragma warning restore AL0432
    end;

    local procedure CalcForeCastSOP(EffortRange: Record HISEffortRange; var Quantity: Decimal; var UnitCost: Decimal; var TotalCost: Decimal)
    var
#pragma warning disable AL0432
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432
    begin
        Quantity := 0;
        UnitCost := 0;
        TotalCost := 0;
        if JobForecastHeader."No." = '' then
            exit;

        KVSPSAJobForecastLine.Reset();
        KVSPSAJobForecastLine.SetRange("Job Forecast No.", JobForecastHeader."No.");
#pragma warning disable AL0432
        KVSPSAJobForecastLine.SetRange("HISEffort Range Code", EffortRange.Code);
#pragma warning restore AL0432
        KVSPSAJobForecastLine.SetFilter("Starting Date", DateFilterWoStartingDate);
#pragma warning disable AL0432
        KVSPSAJobForecastLine.CalcSums("H EAC", HISFCTotalCostWithOhLCY);
#pragma warning restore AL0432
        Quantity := KVSPSAJobForecastLine."H EAC";
#pragma warning disable AL0432
        TotalCost := KVSPSAJobForecastLine.HISFCTotalCostWithOhLCY;
#pragma warning restore AL0432
        CalcPriceByQtyTotal(Quantity, TotalCost, UnitCost);
    end;

    local procedure CalcForeCastByEffortType(EffortType: Record HISEffortType; var Quantity: Decimal; var UnitCost: Decimal; var TotalCost: Decimal)
    var
        JobForecastDetailLine: Record HISJobForecastDetailLine;
    begin
        Quantity := 0;
        UnitCost := 0;
        TotalCost := 0;
        if JobForecastHeader."No." = '' then
            exit;

        JobForecastDetailLine.Reset();
        JobForecastDetailLine.SetRange("Job Forecast No.", JobForecastHeader."No.");
        JobForecastDetailLine.SetRange("Effort Type Code", EffortType.Code);
        JobForecastDetailLine.SetFilter("Starting Date", DateFilterWoStartingDate);
        JobForecastDetailLine.CalcSums("H EAC", FCTotalCostWithOhLCY);
        Quantity := JobForecastDetailLine."H EAC";
        TotalCost := JobForecastDetailLine.FCTotalCostWithOhLCY;
        CalcPriceByQtyTotal(Quantity, TotalCost, UnitCost);
    end;

    local procedure CalcPlannedCommitment(Job: Record Job) PlannedCommitRetVal: Decimal
    var
        EffortType: Record HISEffortType;
        KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line";
        PlannedAmount: Decimal;
    begin
        EffortType.Reset();
        EffortType.SetRange("Effort Source", EffortType."Effort Source"::External);
        if not EffortType.FindSet(false) then
            exit(0);

        repeat
            KVSPSAJobBudgetLine.Reset();
            KVSPSAJobBudgetLine.SetRange("Job No.", Job."No.");
            KVSPSAJobBudgetLine.SetRange(Active, true);
            KVSPSAJobBudgetLine.SetRange("HISEffort Type Code", EffortType.Code);
            KVSPSAJobBudgetLine.SetFilter("Starting Date", DateFilterWoStartingDate);
            KVSPSAJobBudgetLine.SetAutoCalcFields(HISBudgetTotalCostWithOhLCY, HISUsageTotalCostWithOhLCY, HISCommitmentWOHLvl2LCY);
            if KVSPSAJobBudgetLine.FindSet(false) then
                repeat
                    PlannedAmount :=
                       KVSPSAJobBudgetLine.HISBudgetTotalCostWithOhLCY - KVSPSAJobBudgetLine.HISUsageTotalCostWithOhLCY - KVSPSAJobBudgetLine.HISCommitmentWOHLvl2LCY;
                    if PlannedAmount > 0 then
                        PlannedCommitRetVal := PlannedCommitRetVal + PlannedAmount;
                until KVSPSAJobBudgetLine.Next() = 0;
        until EffortType.Next() = 0;
        exit(PlannedCommitRetVal);
    end;

    local procedure CalcBonusValuePlanLCY(Job: Record Job): Decimal
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
    begin
        if OutlineAgreementSetup."Work Package Accruals" = '' then
            exit(0);
        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("Job No.", Job."No.");
        KVSPSAJobPSPLine.SetRange(Active, true);
        KVSPSAJobPSPLine.SetRange("No.", OutlineAgreementSetup."Work Package Accruals");
        KVSPSAJobPSPLine.SetFilter("Starting Date", DateFilterWoStartingDate);
        KVSPSAJobPSPLine.CalcSums("Total Price (LCY)");
        exit(KVSPSAJobPSPLine."Total Price (LCY)");
    end;

    local procedure CalcBonusValueActualLCY(Job: Record Job): Decimal
    var
        HISJobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        if OutlineAgreementSetup."Work Package Accruals" = '' then
            exit(0);

        HISJobLedgerEntryAdd.Reset();
        HISJobLedgerEntryAdd.SetRange(JobNo, Job."No.");
        HISJobLedgerEntryAdd.SetRange(WorkPackageCode, OutlineAgreementSetup."Work Package Accruals");
        HISJobLedgerEntryAdd.SetFilter(PostingDate, DateFilter);
        HISJobLedgerEntryAdd.CalcSums(TotalCostWithOverheadLCY);
        exit(HISJobLedgerEntryAdd.TotalCostWithOverheadLCY);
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
        lCustLEntry: Record "Cust. Ledger Entry";
        SalesAmt: Decimal;
    begin
        lCustLEntry.SetRange("KVSPSAJob No.", pJobNo);
        lCustLEntry.SetAutoCalcFields("Amount (LCY)");
        if lCustLEntry.FindSet() then
            repeat
                SalesAmt += lCustLEntry."Amount (LCY)";
            until lCustLEntry.Next() = 0;
        exit(SalesAmt);
    end;

    local procedure GetValueFromJobEvaluationEntry(var Job: Record Job; GLIntegrationCodeFilter: Text): Decimal
    var
        KVSPSAJobEvaluationEntry: Record "KVSPSAJob Evaluation Entry";
        ActivationAmount: Decimal;
        i: Integer;
    begin
        if GLIntegrationCodeFilter = '' then
            exit(0);

        for i := 0 to 1 do begin
            KVSPSAJobEvaluationEntry.Reset();
            KVSPSAJobEvaluationEntry.SetRange("Job No.", Job."No.");
            KVSPSAJobEvaluationEntry.SetFilter("G/L Integration", GLIntegrationCodeFilter);
            KVSPSAJobEvaluationEntry.SetFilter("Posting Date", DateFilter);
            KVSPSAJobEvaluationEntry.SetRange("Evaluation Type", i);
            KVSPSAJobEvaluationEntry.CalcSums("Post. Evaluation Amount");
            if i = 0 then
                ActivationAmount := KVSPSAJobEvaluationEntry."Post. Evaluation Amount"
            else
                ActivationAmount := ActivationAmount - KVSPSAJobEvaluationEntry."Post. Evaluation Amount";
        end;
        exit(ActivationAmount);
    end;

    local procedure SetAddFilter()
    begin
        DateFilter := Job.GetFilter("Starting Date");
    end;

    local procedure CalcAccSchedule()
    var
        JobReportingSetup: Record HISJobReportingSetup;
        JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line";
        AccScheduleName: Record "KVSPSAJob Acc. Schedule Name";
        JobColumnLayout: Record "KVSPSAJob Column Layout";
        i: Integer;
        j: Integer;
    begin
        JobReportingSetup.Get();
        RowSK := 0;
        ColumnSK := 0;
        if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
            AccScheduleName.SetRange(Name, JobReportingSetup."Job Acc. Schedule Name")
        else
            AccScheduleName.SetRange(Name, JobReportingSetup."Alt. Job Acc. Schedule Name");
        if not AccScheduleName.FindFirst() then
            exit;
        //ERROR('No Job Account Schedule Name found');
        i := 1;
        j := 1;

        if oSort = oSort::Columnlayout then begin
            JobAccScheduleLine.SetRange("Schedule Name", AccScheduleName.Name);
            JobAccScheduleLine.SetFilter("Date Filter", Job.GetFilter("Posting Date Filter"));
            JobAccScheduleLine.SetRange("HISInclude in Project Control", true);
            JobAccScheduleLine.SetFilter("Job Filter", Job."No.");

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
                            // TODO new project
                            // ColumnValuesDisplayed[i, j] := AccSchedManagement.CalcCell(JobAccScheduleLine, JobColumnLayout, false);
                            if (JobAccScheduleLine."Row No." = JobReportingSetup."Row No. Prime Costs") and
                               (JobColumnLayout."Column No." = JobReportingSetup."Line No. Actual Value") then begin
                                RowSK := i;
                                ColumnSK := j;
                                ValueSK := ColumnValuesDisplayed[i, j] + OpenOrderValueLCY;
                            end;
                            if (JobAccScheduleLine."Row No." = JobReportingSetup."Row No. Invoiced") and
                               (JobColumnLayout."Column No." = JobReportingSetup."Line No. Actual Value") then
                                InvoicedValue := ColumnValuesDisplayed[i, j];
                            // dako--
                            //ColumnTextDisplayed[i,j] := JobAccScheduleLine.Description + ' ' + JobColumnLayout."Column Header";
                            if i = 10 then begin
                                j += 1;
                                i := 1;
                            end else
                                i += 1;
                        until JobColumnLayout.Next() = 0;
                until JobAccScheduleLine.Next() = 0;
        end else begin
            if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
                JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Job Column Layout Name")
            else
                JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Alt. Job Column Layout Name");

            JobColumnLayout.SetRange("HISInclude in Project Control", true);
            if not JobColumnLayout.FindFirst() then
                JobColumnLayout.SetRange("HISInclude in Project Control");
            if JobColumnLayout.FindSet(false) then
                repeat
                    JobAccScheduleLine.SetRange("Schedule Name", AccScheduleName.Name);
                    JobAccScheduleLine.SetFilter("Date Filter", Job.GetFilter("Posting Date Filter"));
                    JobAccScheduleLine.SetRange("HISInclude in Project Control", true);
                    JobAccScheduleLine.SetFilter("Job Filter", Job."No.");
                    if JobAccScheduleLine.FindSet(false) then
                        repeat
                            // TODO new project
                            //ColumnValuesDisplayed[i, j] := AccSchedManagement.CalcCell(JobAccScheduleLine, JobColumnLayout, false);
                            if (JobAccScheduleLine."Row No." = JobReportingSetup."Row No. Prime Costs") and
                               (JobColumnLayout."Column No." = JobReportingSetup."Line No. Actual Value") then begin
                                RowSK := i;
                                ColumnSK := j;
                                ValueSK := ColumnValuesDisplayed[i, j];
                            end;
                            if (JobAccScheduleLine."Row No." = JobReportingSetup."Row No. Invoiced") and
                               (JobColumnLayout."Column No." = JobReportingSetup."Line No. Actual Value") then
                                InvoicedValue := ColumnValuesDisplayed[i, j];
                            // dako--
                            //ColumnTextDisplayed[i,j] := JobAccScheduleLine.Description + ' ' + JobColumnLayout."Column Header";
                            if i = 10 then begin
                                j += 1;
                                i := 1;
                            end else
                                i += 1;
                        until JobAccScheduleLine.Next() = 0;
                until JobColumnLayout.Next() = 0;
        end;
        i_Global := i;
        j_Global := j;
    end;

    local procedure InsertHeadline()
    var
        JobReportingSetup: Record HISJobReportingSetup;
        GLInt: Record "KVSPSAG/L Integration Code";
        JobAccScheduleLine: Record "KVSPSAJob Acc. Schedule Line";
        AccScheduleName: Record "KVSPSAJob Acc. Schedule Name";
        JobColumnLayout: Record "KVSPSAJob Column Layout";
        NextColumn: Integer;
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
        JobReportingSetup.Get();
        if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
            AccScheduleName.SetRange(Name, JobReportingSetup."Job Acc. Schedule Name")
        else
            AccScheduleName.SetRange(Name, JobReportingSetup."Alt. Job Acc. Schedule Name");

        if not AccScheduleName.FindFirst() then
            exit;
        //ERROR('No Job Account Schedule Name found');

        if oSort = oSort::Columnlayout then begin
            JobAccScheduleLine.SetRange("Schedule Name", AccScheduleName.Name);
            JobAccScheduleLine.SetFilter("Date Filter", Job.GetFilter("Posting Date Filter"));
            JobAccScheduleLine.SetRange("HISInclude in Project Control", true);
            JobAccScheduleLine.SetFilter("Job Filter", Job."No.");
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
                            EnterCell(Row, NextColumn, JobAccScheduleLine.Description + ' ' + JobColumnLayout."Column Header", true, true, false, 1);
                            //NextColumn += 1;
                            NoOfColumns += 1;
                        until JobColumnLayout.Next() = 0;
                until JobAccScheduleLine.Next() = 0;
        end else begin
            if JobReportingSetup."Job Control Schedule Usage" = JobReportingSetup."Job Control Schedule Usage"::Standard then
                JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Job Column Layout Name")
            else
                JobColumnLayout.SetRange("Column Layout Name", JobReportingSetup."Alt. Job Column Layout Name");
            JobColumnLayout.SetRange("HISInclude in Project Control", true);
            if not JobColumnLayout.FindFirst() then
                JobColumnLayout.SetRange("HISInclude in Project Control");
            if JobColumnLayout.FindSet(false) then
                repeat
                    JobAccScheduleLine.SetRange("Schedule Name", AccScheduleName.Name);
                    JobAccScheduleLine.SetFilter("Date Filter", Job.GetFilter("Posting Date Filter"));
                    JobAccScheduleLine.SetRange("HISInclude in Project Control", true);
                    JobAccScheduleLine.SetFilter("Job Filter", Job."No.");
                    if JobAccScheduleLine.FindSet(false) then
                        repeat
                            EnterCell(Row, NextColumn, JobAccScheduleLine.Description + ' ' + JobColumnLayout."Column Header", true, true, false, 1);
                            //NextColumn += 1;
                            NoOfColumns += 1;
                        until JobAccScheduleLine.Next() = 0;
                until JobColumnLayout.Next() = 0;
        end;
        if bShowGLFields then begin
            GLInt.SetCurrentKey("HISJob Reporting Order");
            GLInt.SetRange("HISPrint in Job Reporting", true);
            if GLInt.FindSet() then
                repeat
                    EnterCell(Row, NextColumn, GLInt.Description, true, true, false, 1);
                    //NextColumn += 1;
                    NoOfColumns += 1;
                until GLInt.Next() = 0;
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
        ExcelBuffer.Init();
        ExcelBuffer.Validate("Row No.", RowNo);
        ExcelBuffer.Validate("Column No.", ColumnNo);
        ExcelBuffer."Cell Value as Text" := '';
        ExcelBuffer.Formula := CellValue; // is converted to formula later.
        ExcelBuffer.Bold := Bold;
        ExcelBuffer.Underline := UnderLine;
        ExcelBuffer.NumberFormat := NumberFormat;
        ExcelBuffer.Insert();
        ColumnNo += 1;
    end;

    local procedure GetxColID(pColumn: Integer) pXColID: Text[10]
    var
        c: Char;
        i: Integer;
        x: Integer;
        y: Integer;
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
        rPurchLine.CalcSums(HISOutstAmtWithOHLvl2LCY);
        exit(rPurchLine.HISOutstAmtWithOHLvl2LCY);
    end;

    local procedure EnterCell2(RowNo: Integer; ColumnNo: Integer; CellValue: Text[250]; Bold: Boolean; Itallic: Boolean; UnderLine: Boolean; CellType: Option Number,Text,Date,Time)
    begin
        ExcelBuffer.Init();
        ExcelBuffer.Validate("Row No.", RowNo);
        ExcelBuffer.Validate("Column No.", ColumnNo);
        ExcelBuffer."Cell Value as Text" := CellValue;
        ExcelBuffer.Formula := '';
        ExcelBuffer.Bold := Bold;
        ExcelBuffer.Underline := UnderLine;
        ExcelBuffer.Italic := Itallic;
        if CellType = CellType::Number then
            ExcelBuffer.NumberFormat := tNumFormat;
        ExcelBuffer."Cell Type" := CellType;
        ExcelBuffer.Insert();
    end;

    local procedure SetGLIntegration(pJobNo: Code[20])
    var
        Job: Record Job;
        GLIntegration: Record "KVSPSAG/L Integration Code";
        i: Integer;
        j: Integer;
    begin
        if not bShowGLFields then
            exit;
        if not Job.Get(pJobNo) then
            exit;
        i := i_Global;
        j := j_Global;

        GLIntegration.SetCurrentKey("HISJob Reporting Order");
        GLIntegration.SetRange("HISPrint in Job Reporting", true);
        if GLIntegration.FindSet() then
            repeat
                ColumnValuesDisplayed[i, j] := GetValueFromJobEvaluationEntry(Job, GLIntegration.Code);
                //ColumnTextDisplayed[i,j] := GLIntegration.Description;
                if i = 10 then begin
                    j += 1;
                    i := 1;
                end else
                    i += 1;
            until GLIntegration.Next() = 0;
    end;
}