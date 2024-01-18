report 50610 "HISJob Reporting"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-18  stw     51           created
    //                         75           Bonus Management
    //                         89           Job Evaluation Values
    //                         94           Show Actual/Plan-Costs with Total incl. Overhead!
    //                         96           Commitment Field from Budget Line instead of new Calculation
    //                         97           Show Start/EndDate, DateFilter
    //                         96           Change Commitment Calc. to lvl 2 fields
    //                         144          include Advance
    //                         145          Ordervalue incl. Addendum
    //                         51           Filter PSP on Budget Values
    //                         181          Add Travel Costs
    //                         263          Extended Slim-Variant
    //                         295          Add "Closing Invoice Created" to filter Fields
    //                         517          Calculate Difference, if needed
    //                         538          Rem Budget Filter
    //                         539          New Function: CheckJobResultFilters
    //                                      - MinJobResultFullCostFilter
    //                                      - MaxJobResultFullCostFilter
    //                         747          Print Job Evaluation Data by Setup (more flexible)
    //                         785          Feature for Alternative Job Acc Schedule implemented
    //                         1359         New Procedure SetOptions
    //                         1350         Internal Accounting-Values
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS078  2020-05-07  DAKO    MAIL         Layout - Expression for SUM - Fields in Slim Modus modified
    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/JobReporting.rdlc';

    Caption = 'Job Reporting';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem(Job; Job)
        {
            CalcFields = "Purch. Liability w. OH.L2(LCY)";
            RequestFilterFields = "No.", "Closing Invoice created", "Starting Date", "Job Type", "Person Responsible", "Bill-to Customer No.";
            column(GroupPageBreak; GroupPageBreak)
            {
            }
            column(CompanyName; CompanyName)
            {
            }
            column(DateFilter; UserDateFilter)
            {
            }
            column(IsBigReport; ReportingType = ReportingType::Extended)
            {
            }
            column(No_Job; "No.")
            {
            }
            column(Desc_Job; Description)
            {
            }
            column(SellToName_Job; "Sell-to Name")
            {
            }
            column(StartDate_Job; "Starting Date")
            {
            }
            column(EndDate_Job; "Ending Date")
            {
            }
            column(OutLineAgreementNo_Job; "Outline Agreement No.")
            {
            }
            column(ResponsibleName_Job; "Responsible Name")
            {
            }
            column(ShiptoContact_Job; "Ship-to Contact")
            {
            }
            column(IndivField1Caption_Job; "Individual Field Caption 1")
            {
            }
            column(IndivField2Caption_Job; "Individual Field Caption 2")
            {
            }
            column(IndivField3Caption_Job; "Individual Field Caption 3")
            {
            }
            column(IndivField4Caption_Job; "Individual Field Caption 4")
            {
            }
            column(IndivField5Caption_Job; "Individual Field Caption 5")
            {
            }
            column(IndivField6Caption_Job; "Individual Field Caption 6")
            {
            }
            column(IndivField1Value_Job; "Individual Field Value 1")
            {
            }
            column(IndivField2Value_Job; "Individual Field Value 2")
            {
            }
            column(IndivField3Value_Job; "Individual Field Value 3")
            {
            }
            column(IndivField4Value_Job; "Individual Field Value 4")
            {
            }
            column(IndivField5Value_Job; "Individual Field Value 5")
            {
            }
            column(IndivField6Value_Job; "Individual Field Value 6")
            {
            }
            column(QuoteValueLCY_Job; "Quote Value (LCY)")
            {
                DecimalPlaces = 0 : 0;
            }
            column(OrderValueLCY_Job; OrderValueLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(AddendumValueLCY_Job; AddendumValueLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ForecastTxt_Job; ForeCastTxt)
            {
            }
            column(PlanOrderValue_JobStat; PlanOrderValueLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(PlanCosts_JobStat; PlanCostsLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(PlanResult_JobStat; PlanResultLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(PlanResultPerc_JobStat; PlanResultPerc)
            {
                DecimalPlaces = 1 : 1;
            }
            column(PlanBonusValue_JobStat; PlanBonusValueLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ActualOrderValue_JobStat; ActualOrderValueLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ActualCosts_JobStat; ActualCostsLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ActualResult_JobStat; ActualResultLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ActualResultPerc_JobStat; ActualResultPerc)
            {
                DecimalPlaces = 1 : 1;
            }
            column(ActualBonusValue_JobStat; ActualBonusValueLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ForecastOrderValue_JobStat; ForecastOrderValueLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ForecastCosts_JobStat; ForecastCostsLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ForecastResult_JobStat; ForecastResultLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ForecastResultPerc_JobStat; ForecastResultPerc)
            {
                DecimalPlaces = 1 : 1;
            }
            column(Commitment_JobStat; Commitment)
            {
                AutoFormatExpression = '';
                AutoFormatType = 1;
            }
            column(PlannedCommitment_JobStat; PlannedCommitment)
            {
                AutoFormatExpression = '';
                AutoFormatType = 1;
            }
            column(MaxRemBudgetFilter; MaxRemBudgetFilter)
            {
            }
            column(MinRemBudgetFilter; MinRemBudgetFilter)
            {
            }
            column(ReportIsSlim; ReportingType = ReportingType::Slim)
            {
            }
            column(ShowIntAcc; ShowIntAcc)
            {
            }
            column(ActualIntAccCredit; IntAccCreditActual)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ActualIntAccDebit; IntAccDebitActual)
            {
                DecimalPlaces = 0 : 0;
            }
            column(PlanIntAccCredit; IntAccCreditPlan)
            {
                DecimalPlaces = 0 : 0;
            }
            column(PlanIntAccDebit; IntAccDebitPlan)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ForecastIntAccCredit; IntAccCreditForecast)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ForecastIntAccDebit; IntAccDebitForecast)
            {
                DecimalPlaces = 0 : 0;
            }
            dataitem(EffortRangeBuffer; "Job Reporting Buffer")
            {
                DataItemTableView = SORTING(Type, Sequence);
                UseTemporary = true;
                column(Description_SoP; Description)
                {
                }
                column(PlanQty_SoP; "Plan Qty.")
                {
                }
                column(PlanUnitPriceLCY_SoP; "Plan Unit Cost (LCY)")
                {
                }
                column(PlanTotalPriceLCY_SoP; "Plan Total Cost (LCY)")
                {
                }
                column(ActualQty_SoP; "Actual Qty.")
                {
                }
                column(ActualUnitPriceLCY_SoP; "Actual Unit Cost (LCY)")
                {
                }
                column(ActualTotalPriceLCY_SoP; "Actual Total Cost (LCY)")
                {
                }
                column(ForecastQty_SoP; "Forecast Qty.")
                {
                }
                column(ForecastUnitPriceLCY_SoP; "Forecast Unit Cost (LCY)")
                {
                }
                column(ForecastTotalPriceLCY_SoP; "Forecast Total Cost (LCY)")
                {
                }
                column(EntryNo_SoP; "Entry No.")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    TestField(Type, Type::"Section Of Performance");
                end;
            }
            dataitem(EffortTypeInternalBuffer; "Job Reporting Buffer")
            {
                DataItemTableView = SORTING(Type, Sequence);
                UseTemporary = true;
                column(Description_IntEff; Description)
                {
                }
                column(PlanQty_IntEff; "Plan Qty.")
                {
                }
                column(PlanUnitPriceLCY_IntEff; "Plan Unit Cost (LCY)")
                {
                }
                column(PlanTotalPriceLCY_IntEff; "Plan Total Cost (LCY)")
                {
                }
                column(ActualQty_IntEff; "Actual Qty.")
                {
                }
                column(ActualUnitPriceLCY_IntEff; "Actual Unit Cost (LCY)")
                {
                }
                column(ActualTotalPriceLCY_IntEff; "Actual Total Cost (LCY)")
                {
                }
                column(ForecastQty_IntEff; "Forecast Qty.")
                {
                }
                column(ForecastUnitPriceLCY_IntEff; "Forecast Unit Cost (LCY)")
                {
                }
                column(ForecastTotalPriceLCY_IntEff; "Forecast Total Cost (LCY)")
                {
                }
                column(EntryNo_IntEff; "Entry No.")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    TestField(Type, Type::"In House Effort");
                end;
            }
            dataitem(EffortTypeExternalBuffer; "Job Reporting Buffer")
            {
                DataItemTableView = SORTING(Type, Sequence);
                UseTemporary = true;
                column(Description_ExtEff; Description)
                {
                }
                column(ForeignPlanLCY_ExtEff; "Plan Total Cost (LCY)")
                {
                }
                column(ForeignActualLCY_ExtEff; "Actual Total Cost (LCY)")
                {
                }
                column(ForecastLCY_ExtEff; "Forecast Total Cost (LCY)")
                {
                }
                column(EntryNo_ExtEff; "Entry No.")
                {
                }
                column(DifferenceLCY_ExtEff; "Difference (LCY)")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    TestField(Type, Type::"External Effort");
                end;
            }
            dataitem(EffortTypeTravelCostBuffer; "Job Reporting Buffer")
            {
                DataItemTableView = SORTING(Type, Sequence);
                UseTemporary = true;
                column(Description_TravCost; Description)
                {
                }
                column(PlanQty_TravCost; "Plan Qty.")
                {
                }
                column(PlanUnitPriceLCY_TravCost; "Plan Unit Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(PlanTotalPriceLCY_TravCost; "Plan Total Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(ActualQty_TravCost; "Actual Qty.")
                {
                }
                column(ActualUnitPriceLCY_TravCost; "Actual Unit Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(ActualTotalPriceLCY_TravCost; "Actual Total Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(ForecastQty_TravCost; "Forecast Qty.")
                {
                }
                column(ForecastUnitPriceLCY_TravCost; "Forecast Unit Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(ForecastTotalPriceLCY_TravCost; "Forecast Total Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(EntryNo_TravCost; "Entry No.")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    TestField(Type, Type::"Travel Costs");
                end;
            }
            dataitem("Purchase Header"; "Purchase Header")
            {
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING("No.", "Document Type") WHERE("Document Type" = CONST(Order));
                column(DocNo_PH; "No.")
                {
                }
                column(VendorNo_PH; "Buy-from Vendor No.")
                {
                }
                column(VendorName_PH; "Buy-from Vendor Name")
                {
                }
                column(OrderDate_PH; "Order Date")
                {
                }
                column(ShortcutDimension1Code_PH; "Shortcut Dimension 1 Code")
                {
                }
                column(Amt_PH; Amount)
                {
                }
                column(OutStAmtexVATLCY_PH; "Outst. Amt. (LCY)")
                {
                }
                column(OutstAmtwOHLvl2LCY_PurchaseHeader; "Outst. Amt. w. OH Lvl 2 (LCY)")
                {
                }
            }
            dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
            {
                CalcFields = "Amount (LCY)", "Remaining Amt. (LCY)";
                DataItemLink = "Job No." = FIELD("No.");
                DataItemTableView = SORTING("Job No.", "Posting Date", Advance, "Document Type") WHERE(Open = CONST(true));
                column(InvStatusCap_CLE; InvStatusCap)
                {
                }
                column(DocNo_CLE; "Document No.")
                {
                    IncludeCaption = true;
                }
                column(DocDate_CLE; "Document Date")
                {
                    IncludeCaption = true;
                }
                column(AmountLCY_CLE; "Amount (LCY)")
                {
                    IncludeCaption = true;
                }
                column(DueDate_CLE; "Due Date")
                {
                    IncludeCaption = true;
                }
                column(ClosedbyAmount_CLE; LastClosingAmount)
                {
                    AutoFormatExpression = '';
                    AutoFormatType = 1;
                }
                column(ClosedatDate_CLE; LastClosingDate)
                {
                }
                column(RemainingAmtLCY_CLE; "Remaining Amt. (LCY)")
                {
                    IncludeCaption = true;
                }
                column(LastIssuedReminderLevel_CLE; "Last Issued Reminder Level")
                {
                    IncludeCaption = true;
                }
                column(EntryNo_CLE; "Entry No.")
                {
                }

                trigger OnAfterGetRecord()
                var
                    DetailedCustLedgEntryLoc: Record "Detailed Cust. Ledg. Entry";
                begin
                    LastClosingAmount := 0;
                    LastClosingDate := 0D;

                    if "Amount (LCY)" <> "Remaining Amt. (LCY)" then begin
                        DetailedCustLedgEntryLoc.Reset;
                        DetailedCustLedgEntryLoc.SetCurrentKey("Cust. Ledger Entry No.", "Posting Date");
                        DetailedCustLedgEntryLoc.SetRange("Entry Type", DetailedCustLedgEntryLoc."Entry Type"::Application);
                        if DetailedCustLedgEntryLoc.FindLast then begin
                            LastClosingAmount := DetailedCustLedgEntryLoc."Amount (LCY)";
                            LastClosingDate := DetailedCustLedgEntryLoc."Posting Date";
                        end;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    SetFilter("Posting Date", DateFilter);
                    if ReportingType = ReportingType::Slim then begin
                        CurrReport.Break;
                    end;
                end;
            }
            dataitem(AccScheduleName; "Job Acc. Schedule Name")
            {
                DataItemTableView = SORTING(Name);
                column(AccScheduleName_Name; Name)
                {
                }
                dataitem("Job Acc. Schedule Line"; "Job Acc. Schedule Line")
                {
                    DataItemLink = "Schedule Name" = FIELD(Name);
                    DataItemLinkReference = AccScheduleName;
                    DataItemTableView = SORTING("Schedule Name", "Line No.");
                    PrintOnlyIfDetail = true;
                    column(NextPageGroupNo; NextPageGroupNo)
                    {
                        OptionCaption = 'None,Division by Zero,Period Error,Both';
                    }
                    column(Descr_JASL; Description)
                    {
                    }
                    column(LineNo_JASL; "Line No.")
                    {
                    }
                    column(Bold_JASL; Bold_control)
                    {
                    }
                    column(Italic_JASL; Italic_control)
                    {
                    }
                    column(Underline_JASL; Underline_control)
                    {
                    }
                    column(DoubleUnderline_JASL; DoubleUnderline_control)
                    {
                    }
                    column(LineShadowed_JASL; LineShadowed)
                    {
                    }
                    dataitem("Job Column Layout"; "Job Column Layout")
                    {
                        DataItemTableView = SORTING("Column Layout Name", "Line No.");
                        column(ColumnNo_JCL; "Column No.")
                        {
                        }
                        column(Header_JCL; Header)
                        {
                        }
                        column(RoundingHeader_JCL; RoundingHeader)
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText_JCL; ColumnValuesAsText)
                        {
                            AutoCalcField = false;
                        }
                        column(LineSkipped_JCL; LineSkipped)
                        {
                        }
                        column(LineNo_JCL; "Line No.")
                        {
                        }

                        trigger OnAfterGetRecord()
                        begin
                            if Show = Show::Never then begin
                                CurrReport.Skip;
                            end;

                            Header := "Column Header";
                            RoundingHeader := '';

                            if "Rounding Factor" in ["Rounding Factor"::"1000", "Rounding Factor"::"1000000"] then begin
                                case "Rounding Factor" of
                                    "Rounding Factor"::"1000":
                                        RoundingHeader := ThousandsTxt;
                                    "Rounding Factor"::"1000000":
                                        RoundingHeader := MillionsTxt;
                                end;
                            end;

                            ColumnValuesAsText := '';

                            ColumnValuesDisplayed := AccSchedManagement.CalcCell("Job Acc. Schedule Line", "Job Column Layout", false);
                            if AccSchedManagement.GetDivisionError then begin
                                if ShowError in [ShowError::"Division by Zero", ShowError::Both] then begin
                                    ColumnValuesAsText := ERRORTxt;
                                end;
                            end else begin
                                if AccSchedManagement.GetPeriodError then begin
                                    if ShowError in [ShowError::"Period Error", ShowError::Both] then begin
                                        ColumnValuesAsText := NotAvailableTxt;
                                    end;
                                end else begin
                                    ColumnValuesAsText :=
                                      AccSchedManagement.FormatCellAsText("Job Column Layout", ColumnValuesDisplayed);

                                    if "Job Acc. Schedule Line"."Totaling Type" = "Job Acc. Schedule Line"."Totaling Type"::Formula then begin
                                        case "Job Acc. Schedule Line".Show of
                                            "Job Acc. Schedule Line".Show::"When Positive Balance":
                                                begin
                                                    if ColumnValuesDisplayed < 0 then begin
                                                        ColumnValuesAsText := '';
                                                    end;
                                                end;
                                            "Job Acc. Schedule Line".Show::"When Negative Balance":
                                                begin
                                                    if ColumnValuesDisplayed > 0 then begin
                                                        ColumnValuesAsText := '';
                                                    end;
                                                end;
                                            "Job Acc. Schedule Line".Show::"If Any Column Not Zero":
                                                begin
                                                    if ColumnValuesDisplayed = 0 then begin
                                                        ColumnValuesAsText := '';
                                                    end;
                                                end;
                                        end;
                                    end;
                                end;
                            end;
                            if (ColumnValuesAsText <> '') or
                               ("Job Acc. Schedule Line".Show = "Job Acc. Schedule Line".Show::Yes)
                            then begin
                                LineSkipped := false;
                            end;
                        end;

                        trigger OnPostDataItem()
                        begin
                            if LineSkipped then begin
                                LineShadowed := not LineShadowed;
                            end;
                        end;

                        trigger OnPreDataItem()
                        begin
                            SetRange("Column Layout Name", JobReportingSetup."Job Column Layout Name");

                            LineSkipped := true;
                        end;
                    }

                    trigger OnAfterGetRecord()
                    begin
                        if (Show = Show::No) or
                           not ShowLine(Bold, Italic)
                        then begin
                            CurrReport.Skip;
                        end;

                        Bold_control := Bold;
                        Italic_control := Italic;
                        Underline_control := Underline;
                        DoubleUnderline_control := "Double Underline";
                        PageGroupNo := NextPageGroupNo;
                        if "New Page" then begin
                            NextPageGroupNo := PageGroupNo + 1;
                        end;

                        if "Row No." <> '' then begin
                            LineShadowed := not LineShadowed;
                        end else begin
                            LineShadowed := false;
                        end;
                    end;

                    trigger OnPreDataItem()
                    begin
                        PageGroupNo := NextPageGroupNo;

                        SetFilter("Date Filter", Job.GetFilter("Posting Date Filter"));
                        SetFilter("Dimension 1 Filter", Dim1Filter);
                        SetFilter("Dimension 2 Filter", Dim2Filter);
                        SetFilter("Dimension 3 Filter", Dim3Filter);
                        SetFilter("Dimension 4 Filter", Dim4Filter);
                        SetFilter("Job Filter", Job."No.");
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    CurrReport.PageNo := 1;
                    GLSetup.Get;
                    if "Analysis View Name" <> '' then begin
                        AnalysisView.Get("Analysis View Name");
                    end else begin
                        AnalysisView.Init;
                        AnalysisView."Dimension 1 Code" := GLSetup."Global Dimension 1 Code";
                        AnalysisView."Dimension 2 Code" := GLSetup."Global Dimension 2 Code";
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    if ReportingType = ReportingType::Slim then begin
                        CurrReport.Break;
                    end;
                    SetRange(Name, JobReportingSetup."Job Acc. Schedule Name");
                    PageGroupNo := 1;
                    NextPageGroupNo := 1;
                    ShowError := ShowError::None;
                end;
            }
            dataitem(GLIntegrationCodes; "G/L Integration Code")
            {
                DataItemTableView = SORTING("Job Reporting Order") WHERE("Print in Job Reporting" = CONST(true));
                column(Code_GLInt; Code)
                {
                }
                column(Description_GLInt; "Text for Job Reporting")
                {
                }
                column(GLValue_GLInt; GLIntegrationValue)
                {
                }

                trigger OnAfterGetRecord()
                begin
                    GLIntegrationValue := GetValueFromJobEvaluationEntry(Job, Code);

                    if "Text for Job Reporting" = '' then begin
                        "Text for Job Reporting" := Description;
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    if ReportingType = ReportingType::Slim then begin
                        CurrReport.Break;
                    end;
                end;
            }

            trigger OnAfterGetRecord()
            var
                PSAJobPSPHeaderLoc: Record "PSA Job PSP-Header";
            begin
                EntryNo := 1;

                if UpdateJobAccEntries then begin
                    PSAJobPSPHeaderLoc.SetRange("Job No.", Job."No.");
                    PSAJobPSPHeaderLoc.SetRange(Active, true);
                    REPORT.RunModal(REPORT::"Update Job Account Entries", false, false, PSAJobPSPHeaderLoc);
                end;

                EffortRangeBuffer.DeleteAll(false);
                EffortTypeInternalBuffer.DeleteAll(false);
                EffortTypeExternalBuffer.DeleteAll(false);
                EffortTypeTravelCostBuffer.DeleteAll(false);

                // Auftragseingang
                OrderValueLCY := JobStatisticMgt.CalcOrderValueLCY(Job, 0 /*Base*/, DateFilter);
                AddendumValueLCY := JobStatisticMgt.CalcOrderValueLCY(Job, 1/*Addendum*/, DateFilter);

                // Kenngrößen
                // - Plan
                PlanOrderValueLCY := OrderValueLCY + AddendumValueLCY;
                PlanBonusValueLCY := CalcBonusValuePlanLCY(Job);
                PlanCostsLCY := -CalcPlanCosts(Job);
                CalcResult(PlanOrderValueLCY, PlanCostsLCY, PlanResultLCY, PlanResultPerc);

                // - Ist
                ActualOrderValueLCY := -JobStatisticMgt.CalcActualOrderValue(Job, DateFilter, true);
                ActualBonusValueLCY := -CalcBonusValueActualLCY(Job);
                ActualCostsLCY := -CalcActualCosts(Job);
                CalcResult(ActualOrderValueLCY, ActualCostsLCY, ActualResultLCY, ActualResultPerc);

                GetReportingType;

                // - Forecast
                if GetJobForecast(Job) then begin
                    ForecastOrderValueLCY := CalcForecastOrderValue;
                    ForecastCostsLCY := -CalcForecastCosts;
                    CalcResult(ForecastOrderValueLCY, ForecastCostsLCY, ForecastResultLCY, ForecastResultPerc);
                    ForeCastTxt := StrSubstNo(PreviewTxt, JobForecastHeader."Release Date");
                end else begin
                    ForecastCostsLCY := 0;
                    ForecastOrderValueLCY := 0;
                    ForecastResultLCY := 0;
                    ForecastResultPerc := '';
                    ForeCastTxt := NoPreviewTxt;
                end;

                CalcInternalAccountingValues("No.");

                CreateSoPBuffer(Job);
                CreateEffortBuffers(Job);
                Commitment := -"Purch. Liability w. OH.L2(LCY)";
                PlannedCommitment := CalcPlannedCommitment(Job);

                case JobReportingSetup."Reporting Type" of
                    JobReportingSetup."Reporting Type"::Extended:
                        begin
                            GroupPageBreak := GroupPageBreak + 1;
                            CheckJobResultFilters;
                        end;
                    JobReportingSetup."Reporting Type"::"By Amount":
                        begin
                            if LastReportingType = LastReportingType::Extended then begin
                                GroupPageBreak := GroupPageBreak + 1;
                                CheckJobResultFilters;
                            end;
                            LastReportingType := ReportingType;
                        end;
                end;

            end;

            trigger OnPreDataItem()
            begin
                SetFilter("Posting Date Filter", DateFilter);
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Optionen)
                {
                    Caption = 'Options';
                    field(ReportingTypeChoice; ReportingTypeChoice)
                    {
                        Caption = 'Manual Choice of Reporting Type';
                        OptionCaption = 'From Setup,Slim,Extended,By Order Value';
                    }
                    field(ReportingTypeAmtChoice; ReportingTypeAmtChoice)
                    {
                        AutoFormatExpression = '';
                        AutoFormatType = 1;
                        Caption = 'Order Value (LCY) for Extended Reporting';
                        ToolTip = 'This Value will only be respected, if the reporting type "By Order Value" is chosen.';
                    }
                    field(UpdateJobAccEntries; UpdateJobAccEntries)
                    {
                        Caption = 'Update Job Account Entries';
                    }
                    group(Projektkontenschema)
                    {
                        Caption = 'Job Account Schedule';
                        field(DateFilter; DateFilter)
                        {
                            Caption = 'Date Filter';
                            ShowMandatory = true;

                            trigger OnValidate()
                            var
                                TextManagementLoc: Codeunit TextManagement;
                            begin
                                TextManagementLoc.MakeDateFilter(DateFilter);
                            end;
                        }
                        field(ShowError; ShowError)
                        {
                            Caption = 'Show Error';
                            OptionCaption = 'None,Division by Zero,Period Error,Both';
                        }
                        field(UseAlternativeLayout; UseAlternativeLayout)
                        {
                            Caption = 'Use Alternative Job Account Schedule';
                            Visible = AltLayoutVisible;

                            trigger OnValidate()
                            begin
                                FillJobAccInfo;
                            end;
                        }
                        field(JobAccScheduleName; JobAccScheduleName)
                        {
                            Caption = 'Account Schedule Name';
                            Editable = false;
                            Visible = AltLayoutVisible;
                        }
                        field(JobColumnLayoutName; JobColumnLayoutName)
                        {
                            Caption = 'Column Layout Name';
                            Editable = false;
                            Visible = AltLayoutVisible;
                        }
                    }
                    group("Abgespeckte Projektauswertung")
                    {
                        Caption = 'Slim Job Reporting';
                        field(MinRemBudgetFilter; MinRemBudgetFilter)
                        {
                            BlankZero = true;
                            Caption = 'Min. Remaining Budget';
                        }
                        field(MaxRemBudgetFilter; MaxRemBudgetFilter)
                        {
                            BlankZero = true;
                            Caption = 'Max. Remaining Budget';
                        }
                    }
                    group("Erweiterte Projektauswertung")
                    {
                        Caption = 'Extended Job Reporting';
                        field(MinJobResultFullCostFilter; MinJobResultFullCostFilter)
                        {
                            BlankZero = true;
                            Caption = 'Min. Job Result to Full Cost';
                        }
                        field(MaxJobResultFullCostFilter; MaxJobResultFullCostFilter)
                        {
                            BlankZero = true;
                            Caption = 'Max. Job Result to Full Cost';
                        }
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            ReportingTypeChoice := ReportingTypeChoice::FromSetup;
            ReportingTypeAmtChoice := JobReportingSetup."Order Value (LCY) f. Ext.";

            AltLayoutVisible := JobReportingSetup."Alt. Job Column Layout Name" <> '';
            if not AltLayoutVisible then begin
                UseAlternativeLayout := false;
            end;

            FillJobAccInfo;
        end;
    }

    labels
    {
        ReportCaptionLbl = 'Job Reporting';
        PageCaptionLbl = 'Page';
        JobDataLbl = 'Job Data';
        JobNoLbl = 'Job Number:';
        JobNameLbl = 'Job Name:';
        CustomerDataLbl = 'Customer data:';
        ResponsibleLbl = 'Job Responsible:';
        ShipToContactLbl = 'Contact Customer:';
        CustNameLbl = 'Company:';
        OutlineAgreementNoLbl = 'Outline Agreement No.:';
        TotalOrderValueLbl = 'Total Order Value';
        StatisticLbl = 'Statistics';
        PlanLbl = 'Plan';
        ActualLbl = 'Actual';
        DiffLbl = 'Difference';
        QuoteValueLbl = 'Quote Value:';
        OrderValueLbl = 'Order Value:';
        OrderValueWithAddendumLbl = 'Order Value (incl. Addenda):';
        OrderValuePlanLbl = 'Order Value (Plan)';
        BonusValueLbl = 'Bonus Accrual:';
        RealAddLbl = 'Realized Addenda:';
        CostsLbl = 'Costs:';
        ResultLbl = 'Result:';
        MarginLbl = 'Job Margin:';
        SectionsOfPerformanceLbl = 'Performance Sections / Types';
        DepartmentLbl = 'Department';
        QtyLbl = 'Quantity';
        UnitCostLbl = 'Cost incl. OH vl2';
        TotalCostLbl = 'Total Cost incl. Overhead';
        TotalLbl = 'Total';
        InternalEffortLbl = 'Internal Effort';
        InternalEffortEmployeeLbl = 'Internal Effort Employees';
        InternalEffortHoursLbl = 'Internal Effort Hours';
        RessourceLbl = 'Ressources';
        HoursLbl = 'Hrs.';
        ExternalEffortLbl = 'External Effort';
        TravelCostLbl = 'Travel Costs';
        ForecastLbl = 'Forecast';
        PurchCommitmentCapLbl = 'Purchase Commitment';
        PurchCommitmentLbl = 'Purchase Commitment:';
        PlannedPurchasesLbl = 'Planned Purchases:';
        TotalEffortLbl = 'Total Effort';
        SumTotalEffortLbl = 'Sum Total Effort';
        SumTotalEffortInclCommitmentLbl = 'Sum Total Effort incl. int. Posting incl. Purchase Commitment (Actual)';
        PaymentReceiptLbl = 'Payment Receipt';
        AmountLbl = 'Amount';
        DateLbl = 'Date';
        EvaluationStatusLbl = 'Evaluation status';
        DescriptionLbl = 'Description';
        OpenPurchOrdersLbl = 'Open Purchase Orders';
        DocumentNoLbl = 'Document No.';
        OrderDateLbl = 'Order Date';
        VendorNoLbl = 'Vendor No.';
        VendorNameLbl = 'Vendor Name';
        ShortcutDimLbl = 'Cost Center';
        JobNoOrdLbl = 'Job No.';
        AmountOrderLbl = 'Amount';
        InvoicedLbl = 'Invoiced';
        RemAmtLbl = 'Remaining Amount';
        JobEvalValCorLbl = 'Value Corrections';
        JobEvalTDALbl = 'TDA (Winningoutposting)';
        JobEvalValueInProgressLbl = 'Value In Progress';
        JobDateLbl = 'Job Life Span';
        AddOverHeadLbl = 'Plus Overheads';
        OpenOrderLvl2Lbl = 'Open Order (Cost Price)';
        RemBudgetLbl = 'Max. available remaining budget';
        OrderValBonusLbl = 'Order Value (Plan) incl. Bonus Value (Plan)';
        InternalAccDebitLbl = 'Internal Accounting Debit';
        InternalAccCreditLbl = 'Internal Accounting Credit';
    }

    trigger OnInitReport()
    begin
        JobReportingSetup.Get;
    end;

    trigger OnPreReport()
    var
        GLSetupLoc: Record "General Ledger Setup";
    begin
        if JobReportingSetup."Reporting Type" <> JobReportingSetup."Reporting Type"::Slim then begin
            if not UseAlternativeLayout then begin
                JobReportingSetup.TestField("Job Acc. Schedule Name");
                JobReportingSetup.TestField("Job Column Layout Name");
            end else begin
                JobReportingSetup.TestField("Alt. Job Acc. Schedule Name");
                JobReportingSetup.TestField("Alt. Job Column Layout Name");
            end;
        end;
        GLSetupLoc.Get;
        GLSetupLoc.TestField("LCY Code");
        OutlineAgreementSetup.Get;

        InvStatusCap := StrSubstNo(InvoicingStatusTxt, GLSetupLoc."LCY Code");

        MakeDateFilter;

        OverwriteSetupWithChoices;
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
        UserDateFilter: Text;
        DateFilterWoStartingDate: Text;
        EntryNo: Integer;
        ReportingTypeChoice: Option FromSetup,Slim,Extended,ByAmount;
        ReportingType: Option Slim,Extended;
        LastReportingType: Option Slim,Extended;
        ReportingTypeAmtChoice: Decimal;
        OrderValueLCY: Decimal;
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
        PreviewTxt: Label 'Forecast %1';
        NoPreviewTxt: Label 'No Forecast';
        Commitment: Decimal;
        PlannedCommitment: Decimal;
        ForeCastTxt: Text;
        LastClosingDate: Date;
        LastClosingAmount: Decimal;
        InvoicingStatusTxt: Label 'Invoicing Status (%1)';
        InvStatusCap: Text;
        ValuePercTxt: Label '%1%';
        ShowError: Option "None","Division by Zero","Period Error",Both;
        Dim1Filter: Text;
        Dim2Filter: Text;
        Dim3Filter: Text;
        Dim4Filter: Text;
        ColumnValuesDisplayed: Decimal;
        ColumnValuesAsText: Text[30];
        Header: Text[30];
        RoundingHeader: Text[30];
        Bold_control: Boolean;
        Italic_control: Boolean;
        Underline_control: Boolean;
        DoubleUnderline_control: Boolean;
        PageGroupNo: Integer;
        NextPageGroupNo: Integer;
        LineShadowed: Boolean;
        LineSkipped: Boolean;
        ThousandsTxt: Label '(Thousands)';
        MillionsTxt: Label '(Millions)';
        ERRORTxt: Label '* ERROR *';
        NotAvailableTxt: Label 'Not Available';
        UpdateJobAccEntries: Boolean;
        GLIntegrationValue: Decimal;
        GroupPageBreak: Integer;
        MaxRemBudgetFilter: Decimal;
        MinRemBudgetFilter: Decimal;
        ReportIsSlim: Boolean;
        MinJobResultFullCostFilter: Decimal;
        MaxJobResultFullCostFilter: Decimal;
        UseAlternativeLayout: Boolean;
        [InDataSet]
        AltLayoutVisible: Boolean;
        JobColumnLayoutName: Code[10];
        JobAccScheduleName: Code[10];
        ShowIntAcc: Boolean;
        IntAccCreditActual: Decimal;
        IntAccDebitActual: Decimal;
        IntAccCreditPlan: Decimal;
        IntAccDebitPlan: Decimal;
        IntAccCreditForecast: Decimal;
        IntAccDebitForecast: Decimal;

    [Scope('Internal')]
    procedure SetOptions(DateFilterPar: Text; ReportingTypeChoicePar: Option FromSetup,Slim,Extended,ByAmount; ReportingTypeAmtChoicePar: Decimal; ShowErrorPar: Option "None","Division by Zero","Period Error",Both; UpdateJobAccEntriesPar: Boolean; MaxRemBudgetFilterPar: Decimal; MinRemBudgetFilterPar: Decimal; MinJobResultFullCostFilterPar: Decimal; MaxJobResultFullCostFilterPar: Decimal; UseAlternativeLayoutPar: Boolean; JobColumnLayoutNamePar: Code[10]; JobAccScheduleNamePar: Code[10])
    begin
        DateFilter := DateFilterPar;
        ReportingTypeChoice := ReportingTypeChoicePar;
        ReportingTypeAmtChoice := ReportingTypeAmtChoicePar;
        ShowError := ShowErrorPar;
        UpdateJobAccEntries := UpdateJobAccEntriesPar;
        MaxRemBudgetFilter := MaxRemBudgetFilterPar;
        MinRemBudgetFilter := MinRemBudgetFilterPar;
        MinJobResultFullCostFilter := MinJobResultFullCostFilterPar;
        MaxJobResultFullCostFilter := MaxJobResultFullCostFilterPar;
        UseAlternativeLayout := UseAlternativeLayoutPar;
        JobColumnLayoutName := JobColumnLayoutNamePar;
        JobAccScheduleName := JobAccScheduleNamePar;

        FillJobAccInfo;
    end;

    local procedure OverwriteSetupWithChoices()
    begin
        // Just Overwrite Values in Setup. Setup will not be modified.
        if UseAlternativeLayout then begin
            JobReportingSetup."Job Column Layout Name" := JobReportingSetup."Alt. Job Column Layout Name";
            JobReportingSetup."Job Acc. Schedule Name" := JobReportingSetup."Alt. Job Acc. Schedule Name";
            JobReportingSetup."Job Result Acc. Sch. Line No." := JobReportingSetup."Alt. Job Res. Acc.Sch.LineNo.";
            JobReportingSetup."Job Result Col. Lay. Line No." := JobReportingSetup."Alt. Job Res. Col.Lay. LineNo.";
        end;

        case ReportingTypeChoice of
            ReportingTypeChoice::FromSetup:
                begin
                    exit;
                end;
            ReportingTypeChoice::Slim:
                begin
                    JobReportingSetup."Reporting Type" := JobReportingSetup."Reporting Type"::Slim;
                end;
            ReportingTypeChoice::Extended:
                begin
                    JobReportingSetup."Reporting Type" := JobReportingSetup."Reporting Type"::Extended;
                end;
            ReportingTypeChoice::ByAmount:
                begin
                    JobReportingSetup."Reporting Type" := JobReportingSetup."Reporting Type"::"By Amount";
                    JobReportingSetup."Order Value (LCY) f. Ext." := ReportingTypeAmtChoice;
                end;
        end;
    end;

    local procedure FillJobAccInfo()
    begin
        if not UseAlternativeLayout then begin
            JobColumnLayoutName := JobReportingSetup."Job Column Layout Name";
            JobAccScheduleName := JobReportingSetup."Job Acc. Schedule Name";
        end else begin
            JobColumnLayoutName := JobReportingSetup."Alt. Job Column Layout Name";
            JobAccScheduleName := JobReportingSetup."Alt. Job Acc. Schedule Name";
        end;
    end;

    local procedure GetReportingType()
    begin
        with JobReportingSetup do begin
            case "Reporting Type" of
                "Reporting Type"::Slim:
                    ReportingType := ReportingType::Slim;
                "Reporting Type"::Extended:
                    ReportingType := ReportingType::Extended;
                "Reporting Type"::"By Amount":
                    begin
                        if PlanOrderValueLCY >= "Order Value (LCY) f. Ext." then begin
                            ReportingType := ReportingType::Extended;
                        end else begin
                            ReportingType := ReportingType::Slim;
                        end;
                    end;
            end;
        end;
    end;

    local procedure MakeDateFilter()
    var
        JobLoc: Record Job;
    begin
        UserDateFilter := DateFilter;
        // START PSA014.stw
        JobLoc.SetFilter("Starting Date", DateFilter);
        JobLoc.SetFilter("Starting Date", '..%1', JobLoc.GetRangeMax("Starting Date"));
        DateFilterWoStartingDate := JobLoc.GetFilter("Starting Date");
        // STOP PSA014.stw
        if DateFilter <> '' then begin
            exit;
        end;
        DateFilter := Format(19000101D) + '..' + Format(CalcDate('<CY>', Today));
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

    local procedure CalcInternalAccountingValues(JobNoPar: Code[20])
    begin
        IntAccDebitActual := 0;
        IntAccCreditActual := 0;
        IntAccDebitPlan := 0;
        IntAccCreditPlan := 0;
        IntAccDebitForecast := 0;
        IntAccCreditForecast := 0;
        if ReportingType = ReportingType::Slim then begin
            ShowIntAcc := false;
            exit;
        end;

        ShowIntAcc := (JobReportingSetup."Internal Accounting Credit" + JobReportingSetup."Internal Accounting Debit") <> '';
        if not ShowIntAcc then begin
            exit;
        end;

        IntAccDebitActual := CalcInternalAccountingActual(JobNoPar, JobReportingSetup."Internal Accounting Debit");
        IntAccCreditActual := CalcInternalAccountingActual(JobNoPar, JobReportingSetup."Internal Accounting Credit");
        IntAccDebitPlan := CalcInternalAccountingPlan(JobNoPar, JobReportingSetup."Internal Accounting Debit");
        IntAccCreditPlan := CalcInternalAccountingPlan(JobNoPar, JobReportingSetup."Internal Accounting Credit");
        IntAccDebitForecast := CalcInternalAccountingForecast(JobNoPar, JobReportingSetup."Internal Accounting Debit");
        IntAccCreditForecast := CalcInternalAccountingForecast(JobNoPar, JobReportingSetup."Internal Accounting Credit");
    end;

    local procedure CalcInternalAccountingActual(JobNoPar: Code[20]; JobAccNoPar: Code[20]): Decimal
    var
        JobAccountLoc: Record "Job Account";
    begin
        if JobAccNoPar = '' then begin
            exit(0);
        end;

        JobAccountLoc.Get(JobAccNoPar);
        case JobAccountLoc."Account Type" of
            JobAccountLoc."Account Type"::Posting:
                exit(CalcInternalAccountingFromJobLedgerEntry(JobNoPar, JobAccountLoc."No."));
            JobAccountLoc."Account Type"::"End-Total", JobAccountLoc."Account Type"::Total:
                begin
                    JobAccountLoc.TestField(Totaling);
                    exit(CalcInternalAccountingFromJobLedgerEntry(JobNoPar, JobAccountLoc.Totaling));
                end;
            else
                JobAccountLoc.FieldError("Account Type");
        end;
    end;

    local procedure CalcInternalAccountingFromJobLedgerEntry(JobNoPar: Code[20]; JobAccNoFilterPar: Text): Decimal
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        JobLedgerEntryLoc.Reset;
        JobLedgerEntryLoc.SetCurrentKey("Job No.", "Entry Type", "Job Account No.");
        JobLedgerEntryLoc.SetRange("Job No.", JobNoPar);
        JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);
        JobLedgerEntryLoc.SetFilter("Job Account No.", JobAccNoFilterPar);
        JobLedgerEntryLoc.SetFilter("Posting Date", DateFilter);
        JobLedgerEntryLoc.CalcSums("Total Cost with Overhead (LCY)");
        exit(-JobLedgerEntryLoc."Total Cost with Overhead (LCY)");
    end;

    local procedure CalcInternalAccountingPlan(JobNoPar: Code[20]; JobAccNoPar: Code[20]): Decimal
    var
        JobAccountLoc: Record "Job Account";
    begin
        if JobAccNoPar = '' then begin
            exit(0);
        end;

        JobAccountLoc.Get(JobAccNoPar);
        case JobAccountLoc."Account Type" of
            JobAccountLoc."Account Type"::Posting:
                exit(CalcInternalAccountingFromJobAccountEntry(JobNoPar, JobAccountLoc."No."));
            JobAccountLoc."Account Type"::"End-Total", JobAccountLoc."Account Type"::Total:
                begin
                    JobAccountLoc.TestField(Totaling);
                    exit(CalcInternalAccountingFromJobAccountEntry(JobNoPar, JobAccountLoc.Totaling));
                end;
            else
                JobAccountLoc.FieldError("Account Type");
        end;
    end;

    local procedure CalcInternalAccountingFromJobAccountEntry(JobNoPar: Code[20]; JobAccNoFilterPar: Text): Decimal
    var
        JobAccountEntryLoc: Record "PSA Job Account Entry";
    begin
        JobAccountEntryLoc.Reset;
        JobAccountEntryLoc.SetCurrentKey("Job No.", "Job Account No.");
        JobAccountEntryLoc.SetRange("Job No.", JobNoPar);
        JobAccountEntryLoc.SetFilter("Job Account No.", JobAccNoFilterPar);
        JobAccountEntryLoc.SetFilter(Date, DateFilterWoStartingDate);
        JobAccountEntryLoc.CalcSums("Total Cost with Overhead (LCY)");
        exit(-JobAccountEntryLoc."Total Cost with Overhead (LCY)");
    end;

    local procedure CalcInternalAccountingForecast(JobNoPar: Code[20]; JobAccNoPar: Code[20]): Decimal
    var
        JobAccountLoc: Record "Job Account";
    begin
        if JobAccNoPar = '' then begin
            exit(0);
        end;

        if not GetJobForecast(Job) then begin
            exit;
        end;

        JobAccountLoc.Get(JobAccNoPar);
        case JobAccountLoc."Account Type" of
            JobAccountLoc."Account Type"::Posting:
                exit(CalcInternalAccountingFromForecastEntry(JobNoPar, JobAccountLoc."No."));
            JobAccountLoc."Account Type"::"End-Total", JobAccountLoc."Account Type"::Total:
                begin
                    JobAccountLoc.TestField(Totaling);
                    exit(CalcInternalAccountingFromForecastEntry(JobNoPar, JobAccountLoc.Totaling));
                end;
            else
                JobAccountLoc.FieldError("Account Type");
        end;
    end;

    local procedure CalcInternalAccountingFromForecastEntry(JobNoPar: Code[20]; JobAccNoFilterPar: Text): Decimal
    var
        JobForecastEntryLoc: Record "Job Forecast Entry";
    begin
        JobForecastEntryLoc.Reset;
        JobForecastEntryLoc.SetCurrentKey("Job No.", "Job Account No.");
        JobForecastEntryLoc.SetRange("Job No.", JobNoPar);
        JobForecastEntryLoc.SetFilter("Job Account No.", JobAccNoFilterPar);
        JobForecastEntryLoc.SetFilter(Date, DateFilterWoStartingDate);
        JobForecastEntryLoc.CalcSums("Total Cost with Overhead (LCY)");
        exit(-JobForecastEntryLoc."Total Cost with Overhead (LCY)");
    end;

    local procedure ShowLine(BoldPar: Boolean; ItalicPar: Boolean): Boolean
    begin
        with "Job Acc. Schedule Line" do begin
            if "Totaling Type" = "Totaling Type"::"Set Base For Percent" then begin
                exit(false);
            end;

            if Show = Show::No then begin
                exit(false);
            end;

            if Bold <> BoldPar then begin
                exit(false);
            end;

            if Italic <> ItalicPar then begin
                exit(false);
            end;

            exit(true);
        end;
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

    local procedure CheckJobResultFilters()
    var
        JobAccScheduleLineLoc: Record "Job Acc. Schedule Line";
        JobColumnLayoutLoc: Record "Job Column Layout";
        TextLoc: Text;
        DecimalLoc: Decimal;
    begin
        if (MinJobResultFullCostFilter = 0) and
           (MaxJobResultFullCostFilter = 0)
        then begin
            exit;
        end;
        if not UseAlternativeLayout then begin
            JobReportingSetup.TestField("Job Result Acc. Sch. Line No.");
            JobReportingSetup.TestField("Job Result Col. Lay. Line No.");
        end else begin
            JobReportingSetup.TestField("Alt. Job Res. Acc.Sch.LineNo.");
            JobReportingSetup.TestField("Alt. Job Res. Col.Lay. LineNo.");
        end;

        JobAccScheduleLineLoc.SetFilter("Date Filter", Job.GetFilter("Posting Date Filter"));
        JobAccScheduleLineLoc.SetFilter("Dimension 1 Filter", Dim1Filter);
        JobAccScheduleLineLoc.SetFilter("Dimension 2 Filter", Dim2Filter);
        JobAccScheduleLineLoc.SetFilter("Dimension 3 Filter", Dim3Filter);
        JobAccScheduleLineLoc.SetFilter("Dimension 4 Filter", Dim4Filter);
        JobAccScheduleLineLoc.SetFilter("Job Filter", Job."No.");
        JobAccScheduleLineLoc.Get(JobReportingSetup."Job Acc. Schedule Name", JobReportingSetup."Job Result Acc. Sch. Line No.");
        JobColumnLayoutLoc.Get(JobReportingSetup."Job Acc. Schedule Name", JobReportingSetup."Job Result Col. Lay. Line No.");

        DecimalLoc := AccSchedManagement.CalcCell(JobAccScheduleLineLoc, JobColumnLayoutLoc, false);

        if ((MinJobResultFullCostFilter <> 0) and (DecimalLoc < MinJobResultFullCostFilter)) or
           ((MaxJobResultFullCostFilter <> 0) and (DecimalLoc > MaxJobResultFullCostFilter)) then begin
            CurrReport.Skip;
        end;
    end;
}

