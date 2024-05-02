report 50610 "HISJob Reporting"
{
    ApplicationArea = All;
    Caption = 'Job Reporting';

    DefaultLayout = RDLC;
    RDLCLayout = './src/layout/JobReporting.rdlc';
    PreviewMode = PrintLayout;

    dataset
    {
        dataitem(Job; Job)
        {
            CalcFields = "HISPurchLiability w OH.L2(LCY)";
            RequestFilterFields = "No.", "KVSPSAClosing Invoice created", "Starting Date", "KVSPSAJob Type", "Person Responsible", "Bill-to Customer No.";
            column(GroupPageBreak; GroupPageBreak) { }
            column(CompanyName; CompanyName) { }
            column(DateFilter; UserDateFilter) { }
            column(IsBigReport; ReportLayoutType = ReportLayoutType::Extended) { }
            column(No_Job; "No.") { }
            column(Desc_Job; Description) { }
            column(SellToName_Job; "Sell-to Customer Name") { }
            column(StartDate_Job; "Starting Date") { }
            column(EndDate_Job; "Ending Date") { }
            column(OutLineAgreementNo_Job; "HISOutline Agreement No.") { }
            column(ResponsibleName_Job; "KVSPSAResponsible Name") { }
            column(ShiptoContact_Job; "Ship-to Contact") { }
            column(IndivField1Caption_Job; "HISIndividual Field Caption 1") { }
            column(IndivField2Caption_Job; "HISIndividual Field Caption 2") { }
            column(IndivField3Caption_Job; "HISIndividual Field Caption 3") { }
            column(IndivField4Caption_Job; "HISIndividual Field Caption 4") { }
            column(IndivField5Caption_Job; "HISIndividual Field Caption 5") { }
            column(IndivField6Caption_Job; "HISIndividual Field Caption 6") { }
            column(IndivField1Value_Job; "HISIndividual Field Value 1") { }
            column(IndivField2Value_Job; "HISIndividual Field Value 2") { }
            column(IndivField3Value_Job; "HISIndividual Field Value 3") { }
            column(IndivField4Value_Job; "HISIndividual Field Value 4") { }
            column(IndivField5Value_Job; "HISIndividual Field Value 5") { }
            column(IndivField6Value_Job; "HISIndividual Field Value 6") { }
            column(QuoteValueLCY_Job; "HISQuote Value (LCY)") { }
            column(OrderValueLCY_Job; OrderValueLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(AddendumValueLCY_Job; AddendumValueLCY)
            {
                DecimalPlaces = 0 : 0;
            }
            column(ForecastTxt_Job; ForeCastTxt) { }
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
            column(PlanResultPerc_JobStat; PlanResultPerc) { }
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
            column(ActualResultPerc_JobStat; ActualResultPerc) { }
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
            column(ForecastResultPerc_JobStat; ForecastResultPerc) { }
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
            column(MaxRemBudgetFilter; MaxRemBudgetFilter) { }
            column(MinRemBudgetFilter; MinRemBudgetFilter) { }
            column(ReportIsSlim; ReportLayoutType = ReportLayoutType::Slim) { }
            column(ShowIntAcc; ShowIntAcc) { }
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
            dataitem(EffortRangeBuffer; "HISJob Reporting Buffer")
            {
                DataItemTableView = SORTING(Type, Sequence);
                UseTemporary = true;
                column(Description_SoP; Description) { }
                column(PlanQty_SoP; "Plan Qty.") { }
                column(PlanUnitPriceLCY_SoP; "Plan Unit Cost (LCY)") { }
                column(PlanTotalPriceLCY_SoP; "Plan Total Cost (LCY)") { }
                column(ActualQty_SoP; "Actual Qty.") { }
                column(ActualUnitPriceLCY_SoP; "Actual Unit Cost (LCY)") { }
                column(ActualTotalPriceLCY_SoP; "Actual Total Cost (LCY)") { }
                column(ForecastQty_SoP; "Forecast Qty.") { }
                column(ForecastUnitPriceLCY_SoP; "Forecast Unit Cost (LCY)") { }
                column(ForecastTotalPriceLCY_SoP; "Forecast Total Cost (LCY)") { }
                column(EntryNo_SoP; "Entry No.") { }

                trigger OnAfterGetRecord()
                begin
                    TestField(Type, Type::"Section Of Performance");
                end;
            }
            dataitem(EffortTypeInternalBuffer; "HISJob Reporting Buffer")
            {
                DataItemTableView = SORTING(Type, Sequence);
                UseTemporary = true;
                column(Description_IntEff; Description) { }
                column(PlanQty_IntEff; "Plan Qty.") { }
                column(PlanUnitPriceLCY_IntEff; "Plan Unit Cost (LCY)") { }
                column(PlanTotalPriceLCY_IntEff; "Plan Total Cost (LCY)") { }
                column(ActualQty_IntEff; "Actual Qty.") { }
                column(ActualUnitPriceLCY_IntEff; "Actual Unit Cost (LCY)") { }
                column(ActualTotalPriceLCY_IntEff; "Actual Total Cost (LCY)") { }
                column(ForecastQty_IntEff; "Forecast Qty.") { }
                column(ForecastUnitPriceLCY_IntEff; "Forecast Unit Cost (LCY)") { }
                column(ForecastTotalPriceLCY_IntEff; "Forecast Total Cost (LCY)") { }
                column(EntryNo_IntEff; "Entry No.") { }

                trigger OnAfterGetRecord()
                begin
                    TestField(Type, Type::"In House Effort");
                end;
            }
            dataitem(EffortTypeExternalBuffer; "HISJob Reporting Buffer")
            {
                DataItemTableView = SORTING(Type, Sequence);
                UseTemporary = true;
                column(Description_ExtEff; Description) { }
                column(ForeignPlanLCY_ExtEff; "Plan Total Cost (LCY)") { }
                column(ForeignActualLCY_ExtEff; "Actual Total Cost (LCY)") { }
                column(ForecastLCY_ExtEff; "Forecast Total Cost (LCY)") { }
                column(EntryNo_ExtEff; "Entry No.") { }
                column(DifferenceLCY_ExtEff; "Difference (LCY)") { }

                trigger OnAfterGetRecord()
                begin
                    TestField(Type, Type::"External Effort");
                end;
            }
            dataitem(EffortTypeTravelCostBuffer; "HISJob Reporting Buffer")
            {
                DataItemTableView = SORTING(Type, Sequence);
                UseTemporary = true;
                column(Description_TravCost; Description) { }
                column(PlanQty_TravCost; "Plan Qty.") { }
                column(PlanUnitPriceLCY_TravCost; "Plan Unit Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(PlanTotalPriceLCY_TravCost; "Plan Total Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(ActualQty_TravCost; "Actual Qty.") { }
                column(ActualUnitPriceLCY_TravCost; "Actual Unit Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(ActualTotalPriceLCY_TravCost; "Actual Total Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(ForecastQty_TravCost; "Forecast Qty.") { }
                column(ForecastUnitPriceLCY_TravCost; "Forecast Unit Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(ForecastTotalPriceLCY_TravCost; "Forecast Total Cost (LCY)")
                {
                    DecimalPlaces = 2 : 2;
                }
                column(EntryNo_TravCost; "Entry No.") { }

                trigger OnAfterGetRecord()
                begin
                    TestField(Type, Type::"Travel Costs");
                end;
            }
            dataitem("Purchase Header"; "Purchase Header")
            {
                DataItemLink = "KVSPSAJob No." = FIELD("No.");
                DataItemTableView = SORTING("No.", "Document Type") WHERE("Document Type" = CONST(Order));
                column(DocNo_PH; "No.") { }
                column(VendorNo_PH; "Buy-from Vendor No.") { }
                column(VendorName_PH; "Buy-from Vendor Name") { }
                column(OrderDate_PH; "Order Date") { }
                column(ShortcutDimension1Code_PH; "Shortcut Dimension 1 Code") { }
                column(Amt_PH; Amount) { }
                column(OutStAmtexVATLCY_PH; "HISOutst. Amt. (LCY)") { }
                column(OutstAmtwOHLvl2LCY_PurchaseHeader; "HISOutstAmt w. OH Lvl 2 (LCY)") { }
            }
            dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
            {
                CalcFields = "Amount (LCY)", "Remaining Amt. (LCY)";
                DataItemLink = "KVSPSAJob No." = FIELD("No.");
#pragma warning disable AL0254 // just not possible...
                DataItemTableView = SORTING("KVSPSAJob No.", "Posting Date", "Document Type") WHERE(Open = CONST(true));
#pragma warning restore AL0254
                column(InvStatusCap_CLE; InvStatusCap) { }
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
                column(ClosedatDate_CLE; LastClosingDate) { }
                column(RemainingAmtLCY_CLE; "Remaining Amt. (LCY)")
                {
                    IncludeCaption = true;
                }
                column(LastIssuedReminderLevel_CLE; "Last Issued Reminder Level")
                {
                    IncludeCaption = true;
                }
                column(EntryNo_CLE; "Entry No.") { }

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
                    if ReportLayoutType = ReportLayoutType::Slim then begin
                        CurrReport.Break;
                    end;
                end;
            }
            dataitem(AccScheduleName; "KVSPSAJob Acc. Schedule Name")
            {
                DataItemTableView = SORTING(Name);
                column(AccScheduleName_Name; Name) { }
                dataitem("Job Acc. Schedule Line"; "KVSPSAJob Acc. Schedule Line")
                {
                    DataItemLink = "Schedule Name" = FIELD(Name);
                    DataItemLinkReference = AccScheduleName;
                    DataItemTableView = SORTING("Schedule Name", "Line No.");
                    PrintOnlyIfDetail = true;
                    column(NextPageGroupNo; NextPageGroupNo)
                    {
                    }
                    column(Descr_JASL; Description) { }
                    column(LineNo_JASL; "Line No.") { }
                    column(Bold_JASL; Bold_control) { }
                    column(Italic_JASL; Italic_control) { }
                    column(Underline_JASL; Underline_control) { }
                    column(DoubleUnderline_JASL; DoubleUnderline_control) { }
                    column(LineShadowed_JASL; LineShadowed) { }
                    dataitem("Job Column Layout"; "KVSPSAJob Column Layout")
                    {
                        DataItemTableView = SORTING("Column Layout Name", "Line No.");
                        column(ColumnNo_JCL; "Column No.") { }
                        column(Header_JCL; Header) { }
                        column(RoundingHeader_JCL; RoundingHeader)
                        {
                            AutoCalcField = false;
                        }
                        column(ColumnValuesAsText_JCL; ColumnValuesAsText)
                        {
                            AutoCalcField = false;
                        }
                        column(LineSkipped_JCL; LineSkipped) { }
                        column(LineNo_JCL; "Line No.") { }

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

                            // TODO Next PSA - for next lines Total block! (CalcCell, GetDivisionError, GetPeriodError, FormatCellasText)
                            // ColumnValuesDisplayed := AccSchedManagement.CalcCell("Job Acc. Schedule Line", "Job Column Layout", false);
                            /*
                            if AccSchedManagement.GetDivisionError then begin
                                if ShowErrorKVSPSAJobAccSchCellCalcErrType in [ShowErrorKVSPSAJobAccSchCellCalcErrType::"Division by Zero", ShowErrorKVSPSAJobAccSchCellCalcErrType::Both] then begin
                                    ColumnValuesAsText := ERRORTxt;
                                end;
                            end else begin
                                if AccSchedManagement.GetPeriodError then begin
                                    if ShowErrorKVSPSAJobAccSchCellCalcErrType in [ShowErrorKVSPSAJobAccSchCellCalcErrType::"Period Error", ShowErrorKVSPSAJobAccSchCellCalcErrType::Both] then begin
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
                            */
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
                    GeneralLedgerSetup.Get;
                    if "Analysis View Name" <> '' then begin
                        AnalysisView.Get("Analysis View Name");
                    end else begin
                        AnalysisView.Init;
                        AnalysisView."Dimension 1 Code" := GeneralLedgerSetup."Global Dimension 1 Code";
                        AnalysisView."Dimension 2 Code" := GeneralLedgerSetup."Global Dimension 2 Code";
                    end;
                end;

                trigger OnPreDataItem()
                begin
                    if ReportLayoutType = ReportLayoutType::Slim then begin
                        CurrReport.Break;
                    end;
                    SetRange(Name, JobReportingSetup."Job Acc. Schedule Name");
                    PageGroupNo := 1;
                    NextPageGroupNo := 1;
                    ShowErrorKVSPSAJobAccSchCellCalcErrType := Enum::KVSPSAJobAccSchCellCalcErrType::None;
                end;
            }
            dataitem(DIKVSPSAGLIntegrationCode; "KVSPSAG/L Integration Code")
            {
                DataItemTableView = SORTING("HISJob Reporting Order") WHERE("HISPrint in Job Reporting" = CONST(true));
                column(Code_GLInt; Code) { }
                column(Description_GLInt; "HISText for Job Reporting") { }
                column(GLValue_GLInt; GLIntegrationValue) { }

                trigger OnPreDataItem()
                begin
                    if ReportLayoutType = ReportLayoutType::Slim then begin
                        CurrReport.Break;
                    end;
                end;

                trigger OnAfterGetRecord()
                begin
                    GLIntegrationValue := GetValueFromJobEvaluationEntry(Job, Code);

                    if "HISText for Job Reporting" = '' then begin
                        "HISText for Job Reporting" := Description;
                    end;
                end;


            }

            trigger OnAfterGetRecord()
            var
                PSAJobPSPHeaderLoc: Record KVSPSAJobPSPHeader;
            begin
                EntryNo := 1;

                if UpdateJobAccEntries then begin
                    PSAJobPSPHeaderLoc.SetRange("Job No.", Job."No.");
                    PSAJobPSPHeaderLoc.SetRange(Active, true);
                    REPORT.RunModal(5025977, false, false, PSAJobPSPHeaderLoc);
                end;

                EffortRangeBuffer.DeleteAll(false);
                EffortTypeInternalBuffer.DeleteAll(false);
                EffortTypeExternalBuffer.DeleteAll(false);
                EffortTypeTravelCostBuffer.DeleteAll(false);

                // Auftragseingang
                OrderValueLCY := JobStatisticMgt.CalcOrderValueLCY(Job, 0 /* Base*/, DateFilter);
                AddendumValueLCY := JobStatisticMgt.CalcOrderValueLCY(Job, 1 /* Addendum */, DateFilter);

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
                    ForeCastTxt := StrSubstNo(PreviewTxt, GlobalKVSPSAJobForecastHeader."Release Date");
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
                Commitment := -"HISPurchLiability w OH.L2(LCY)";
                PlannedCommitment := CalcPlannedCommitment(Job);

                case JobReportingSetup."Reporting Type" of
                    Enum::HISReportLayoutType::Extended:
                        begin
                            GroupPageBreak := GroupPageBreak + 1;
                            CheckJobResultFilters;
                        end;
                    Enum::HISReportLayoutType::ByAmount:
                        begin
                            if LastReportLayoutType = LastReportLayoutType::Extended then begin
                                GroupPageBreak := GroupPageBreak + 1;
                                CheckJobResultFilters;
                            end;
                            LastReportLayoutType := ReportLayoutType;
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
                    field(ReportingTypeChoice; ReportingLayoutTypeChoice)
                    {
                        Caption = 'Manual Choice of Reporting Type';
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
                    group(JobAccountSchedule)
                    {
                        Caption = 'Job Account Schedule';
                        field(DateFilter; DateFilter)
                        {
                            Caption = 'Date Filter';
                            ShowMandatory = true;

                            trigger OnValidate()
                            var
                                FilterTokens: Codeunit "Filter Tokens";
                            begin
                                FilterTokens.MakeDateFilter(DateFilter);
                            end;
                        }
                        field(ShowErrorKVSPSAJobAccSchCellCalcErrTypeCtrl; ShowErrorKVSPSAJobAccSchCellCalcErrType)
                        {
                            Caption = 'Show Error';
                        }
                        field(UseAlternativeLayoutCtrl; UseAlternativeLayout)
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

        actions { }

        trigger OnOpenPage()
        begin
            ReportingLayoutTypeChoice := ReportingLayoutTypeChoice::FromSetup;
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
        if JobReportingSetup."Reporting Type" <> Enum::HISReportLayoutType::Slim then begin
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
        JobReportingSetup: Record HISJobReportingSetup;
#pragma warning disable AL0432
        GlobalKVSPSAJobForecastHeader: Record "KVSPSAJob Forecast Header";
#pragma warning restore AL0432
        AnalysisView: Record "Analysis View";
        GeneralLedgerSetup: Record "General Ledger Setup";
        OutlineAgreementSetup: Record "HISOutline Agreement Setup";
        AccSchedManagement: Codeunit KVSPSAJobAccSchedManagement;
        JobStatisticMgt: Codeunit "HISJob Statistic Mgt.";
        DateFilter: Text;
        UserDateFilter: Text;
        DateFilterWoStartingDate: Text;
        EntryNo: Integer;
        ReportingLayoutTypeChoice: Enum HISReportLayoutTypeChoice;
        LastReportLayoutType, ReportLayoutType : Enum HISReportLayoutType;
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
        ShowErrorKVSPSAJobAccSchCellCalcErrType: Enum KVSPSAJobAccSchCellCalcErrType;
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

    internal procedure SetOptions(
        DateFilter: Text;
        NewReportingLayoutTypeChoice: Enum HISReportLayoutTypeChoice;
        ReportingTypeAmtChoicePar: Decimal;
        NewKVSPSAJobAccSchCellCalcErrType: Enum KVSPSAJobAccSchCellCalcErrType;
        UpdateJobAccEntriesPar: Boolean;
        MaxRemBudgetFilterPar: Decimal;
        MinRemBudgetFilterPar: Decimal;
        MinJobResultFullCostFilterPar: Decimal;
        MaxJobResultFullCostFilterPar: Decimal;
        UseAlternativeLayoutPar: Boolean;
        JobColumnLayoutNamePar: Code[10];
        JobAccScheduleNamePar: Code[10])
    begin
        DateFilter := DateFilter;
        ReportingLayoutTypeChoice := NewReportingLayoutTypeChoice;
        ReportingTypeAmtChoice := ReportingTypeAmtChoicePar;
        ShowErrorKVSPSAJobAccSchCellCalcErrType := NewKVSPSAJobAccSchCellCalcErrType;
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

        case ReportingLayoutTypeChoice of
            ReportingLayoutTypeChoice::FromSetup:
                begin
                    exit;
                end;
            ReportingLayoutTypeChoice::Slim:
                begin
                    JobReportingSetup."Reporting Type" := Enum::HISReportLayoutType::Slim;
                end;
            ReportingLayoutTypeChoice::Extended:
                begin
                    JobReportingSetup."Reporting Type" := Enum::HISReportLayoutType::Extended;
                end;
            ReportingLayoutTypeChoice::ByAmount:
                begin
                    JobReportingSetup."Reporting Type" := Enum::HISReportLayoutType::ByAmount;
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
        case JobReportingSetup."Reporting Type" of
            Enum::HISReportLayoutType::Slim:
                ReportLayoutType := Enum::HISReportLayoutType::Slim;
            Enum::HISReportLayoutType::Extended:
                ReportLayoutType := Enum::HISReportLayoutType::Extended;
            Enum::HISReportLayoutType::ByAmount:
                begin
                    if PlanOrderValueLCY >= JobReportingSetup."Order Value (LCY) f. Ext." then
                        ReportLayoutType := Enum::HISReportLayoutType::Extended
                    else
                        ReportLayoutType := Enum::HISReportLayoutType::Slim;
                end;
        end;
    end;

    local procedure MakeDateFilter()
    var
        JobLoc: Record Job;
    begin
        UserDateFilter := DateFilter;

        JobLoc.SetFilter("Starting Date", DateFilter);
        JobLoc.SetFilter("Starting Date", '..%1', JobLoc.GetRangeMax("Starting Date"));
        DateFilterWoStartingDate := JobLoc.GetFilter("Starting Date");
        if DateFilter <> '' then begin
            exit;
        end;
        DateFilter := Format(19000101D) + '..' + Format(CalcDate('<CY>', Today));
    end;

    local procedure GetJobForecast(JobPar: Record Job): Boolean
    begin
        Clear(GlobalKVSPSAJobForecastHeader);
        GlobalKVSPSAJobForecastHeader.Reset;
        GlobalKVSPSAJobForecastHeader.SetCurrentKey("Job No.", "Forecast Status", "Release Date");
        GlobalKVSPSAJobForecastHeader.SetRange("Job No.", JobPar."No.");
        GlobalKVSPSAJobForecastHeader.SetRange("Forecast Status", GlobalKVSPSAJobForecastHeader."Forecast Status"::Released);
        exit(GlobalKVSPSAJobForecastHeader.FindLast);
    end;

    local procedure CreateSoPBuffer(JobPar: Record Job)
    var
        EffortRangeLoc: Record "HISEffort Range";
        PSPLinesPerEffortRangeLoc: Query "HISPSP Lines Per Effort Range";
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
        EffortTypeLoc: Record "HISEffort Type";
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

    local procedure AddSoP(EffortRangePar: Record "HISEffort Range"; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    begin

        EffortRangeBuffer.Init;
        EffortRangeBuffer."Entry No." := EntryNo;
        EffortRangeBuffer.Validate("Effort Range Code", EffortRangePar.Code);

        EffortRangeBuffer."Plan Qty." := PlanQtyPar;
        EffortRangeBuffer."Plan Total Cost (LCY)" := PlanAmtPar;
        CalcPriceByQtyTotal(EffortRangeBuffer."Plan Qty.", EffortRangeBuffer."Plan Total Cost (LCY)", EffortRangeBuffer."Plan Unit Cost (LCY)");

        EffortRangeBuffer."Actual Qty." := ActualQtyPar;
        EffortRangeBuffer."Actual Total Cost (LCY)" := ActualAmtPar;
        CalcPriceByQtyTotal(EffortRangeBuffer."Actual Qty.", EffortRangeBuffer."Actual Total Cost (LCY)", EffortRangeBuffer."Actual Unit Cost (LCY)");

        CalcForeCastSOP(EffortRangePar, EffortRangeBuffer."Forecast Qty.", EffortRangeBuffer."Forecast Unit Cost (LCY)", EffortRangeBuffer."Forecast Total Cost (LCY)");
        EffortRangeBuffer.Insert(true);
    end;

    local procedure AddInHouseEffort(EffortTypePar: Record "HISEffort Type"; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    begin
        EffortTypeInternalBuffer.Init;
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

    local procedure AddExtEffort(EffortTypePar: Record "HISEffort Type"; PlanAmtPar: Decimal; ActualAmtPar: Decimal)
    begin
        EffortTypeExternalBuffer.Init;
        EffortTypeExternalBuffer."Entry No." := EntryNo;
        EffortTypeExternalBuffer.Validate("Effort Type Code", EffortTypePar.Code);

        EffortTypeExternalBuffer."Plan Total Cost (LCY)" := PlanAmtPar;
        CalcPriceByQtyTotal(EffortTypeExternalBuffer."Plan Qty.", EffortTypeExternalBuffer."Plan Total Cost (LCY)", EffortTypeExternalBuffer."Plan Unit Cost (LCY)");

        EffortTypeExternalBuffer."Actual Total Cost (LCY)" := ActualAmtPar;
        CalcPriceByQtyTotal(EffortTypeExternalBuffer."Actual Qty.", EffortTypeExternalBuffer."Actual Total Cost (LCY)", EffortTypeExternalBuffer."Actual Unit Cost (LCY)");

        CalcForeCastByEffortType(EffortTypePar, EffortTypeExternalBuffer."Forecast Qty.", EffortTypeExternalBuffer."Forecast Unit Cost (LCY)", EffortTypeExternalBuffer."Forecast Total Cost (LCY)");

        if EffortTypePar."Use Diff. in Rem Budget" then begin
            EffortTypeExternalBuffer."Difference (LCY)" := EffortTypeExternalBuffer."Plan Total Cost (LCY)" - EffortTypeExternalBuffer."Actual Total Cost (LCY)";
        end else begin
            EffortTypeExternalBuffer."Difference (LCY)" := 0;
        end;

        EffortTypeExternalBuffer.Insert(true);
    end;

    local procedure AddTravelCosts(EffortTypePar: Record "HISEffort Type"; PlanQtyPar: Decimal; PlanAmtPar: Decimal; ActualQtyPar: Decimal; ActualAmtPar: Decimal)
    begin
        EffortTypeTravelCostBuffer.Init;
        EffortTypeTravelCostBuffer."Entry No." := EntryNo;
        EffortTypeTravelCostBuffer.Validate("Effort Type Code", EffortTypePar.Code);
        if not EffortTypePar."Print Amount Only" then begin
            EffortTypeTravelCostBuffer."Plan Qty." := PlanQtyPar;
        end;
        EffortTypeTravelCostBuffer."Plan Total Cost (LCY)" := PlanAmtPar;
        CalcPriceByQtyTotal(EffortTypeTravelCostBuffer."Plan Qty.", EffortTypeTravelCostBuffer."Plan Total Cost (LCY)", EffortTypeTravelCostBuffer."Plan Unit Cost (LCY)");

        if not EffortTypePar."Print Amount Only" then begin
            EffortTypeTravelCostBuffer."Actual Qty." := ActualQtyPar;
        end;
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
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        PSAJobPSPLineLoc.Reset;
        PSAJobPSPLineLoc.SetRange("Job No.", JobPar."No.");
        PSAJobPSPLineLoc.SetRange(Active, true);
        PSAJobPSPLineLoc.SetRange(Type, PSAJobPSPLineLoc.Type::"Work Package");
        PSAJobPSPLineLoc.SetFilter("Starting Date", DateFilterWoStartingDate);
        PSAJobPSPLineLoc.SetFilter("Date Filter", DateFilter);
        PSAJobPSPLineLoc.SetAutoCalcFields(HISBudgetTotalCostWithOhLCY);
        if PSAJobPSPLineLoc.FINDSET(FALSE) then begin
            repeat
                TotalRetVal := TotalRetVal + PSAJobPSPLineLoc.HISBudgetTotalCostWithOhLCY;
            until PSAJobPSPLineLoc.Next = 0;
        end;
    end;

    local procedure CalcActualCosts(Job: Record Job): Decimal
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLedgerEntryAdd.Reset;
        JobLedgerEntryAdd.SetRange(JobNo, Job."No.");
        JobLedgerEntryAdd.SetRange(EntryType, Enum::"Job Journal Line Entry Type"::Usage);
        JobLedgerEntryAdd.SetFilter(PostingDate, DateFilter);
        JobLedgerEntryAdd.CalcSums(TotalCostWithOverheadLCY);
        exit(JobLedgerEntryAdd.TotalCostWithOverheadLCY);
    end;

    local procedure CalcForecastOrderValue(): Decimal
    var
#pragma warning disable AL0432
        JobForecastLineLoc: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432
    begin
        JobForecastLineLoc.Reset;
        JobForecastLineLoc.SetRange("Job Forecast No.", GlobalKVSPSAJobForecastHeader."No.");
        JobForecastLineLoc.SetRange(Type, JobForecastLineLoc.Type::"Work Package");
        JobForecastLineLoc.CalcSums("Sales Profit EAC");
        exit(JobForecastLineLoc."Sales Profit EAC");
    end;

    local procedure CalcForecastCosts(): Decimal
    var
#pragma warning disable AL0432 // TODO: - Rolling Planning    
        KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432 // TODO: - Rolling Planning        
    begin
        KVSPSAJobForecastLine.Reset;
        KVSPSAJobForecastLine.SetRange("Job Forecast No.", GlobalKVSPSAJobForecastHeader."No.");
        KVSPSAJobForecastLine.SetRange(Type, KVSPSAJobForecastLine.Type::"Work Package");
        KVSPSAJobForecastLine.SetFilter("Starting Date", DateFilterWoStartingDate);
#pragma warning disable AL0432 // TODO: - Rolling Planning           
        KVSPSAJobForecastLine.CalcSums(HISFCTotalCostWithOhLCY);
        exit(KVSPSAJobForecastLine.HISFCTotalCostWithOhLCY);
#pragma warning restore AL0432 // TODO: - Rolling Planning           
    end;

    local procedure CalcForeCastSOP(EffortRangePar: Record "HISEffort Range"; var QtyVar: Decimal; var UnitCostVar: Decimal; var TotalCostVar: Decimal)
    var
#pragma warning disable AL0432    
        KKVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line";
#pragma warning restore AL0432        
    begin
        QtyVar := 0;
        UnitCostVar := 0;
        TotalCostVar := 0;
        if GlobalKVSPSAJobForecastHeader."No." = '' then begin
            exit;
        end;

        KKVSPSAJobForecastLine.Reset;
        KKVSPSAJobForecastLine.SetRange("Job Forecast No.", GlobalKVSPSAJobForecastHeader."No.");
#pragma warning disable AL0432
        KKVSPSAJobForecastLine.SetRange("HISEffort Range Code", EffortRangePar.Code);
#pragma warning restore AL0432
        KKVSPSAJobForecastLine.SetFilter("Starting Date", DateFilterWoStartingDate);
#pragma warning disable AL0432
        KKVSPSAJobForecastLine.CalcSums("H EAC", HISFCTotalCostWithOhLCY);
#pragma warning restore AL0432

        QtyVar := KKVSPSAJobForecastLine."H EAC";
#pragma warning disable AL0432
        TotalCostVar := KKVSPSAJobForecastLine.HISFCTotalCostWithOhLCY;
#pragma warning restore AL0432
        CalcPriceByQtyTotal(QtyVar, TotalCostVar, UnitCostVar);
    end;

    local procedure CalcForeCastByEffortType(EffortTypePar: Record "HISEffort Type"; var QtyVar: Decimal; var UnitCostVar: Decimal; var TotalCostVar: Decimal)
    var
        JobForecastDetailLineLoc: Record HISJobForecastDetailLine;
    begin
        QtyVar := 0;
        UnitCostVar := 0;
        TotalCostVar := 0;
        if GlobalKVSPSAJobForecastHeader."No." = '' then begin
            exit;
        end;

        JobForecastDetailLineLoc.Reset;
        JobForecastDetailLineLoc.SetRange("Job Forecast No.", GlobalKVSPSAJobForecastHeader."No.");
        JobForecastDetailLineLoc.SetRange("Effort Type Code", EffortTypePar.Code);
        JobForecastDetailLineLoc.SetFilter("Starting Date", DateFilterWoStartingDate);
        JobForecastDetailLineLoc.CalcSums("H EAC", FCTotalCostWithOhLCY);
        QtyVar := JobForecastDetailLineLoc."H EAC";
        TotalCostVar := JobForecastDetailLineLoc.FCTotalCostWithOhLCY;
        CalcPriceByQtyTotal(QtyVar, TotalCostVar, UnitCostVar);
    end;

    local procedure CalcPlannedCommitment(JobPar: Record Job) PlannedCommitRetVal: Decimal
    var
        EffortTypeLoc: Record "HISEffort Type";
        PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
        PlannedAmtLoc: Decimal;
    begin
        EffortTypeLoc.Reset;
        EffortTypeLoc.SetRange("Effort Source", EffortTypeLoc."Effort Source"::External);
        if not EffortTypeLoc.FINDSET(FALSE) then begin
            exit(0);
        end;

        repeat
            PSAJobBudgetLineLoc.Reset;
            PSAJobBudgetLineLoc.SetRange("Job No.", JobPar."No.");
            PSAJobBudgetLineLoc.SetRange(Active, true);
            PSAJobBudgetLineLoc.SetRange("HISEffort Type Code", EffortTypeLoc.Code);
            PSAJobBudgetLineLoc.SetFilter("Starting Date", DateFilterWoStartingDate);
            PSAJobBudgetLineLoc.SetAutoCalcFields(HISBudgetTotalCostWithOhLCY, HISUsageTotalCostWithOhLCY, HISCommitmentWOHLvl2LCY);
            if PSAJobBudgetLineLoc.FINDSET(FALSE) then begin
                repeat
                    PlannedAmtLoc :=
                       psajobbudgetlineloc.HISBudgetTotalCostWithOhLCY - psajobbudgetlineloc.HISUsageTotalCostWithOhLCY - psajobbudgetlineloc.HISCommitmentWOHLvl2LCY;
                    if PlannedAmtLoc > 0 then begin
                        PlannedCommitRetVal := PlannedCommitRetVal + PlannedAmtLoc;
                    end;
                until PSAJobBudgetLineLoc.Next = 0;
            end;
        until EffortTypeLoc.Next = 0;
        exit(PlannedCommitRetVal);
    end;

    local procedure CalcBonusValuePlanLCY(JobPar: Record Job): Decimal
    var
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        if OutlineAgreementSetup."Work Package Accruals" = '' then begin
            exit(0);
        end;
        PSAJobPSPLineLoc.Reset;
        PSAJobPSPLineLoc.SetRange("Job No.", JobPar."No.");
        PSAJobPSPLineLoc.SetRange(Active, true);
        PSAJobPSPLineLoc.SetRange("No.", OutlineAgreementSetup."Work Package Accruals");
        PSAJobPSPLineLoc.SetFilter("Starting Date", DateFilterWoStartingDate);
        PSAJobPSPLineLoc.CalcSums("Total Price (LCY)");
        exit(PSAJobPSPLineLoc."Total Price (LCY)");
    end;

    local procedure CalcBonusValueActualLCY(JobPar: Record Job): Decimal
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        if OutlineAgreementSetup."Work Package Accruals" = '' then begin
            exit(0);
        end;

        JobLedgerEntryAdd.Reset;
        JobLedgerEntryAdd.SetRange(JobNo, JobPar."No.");
        JobLedgerEntryAdd.SetRange(WorkPackageCode, OutlineAgreementSetup."Work Package Accruals");
        JobLedgerEntryAdd.SetFilter(PostingDate, DateFilter);
        JobLedgerEntryAdd.CalcSums(TotalCostWithOverheadLCY);
        exit(JobLedgerEntryAdd.TotalCostWithOverheadLCY);
    end;

    local procedure CalcInternalAccountingValues(JobNoPar: Code[20])
    begin
        IntAccDebitActual := 0;
        IntAccCreditActual := 0;
        IntAccDebitPlan := 0;
        IntAccCreditPlan := 0;
        IntAccDebitForecast := 0;
        IntAccCreditForecast := 0;
        if ReportLayoutType = ReportLayoutType::Slim then begin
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
        JobAccountLoc: Record "KVSPSAJob Account";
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
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLedgerEntryAdd.Reset;
        JobLedgerEntryAdd.SetCurrentKey(JobNo, EntryType, JobAccountNo);
        JobLedgerEntryAdd.SetRange(JobNo, JobNoPar);
        JobLedgerEntryAdd.SetRange("EntryType", Enum::"Job Journal Line Entry Type"::Usage);
        JobLedgerEntryAdd.SetFilter("JobAccountNo", JobAccNoFilterPar);
        JobLedgerEntryAdd.SetFilter("PostingDate", DateFilter);
        JobLedgerEntryAdd.CalcSums(TotalCostWithOverheadLCY);
        exit(-JobLedgerEntryAdd.TotalCostWithOverheadLCY);
    end;

    local procedure CalcInternalAccountingPlan(JobNoPar: Code[20]; JobAccNoPar: Code[20]): Decimal
    var
        JobAccountLoc: Record "KVSPSAJob Account";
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
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        JobAccountEntryAdd.Reset;
        JobAccountEntryAdd.SetCurrentKey(JobNo, JobAccountNo);
        JobAccountEntryAdd.SetRange("JobNo", JobNoPar);
        JobAccountEntryAdd.SetFilter("JobAccountNo", JobAccNoFilterPar);
        JobAccountEntryAdd.SetFilter(Date, DateFilterWoStartingDate);
        JobAccountEntryAdd.CalcSums(TotalCostWithOverheadLCY);
        exit(-JobAccountEntryAdd.TotalCostWithOverheadLCY);
    end;

    local procedure CalcInternalAccountingForecast(JobNoPar: Code[20]; JobAccNoPar: Code[20]): Decimal
    var
        JobAccountLoc: Record "KVSPSAJob Account";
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
#pragma warning disable AL0432 // TODO: - Rolling Planning
        JobForecastEntry: Record HISJobForecastEntry;
#pragma warning restore AL0432 // TODO: - Rolling Planning
    begin
        JobForecastEntry.Reset;
        JobForecastEntry.SetCurrentKey("Job No.", "Job Account No.");
        JobForecastEntry.SetRange("Job No.", JobNoPar);
        JobForecastEntry.SetFilter("Job Account No.", JobAccNoFilterPar);
        JobForecastEntry.SetFilter(Date, DateFilterWoStartingDate);
        JobForecastEntry.CalcSums(TotalCostWithOverheadLCY);
        exit(-JobForecastEntry.TotalCostWithOverheadLCY);
    end;

    local procedure ShowLine(BoldPar: Boolean; ItalicPar: Boolean): Boolean
    begin
        if "Job Acc. Schedule Line"."Totaling Type" = "Job Acc. Schedule Line"."Totaling Type"::"Set Base For Percent" then begin
            exit(false);
        end;

        if "Job Acc. Schedule Line".Show = "Job Acc. Schedule Line".Show::No then begin
            exit(false);
        end;

        if "Job Acc. Schedule Line".Bold <> BoldPar then begin
            exit(false);
        end;

        if "Job Acc. Schedule Line".Italic <> ItalicPar then begin
            exit(false);
        end;

        exit(true);
    end;

    local procedure GetValueFromJobEvaluationEntry(var JobVar: Record Job; GLIntegrationCodeFilterPar: Text): Decimal
    var
        JobEvaluationEntryLoc: Record "KVSPSAJob Evaluation Entry";
        ActivationAmtLoc: Decimal;
        i: Integer;
    begin
        if GLIntegrationCodeFilterPar = '' then begin
            exit(0);
        end;

        for i := 0 to 1 do begin
            JobEvaluationEntryLoc.Reset;
            JobEvaluationEntryLoc.SetRange("Job No.", JobVar."No.");
            JobEvaluationEntryLoc.SetFilter("G/L Integration", GLIntegrationCodeFilterPar);
            JobEvaluationEntryLoc.SetFilter("Posting Date", DateFilter);
            JobEvaluationEntryLoc.SetRange("Evaluation Type", i);
            JobEvaluationEntryLoc.CalcSums("Post. Evaluation Amount");
            if i = 0 then begin
                ActivationAmtLoc := JobEvaluationEntryLoc."Post. Evaluation Amount";
            end else begin
                ActivationAmtLoc := ActivationAmtLoc - JobEvaluationEntryLoc."Post. Evaluation Amount";
            end;
        end;
        exit(ActivationAmtLoc);
    end;

    local procedure CheckJobResultFilters()
    var
        JobAccScheduleLineLoc: Record "KVSPSAJob Acc. Schedule Line";
        JobColumnLayoutLoc: Record "KVSPSAJob Column Layout";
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

        // TODO - Next PSA
        // DecimalLoc := AccSchedManagement.CalcCell(JobAccScheduleLineLoc, JobColumnLayoutLoc, false);

        if ((MinJobResultFullCostFilter <> 0) and (DecimalLoc < MinJobResultFullCostFilter)) or
           ((MaxJobResultFullCostFilter <> 0) and (DecimalLoc > MaxJobResultFullCostFilter)) then begin
            CurrReport.Skip;
        end;
    end;
}
