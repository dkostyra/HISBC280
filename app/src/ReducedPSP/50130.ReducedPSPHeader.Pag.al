// HOER83-101: Copy of page 5026270 KVSPSAJobPSPHeader (KUMAVISION project 25.6, branch Hoermann-25.5) including the HIS page
// extension 50257 HISKVSPSAJobHeader. Shows the WBS lines in HISReducedPSPLineListPart and is opened without recalculating the WBS.
page 50130 HISReducedPSPHeader
{
    ApplicationArea = All;
    Caption = 'Project WBS Header (Reduced)';
    DataCaptionExpression = GetPageCaption();
    DataCaptionFields = "Job No.";
    PageType = Document;
    Permissions =
        tabledata "KVSPSA Job Budget Entry" = rimd;
    SourceTable = KVSPSAJobPSPHeader;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(JobBudgetName; Rec."Job Budget Name")
                {
                }
                field(VersionNo; Rec."Version No.")
                {
                    Importance = Promoted;
                }
                field(DescriptionJob; Rec."Description (Job)")
                {
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    Importance = Promoted;
                }
                field(Blocked; Rec.Blocked)
                {
                }
                field(SalesBudgetBlocked; Rec."Sales Budget Blocked")
                {
                    Importance = Additional;
                }
                field(Active; Rec.Active)
                {
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        if not GlobalCalledByDistribution then
                            if Rec.Active <> xRec.Active then
                                CurrPage.PSPLine.Page.Update();
                    end;
                }
                field(OriginBudget; Rec."Origin Budget")
                {
                    ApplicationArea = KVSPSARPFC;
                    ToolTip = ' ', Locked = true;
                }
                field(Budgetstatus; Rec.Budgetstatus)
                {
                    trigger OnValidate()
                    begin
                        if not GlobalCalledByDistribution then
                            if Rec.Budgetstatus <> xRec.Budgetstatus then
                                CurrPage.PSPLine.Page.Update();
                    end;
                }
                field(TotalPSP; Rec."Total PSP")
                {
                    Visible = GlobalTotalPSPVisible;
                }
                field(Releasedby; Rec."Released By")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field(Releasedat; Rec."Released At")
                {
                    Editable = false;
                    Importance = Additional;
                }
            }
            part(PSPLine; HISReducedPSPLineListPart)
            {
                Caption = 'WBS Lines';
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Version No." = field("Version No."),
                    "Job Budget Name" = field("Job Budget Name");
            }
            group(Distribution)
            {
                Caption = 'Distribution';

                field(DistrTemplateFormula; Rec."Distribution Template Code")
                {
                    ApplicationArea = KVSPSARPDB;
                    Enabled = Rec."Distribution Active";
                    ToolTip = ' ', Locked = true;
                }
                field(DistributionActive; Rec."Distribution Active")
                {
                    ApplicationArea = KVSPSARPDB;
                    ToolTip = ' ', Locked = true;

                    trigger OnValidate()
                    begin
                        if Rec."Distribution Active" <> xRec."Distribution Active" then
                            CurrPage.Update();
                    end;
                }
                field(HideHint; Rec."Hide Hint")
                {
                    ApplicationArea = KVSPSARPDB;
                    Enabled = Rec."Distribution Active";
                    ToolTip = ' ', Locked = true;
                }
            }
            group(Invoicing)
            {
                Caption = 'Billing';
                field(JobInvoiceCurrencyCode; Rec."Job Invoice Currency Code")
                {
                    Importance = Promoted;
                    Lookup = false;
                }
                field(InvoiceCurrencyFactor; Rec."Invoice Currency Factor")
                {
                    Importance = Promoted;
                    trigger OnAssistEdit()
                    var
                        ChangeExchangeRate: Page "Change Exchange Rate";
                    begin
                        if Rec."Job Invoice Currency Code" = '' then
                            exit;

                        Clear(ChangeExchangeRate);
                        if Rec."Invoice Currency Date" = 0D then
                            Rec."Invoice Currency Date" := WorkDate();

                        ChangeExchangeRate.SetParameter(Rec."Job Invoice Currency Code", Rec."Invoice Currency Factor", Rec."Invoice Currency Date");
                        if ChangeExchangeRate.RunModal() = Action::OK then begin
                            Rec.Validate("Invoice Currency Factor", ChangeExchangeRate.GetParameter());
                            CurrPage.Update();
                        end;

                        Clear(ChangeExchangeRate);
                    end;
                }
                field(InvoiceCurrencyDate; Rec."Invoice Currency Date")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(PSATextLinesFactbox; KVSPSATextLinesFactbox)
            {
                Caption = 'WBS Line Texts';
                Provider = PSPLine;
                SubPageLink =
                    "Table Name" = const(KVSPSAJobPSPLine),
                    "Job No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Version No." = field("Version No."),
                    "Table Line" = field("Line No.");
                Visible = true;
            }
            part(KVSPSAJobPaymPlanEntryFactbox; KVSPSAJobPaymPlanEntryFactbox)
            {
                Provider = PSPLine;
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Source Subtype" = const("PSP-Line"),
                    "Source Work Package Code" = field("No."),
                    "Source Phase Code" = field("Phase Code"),
                    "Source Task Code" = field("Task Code"),
                    "Source Step Code" = field("Step Code");
                Visible = true;
            }
            part(PSPCommentSheetView; "KVSPSAPSP Comment Sheet View")
            {
                Provider = PSPLine;
                SubPageLink =
                    "Table Name" = const("Job PSP Line"),
                    "No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Version No." = field("Version No."),
                    "Table Line" = field("Line No.");
                Visible = true;
            }
            part(PSPLineFactBox2; "KVSPSAPSP-Line FactBox 2")
            {
                Provider = PSPLine;
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Version No." = field("Version No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Line No." = field("Line No.");
            }
            part(KVSPSAPSPLineFactBox; "KVSPSAPSP-Line FactBox")
            {
                Provider = PSPLine;
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Version No." = field("Version No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Line No." = field("Line No.");
            }
            part(KVSPSAPSPLineFactBox3; "KVSPSAPSP-Line FactBox 3")
            {
                Provider = PSPLine;
                SubPageLink =
                    "Job No." = field("Job No."),
                    "Version No." = field("Version No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Line No." = field("Line No.");
            }
            systempart(RecordLinks; Links)
            {
            }
        }
    }
    actions
    {
        area(Navigation)
        {
            action(PSPwithbudgetview)
            {
                Caption = 'WBS Incl. Budget View';
                Image = ProdBOMMatrixPerVersion;
                ShortcutKey = 'Shift+F9';
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                begin
                    ReducedPSPMgt.RunReducedPSPWithBudget(Rec, false, true);
                    CurrPage.PSPLine.Page.InvalidateValues();
                    CurrPage.Update(false);
                end;
            }
            action(PSPAndBudgetResourcePlanning)
            {
                ApplicationArea = KVSPSABasic;
                Caption = 'WBS & Budget Resource Planning';
                Image = ResourcePlanning;
                Enabled = Rec.Active;
                Visible = Rec.Active;
                ToolTip = ' ', Locked = true;
                AccessByPermission = tabledata "KVSPSARes. Planning Request" = R;

                trigger OnAction()
                var
                    Job: Record Job;
                begin
                    if not Job.Get(Rec."Job No.") then
                        exit;
                    Job.KVSPSAShowPSPAndBudgetResourcePlanning(false);
                end;
            }
            action(KVSPSAProjectGanttViewer)
            {
                ApplicationArea = KVSPSABasic;
                Caption = 'Project Gantt viewer';
                Image = Start;
                RunObject = page KVSPSAProjectGanttViewer;
                RunPageLink = "Job No." = field("Job No.");
                ToolTip = 'Start the project Gantt viewer.';
            }
            separator(Separator5025901)
            {
                Caption = '', Locked = true;
            }
            action(Comments)
            {
                Caption = 'Comments';
                Image = ViewComments;
                ToolTip = ' ', Locked = true;

                trigger OnAction()
                begin
                    ReducedPSPMgt.OpenWBSHeaderComments(Rec);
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
            separator(Separator5025878)
            {
                Caption = '', Locked = true;
            }
            action(PSPScheduling)
            {
                Caption = 'WBS Scheduling';
                Enabled = not GlobalOpenFromJobArchived;
                Image = CalculateSimulation;
                ToolTip = ' ', Locked = true;
                Visible = not GlobalOpenFromJobArchived;

                trigger OnAction()
                begin
                    Rec.StartPSPPlanning();
                end;
            }
            action(JobAccountEntries)
            {
                ApplicationArea = KVSPSAJobAcc;
                Caption = 'Project Account Entries';
                Image = Entries;
                RunObject = page "KVSPSA Job Account Entries";
                RunPageLink =
                    "Job No." = field("Job No."),
                    "Job Budget Name" = field("Job Budget Name"),
                    "Version No." = field("Version No.");
                RunPageView = sorting("Job No.", "Job Budget Name", "Version No.");
                ToolTip = ' ', Locked = true;
            }
            group(RollingPlanning)
            {
                Caption = 'Planning';
                action(OpenOrigin)
                {
                    ApplicationArea = KVSPSARPFC;
                    Caption = 'Open Origin Budget';
                    Image = GetSourceDoc;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        ReducedPSPMgt.OpenOriginBudget(Rec."Job No.");
                    end;
                }
                action(PSPForecast)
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
                action(PSPForecastWithBudget)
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
                action(PSPForecastWithBudgetOpenLines)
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
            group(PSPFunctions)
            {
                Caption = 'WBS';
                Enabled = not GlobalOpenFromJobArchived;
                Visible = not GlobalOpenFromJobArchived;
                action(CopyPSP)
                {
                    Caption = 'Copy WBS';
                    Image = CopyDocument;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        JobPSPHeader: Record KVSPSAJobPSPHeader;
                        NotInsertedErr: Label '%1 has not been set up, for example, by clicking the Description field.', Comment = '%1 = TableCaption()';
                    begin
                        if not JobPSPHeader.Get(Rec."Job No.", Rec."Job Budget Name", Rec."Version No.") then
                            Error(NotInsertedErr, JobPSPHeader.TableCaption());

                        Rec.CopyFromPSPIntoThis();
                        CurrPage.Update();
                    end;
                }
                action(InsertNewTemplate)
                {
                    Caption = 'Insert New Template';
                    Image = GetLines;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.TestField("Job No.");

                        // The distribution handling of the standard page is internal to KUMAVISION project, use the standard page with active distribution
                        GlobalJobsSetup.Get();
                        GlobalJobsSetup.TestField("KVSPSA Distribution Active", false);

                        Rec.AddNewPSPPartsFromTemplate();
                        CurrPage.PSPLine.Page.InvalidateValues();
                    end;
                }
                action(CarryOutPositionNumbering)
                {
                    Caption = 'Assign Position Nos.';
                    Image = Indent;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.FillTotallingAndPositionNumbering(true);
                        Rec.CalculatePrecursor();
                    end;
                }
            }
            group(Functions)
            {
                Caption = 'Functions';
                Enabled = not GlobalOpenFromJobArchived;
                Image = "Action";
                Visible = not GlobalOpenFromJobArchived;
                action(TransferCostfrombudget)
                {
                    Caption = 'Copy from Budget';
                    Image = TraceOppositeLine;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        ReducedPSPMgt.CopyFromBudget(Rec);
                        CurrPage.PSPLine.Page.InvalidateValues();
                        CurrPage.Update();
                    end;
                }
                action(RenumberLines)
                {
                    Caption = 'Renumber Lines';
                    Image = NumberSetup;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.RenumberWBSLines();
                        Rec.FillTotallingAndPositionNumbering(false);
                    end;
                }
                action(UpdateTotalsandAmountsNotInvoiced)
                {
                    Caption = 'Update Totals and Amounts Not Invoiced';
                    Image = Refresh;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    var
                        GeneralFunctionsPSA: Codeunit "KVSPSAGeneral Functions PSA";
                    begin
                        Rec.SetFilter("Date Filter", CurrPage.PSPLine.Page.GetDateFilter());
                        Clear(GeneralFunctionsPSA);
                        GeneralFunctionsPSA.UpdatePSP(Rec);
                        CurrPage.PSPLine.Page.InvalidateValues();
                        CurrPage.Update(false);
                    end;
                }
                action(HISExportComparison)
                {
                    Caption = 'Compare with Standard WBS';
                    Image = CompareCOA;
                    ToolTip = 'Exports the values of all WBS lines to Excel, as the standard pages and as this page show them, with the differences.';

                    trigger OnAction()
                    begin
                        ReducedPSPMgt.ExportComparison(Rec, CurrPage.PSPLine.Page.GetDateFilter());
                        CurrPage.PSPLine.Page.InvalidateValues();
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
                    begin
                        Rec.UpdateJobAccountEntry();
                    end;
                }
                action(ICDefinition)
                {
                    ApplicationArea = KVSPSAIC;
                    Caption = 'IC Definition';
                    Image = Intercompany;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.SetICPartnerInPSPLines();
                    end;
                }
                action(CalculatePrecursors)
                {
                    Caption = 'Calculate Predecessors';
                    Image = Relationship;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.CalculatePrecursor();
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
                    var
                        JobPSPLine: Record KVSPSAJobPSPLine;
                    begin
                        Rec.ShowJobPaymentPlan(JobPSPLine);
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
                        ReducedPSPMgt.CalcPaymentPlans(Rec, false);
                    end;
                }
                action(PSA_CompareSalesPlanAmt)
                {
                    Caption = 'Sales Amount vs. Payment Plan';
                    Image = CompareCost;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        ReducedPSPMgt.CheckPaymentPlanTotal(Rec, 2);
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
                    begin
                        Rec.CreateSalesDoc();
                    end;
                }
                action(CreatePurchaseDocument)
                {
                    Caption = 'Create Purchase Document';
                    Image = NewOrder;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.CreatePurchaseDocument();
                    end;
                }
                action(CreateTransferDocument)
                {
                    Caption = 'Create Transfer Document';
                    Image = NewOrder;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.CreateTransferDoc();
                    end;
                }
                action(CreateJobShipment)
                {
                    Caption = 'Create Project Shipment';
                    Image = NewShipment;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.CreateJobShipment();
                    end;
                }
                action(CreateJobVendorShipment)
                {
                    Caption = 'Create Project Vendor Shipment';
                    Image = NewShipment;
                    ToolTip = ' ', Locked = true;

                    trigger OnAction()
                    begin
                        Rec.CreateJobVendorShipment();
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
                begin
                    Rec.PrintPSP();
                end;
            }
            group(HISHoermann)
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
            action(ResourcePlanner)
            {
                ApplicationArea = KVSPSARPDB;
                Caption = 'Resource Planner';
                Image = PlanningWorksheet;
                RunObject = page KVSPSAResourcePlanner;
                ToolTip = ' ', Locked = true;
                Visible = GlobalCalledByDistribution;
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New';
                actionref(CreateSalesDocument_Promoted; CreateSalesDocument) { }
                actionref(CreatePurchaseDocument_Promoted; CreatePurchaseDocument) { }
                actionref(CreateTransferDocument_Promoted; CreateTransferDocument) { }
                actionref(CreateJobShipment_Promoted; CreateJobShipment) { }
                actionref(CreateJobVendorShipment_Promoted; CreateJobVendorShipment) { }
                actionref(PSPAndBudgetResourcePlanning_Promoted; PSPAndBudgetResourcePlanning) { }
            }
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(CopyPSP_Promoted; CopyPSP) { }
                actionref(CarryOutPositionNumbering_Promoted; CarryOutPositionNumbering) { }
                actionref(PSA_CompareSalesPlanAmt_Promoted; PSA_CompareSalesPlanAmt) { }
                actionref(PSPwithbudgetview_Promoted; PSPwithbudgetview) { }
                actionref(Documents_Promoted; Documents) { }
                actionref(JobBudgetActualComparison_Promoted; JobBudgetActualComparison) { }
                actionref(BudgetLinesList_Promoted; BudgetLinesList) { }
                actionref(BudgetResources_Promoted; BudgetResources) { }
                actionref(Statistics_Promoted; Statistics) { }
                actionref(PSPScheduling_Promoted; PSPScheduling) { }
                actionref(TransferCostFromBudget_Promoted; TransferCostfrombudget) { }
                actionref(UpdateTotalsandAmountsNotInvoiced_Promoted2; UpdateTotalsandAmountsNotInvoiced) { }
            }
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref(HISJobReporting_Promoted; HISJobReporting) { }
                actionref(Print_Promoted; Print) { }
                actionref(ResourcePlanner_Promoted; ResourcePlanner) { }
                actionref(HISExportComparison_Promoted; HISExportComparison) { }
            }
            group(Category_Forecast)
            {
                Caption = 'Forecast';

                actionref("Open Origin_Promoted"; OpenOrigin) { }
                actionref("PSP Forecast_Promoted"; PSPForecast) { }
                actionref("PSP Forecast w. Budget_Promoted"; PSPForecastWithBudget) { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        // The distribution of KUMAVISION project (resource planning) is not supported on this page, its functions are internal
        GlobalJobsSetup.Get();
        if GlobalJobsSetup."KVSPSA Forecast Active" then
            CurrPage.Editable(ReducedPSPMgt.IsWBSVersionEditable(Rec.GetFilter("Job No."), Rec.GetFilter("Job Budget Name"), Rec.GetFilter("Version No.")));
        SetControls();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        JobBudgetName2: Record "KVSPSA Job Budget Name";
    begin
        JobBudgetName2.SetRange("Standard Budget Name", true);
        if JobBudgetName2.FindFirst() then begin
            Rec."Job Budget Name" := JobBudgetName2.Name;
            Rec.CreateNew();
        end;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        if Rec."Version No." = '' then
            Rec.CreateNew();
    end;

    var
        GlobalJobsSetup: Record "Jobs Setup";
        ReducedPSPMgt: Codeunit HISReducedPSPMgt;
        GlobalCalledByDistribution: Boolean;
        GlobalOpenFromJobArchived: Boolean;
        GlobalTotalPSPVisible: Boolean;

    procedure GetActivePSPVersion()
    begin
        if Rec.GetFilter("Job No.") <> '' then begin
            if Rec.FindLast() then begin
                Rec.SetRange(Active, true);
                if Rec.FindFirst() then;
                Rec.SetRange(Active);
            end else begin
                Rec."Job Budget Name" := Rec.FindStandardBudget();
                Rec."Version No." := '001';
                Rec.Budgetstatus := Rec.Budgetstatus::"in check";
                Rec.Insert(true);
            end;
        end else
            if not Rec.FindLast() then
                Rec."Job Budget Name" := Rec.FindStandardBudget();
    end;

    local procedure GetPageCaption() PageCaption: Text
    var
        JobsSetup: Record "Jobs Setup";
    begin
        PageCaption := '';
        PageCaption := Rec."Job No.";

        if Rec."Job Budget Name" <> '' then
            PageCaption += ' ∙ ' + Rec."Job Budget Name";

        if Rec."Version No." <> '' then
            PageCaption += ' ∙ ' + Rec."Version No.";

        JobsSetup.Get();
        if JobsSetup."KVSPSA Forecast Active" then begin
            if Rec.Description <> '' then
                PageCaption += ' ∙ ' + Rec.Description;
        end else
            if Rec."Description (Job)" <> '' then
                PageCaption += ' ∙ ' + Rec."Description (Job)";
    end;

    local procedure SetControls()
    var
        Job: Record Job;
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.Get();
        GlobalTotalPSPVisible := (JobsSetup.KVSPSATotalWBSJobBudgetName <> '');
        if Job.Get(Rec."Job No.") then begin
            GlobalOpenFromJobArchived := Job.KVSPSAArchived;
            if GlobalOpenFromJobArchived then
                CurrPage.Editable := false;

            CurrPage.PSPLine.Page.SetOpenFromJobArchived(GlobalOpenFromJobArchived);
        end;
    end;
}
