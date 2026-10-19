// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-01-20  AnMa    200177341   field "Implementation Type" added
// 2026-02-19  AnMa    200179817   field "Klatt" added 
// 2026-05-19  DaKo    200186880   fields "Application Engineer" + "CAD Designer" added
// 2026-05-19  DaKo    200186880   fields "Application Engineer" + "CAD Designer" added
pageextension 50037 HISJobCard extends "Job Card"
{
    layout
    {
        modify("No.")
        {
            AssistEdit = true;

            trigger OnAssistEdit()
            begin
                if Rec.AssistEditWithoutWriting(xRec) then
                    CurrPage.Update();
            end;
        }
        addlast("KVSPSA Planning")
        {
            field(HISForecastFinished; Rec.HISForecastFinished) { ApplicationArea = All; }
        }
        addafter(Status)
        {
            field(HISLost; Rec.HISLost)
            {
                ApplicationArea = All;

                trigger OnAssistEdit()
                var
                    HISJobStatusBudgetModifCheck: Codeunit HISJobStatusBudgetModifCheck;
                begin
                    HISJobStatusBudgetModifCheck.SetJobLost(Rec);
                end;
            }
        }

        addafter("Project Manager")
        {
            field("HISIndividual Field Caption 1"; Rec."HISIndividual Field Caption 1")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if Rec."HISIndividual Field Caption 1" <> xRec."HISIndividual Field Caption 1" then
                        CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 1"; Rec."HISIndividual Field Value 1") { ApplicationArea = All; }
            field("HISIndividual Field Caption 2"; Rec."HISIndividual Field Caption 2")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if Rec."HISIndividual Field Caption 2" <> xRec."HISIndividual Field Caption 2" then
                        CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 2"; Rec."HISIndividual Field Value 2") { ApplicationArea = All; }
            field("HISIndividual Field Caption 3"; Rec."HISIndividual Field Caption 3")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if Rec."HISIndividual Field Caption 3" <> xRec."HISIndividual Field Caption 3" then
                        CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 3"; Rec."HISIndividual Field Value 3") { ApplicationArea = All; }
            field("HISIndividual Field Caption 4"; Rec."HISIndividual Field Caption 4")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if Rec."HISIndividual Field Caption 4" <> xRec."HISIndividual Field Caption 4" then
                        CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 4"; Rec."HISIndividual Field Value 4") { ApplicationArea = All; }
            field("HISIndividual Field Caption 5"; Rec."HISIndividual Field Caption 5")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if Rec."HISIndividual Field Caption 5" <> xRec."HISIndividual Field Caption 5" then
                        CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 5"; Rec."HISIndividual Field Value 5") { ApplicationArea = All; }
            field("HISIndividual Field Caption 6"; Rec."HISIndividual Field Caption 6")
            {
                ApplicationArea = All;

                trigger OnValidate()
                begin
                    if Rec."HISIndividual Field Caption 6" <> xRec."HISIndividual Field Caption 6" then
                        CurrPage.Update(true);
                end;
            }
            field("HISIndividual Field Value 6"; Rec."HISIndividual Field Value 6") { ApplicationArea = All; }
        }
        addlast("Invoice and Shipping")
        {
            field(HISPartialFinalInvAgreement; Rec.HISPartialFinalInvAgreement) { ApplicationArea = All; }
        }
        addafter(Status)
        {
            field("HISJob Loss Reason Code"; Rec."HISJob Loss Reason Code") { ApplicationArea = All; }
            field("HISJob Loss Reason Description"; Rec."HISJob Loss Reason Description")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISFinal Invoice Created"; Rec."HISFinal Invoice Created") { ApplicationArea = All; }
            field("HISDeactivated with Cl. Invoice"; Rec."HISDeactivated with Cl Invoice") { ApplicationArea = All; }
        }
        addlast(content)
        {
            group(HISHoermannFieldGrp)
            {
                Caption = 'Hörmann', Locked = true;
                Editable = KVSPSAGlobalAllFieldsEditable;

                field("HISBusiness Area"; Rec."HISBusiness Area") { ApplicationArea = All; }
                field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
                {
                    ApplicationArea = All;

                    trigger OnValidate()
                    begin
                        CurrPage.SaveRecord();
                    end;
                }
                field("HISJob Posting in Quote"; Rec."HISJob Posting in Quote") { ApplicationArea = All; }
                field("HISCredit Booking"; Rec."HISCredit Booking") { ApplicationArea = All; }
                field("HISPostings Allowed Until"; Rec."HISPostings Allowed Until")
                {
                    ApplicationArea = All;
                    Editable = not Rec."KVSPSAClosing Invoice created";
                }
                field("HISRequest Date"; Rec."HISRequest Date") { ApplicationArea = All; }
                field("HISOffer Date"; Rec."HISOffer Date") { ApplicationArea = All; }
                field("HISOrder Date"; Rec."HISOrder Date") { ApplicationArea = All; }
                field("HISShipping Date"; Rec."HISShipping Date") { ApplicationArea = All; }
                field(HISOpeningDate; Rec.HISOpeningDate) { ApplicationArea = All; }
                field("HISPlanned Ending Date"; Rec."HISPlanned Ending Date") { ApplicationArea = All; }
                field("HISPlanned Warranty Begin Date"; Rec."HISPlanned Warranty Begin Date") { ApplicationArea = All; }
                field("HISWarranty Begin Date"; Rec."HISWarranty Begin Date") { ApplicationArea = All; }
                field("HISWarranty Duration"; Rec."HISWarranty Duration") { ApplicationArea = All; }
                field("HISWarranty End Date"; Rec."HISWarranty End Date") { ApplicationArea = All; }
                field("HISPrepayment Closing Date"; Rec.HISPrepaymentClosingDate) { ApplicationArea = All; }
                field("HISOrder Estimation"; Rec."HISOrder Estimation") { ApplicationArea = All; }
                field(HISPriority; Rec.HISPriority) { ApplicationArea = All; }
                field("HISPost. Sales Inv. Amount Adv."; Rec.HISPostSalesInvAmountAdv) { ApplicationArea = All; }
                field("HISPost. Sales CrM. Amount Adv."; Rec.HISPostSalesCrMAmountAdv) { ApplicationArea = All; }
                field("HISNo. of archived Purch. Orders"; Rec.HISNoOfArchivedPurchOrders) { ApplicationArea = All; }
                field("HISJob Proceeds"; Rec."HISJob Proceeds") { ApplicationArea = All; }
                field("HISProduct Comm. Grp. Code"; Rec."HISProduct Comm. Grp. Code") { ApplicationArea = All; }
                field("HISCommission Posted (SP)"; Rec."HISCommission Posted (SP)") { ApplicationArea = All; }
                field("HISCommission Posted (SP2)"; Rec."HISCommission Posted (SP2)") { ApplicationArea = All; }
                field("HISAudit Result"; Rec."HISAudit Result") { ApplicationArea = All; }
                field("HISOptional Audit Result"; Rec."HISOptional Audit Result") { ApplicationArea = All; }
                field(HISAdvanceBalance; CalcAdvanceBalance())
                {
                    ApplicationArea = All;
                    AssistEdit = true;
                    Caption = 'Advance Balance';
                    Editable = false;

                    trigger OnAssistEdit()
                    var
                        JobLedgerEntry: Record "Job Ledger Entry";
                        JobsSetup: Record "Jobs Setup";
                        JobLedgerEntryList: Page "Job Ledger Entries";
                    begin
                        JobsSetup.Get();
                        JobLedgerEntry.SetRange("Job No.", Rec."No.");
                        if JobsSetup.HISAdvProdPostingGroupFilter <> '' then
                            JobLedgerEntry.SetFilter("Gen. Prod. Posting Group", JobsSetup.HISAdvProdPostingGroupFilter)
                        else
                            JobLedgerEntry.SetFilter("KVSADVDeposit Code", '<>%1', '');
                        JobLedgerEntryList.SetTableView(JobLedgerEntry);
                        JobLedgerEntryList.RunModal();
                    end;
                }
            }
            group(HISHoermannLogistik)
            {
                Caption = 'Hörmann Logistik', Locked = true;
                Editable = KVSPSAGlobalAllFieldsEditable;
                Visible = HLGFieldVisible;

                field("HISNo. of Sub Jobs"; Rec."HISNo. of Sub Jobs")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                group(HISControl60001)
                {
                    ShowCaption = false;
                    grid(Control60000)
                    {
                        GridLayout = Columns;
                        ShowCaption = false;
                        group(HISControl60002)
                        {
                            ShowCaption = false;
                            field(HISStrategy; Rec.HISStrategy)
                            {
                                ApplicationArea = All;
                                MultiLine = true;
                                Visible = HLGFieldVisible;
                            }
                            field("HISJob Content"; Rec."HISJob Content")
                            {
                                ApplicationArea = All;
                                MultiLine = true;
                                Visible = HLGFieldVisible;
                            }
                        }
                    }
                }
                field("HISPL AT"; Rec."HISPL AT")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISPL AT Name"; Rec."HISPL AT Name")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISPL IT"; Rec."HISPL IT")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISPL IT Name"; Rec."HISPL IT Name")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISApplication Engineer"; Rec."HISApplication Engineer")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISApplication Engineer Name"; Rec."HISApplication Engineer Name")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISCAD Designer"; Rec."HISCAD Designer")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISCAD Designer Name"; Rec."HISCAD Designer Name")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISJob Phase"; Rec."HISJob Phase")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field(HISPM; Rec.HISPM)
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISAT FT"; Rec."HISAT FT")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISAT RGB"; Rec."HISAT RGB")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISHiLIS WMS"; Rec."HISHiLIS WMS")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISNo. of FT-Drives"; Rec."HISNo. of FT-Drives")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISStorage Type"; Rec."HISStorage Type")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISNo. of Pitches"; Rec."HISNo. of Pitches")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISNo. of Robots"; Rec."HISNo. of Robots")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISNo. of Pick-Robots"; Rec."HISNo. of Pick-Robots")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISNo. of AGV"; Rec."HISNo. of AGV")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field(HISPenalized; Rec.HISPenalized)
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISStart of Assembly"; Rec."HISStart of Assembly")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field(HISSOP; Rec.HISSOP)
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field(HISDB1; Rec.HISDB1)
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field(HISDB2; Rec.HISDB2)
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISNo. of RBG"; Rec."HISNo. of RBG")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                field("HISVT Job No."; Rec."HISVT Job No.")
                {
                    ApplicationArea = All;
                    Visible = HLGFieldVisible;
                }
                // Start HIS Ticket#200177341
                field("HISImplementation type"; Rec."HISImplementation type") { ApplicationArea = All; }
                // Stop HIS Ticket#200177341              
                field("HISNo. of Ports"; Rec."HISNo. of Ports") { ApplicationArea = All; }
                field("HISBin Size"; Rec."HISBin Size") { ApplicationArea = All; }
                field("HISERP System Customer"; Rec."HISERP System Customer") { ApplicationArea = All; }
                field("HISGoods in /h"; Rec."HISGoods in /h") { ApplicationArea = All; }
                field("HISPicks /h"; Rec."HISPicks /h") { ApplicationArea = All; }
                field("HISJob Classification"; Rec."HISJob Classification") { ApplicationArea = All; }
                field("HISProtection class"; Rec."HISProtection class") { ApplicationArea = All; }
                field("HISProject risk assessment"; Rec."HISProject risk assessment") { ApplicationArea = All; }
                field("HISInfoSecurity requirement"; Rec."HISInfoSecurity requirement") { ApplicationArea = All; }
                field(HISReplicated; Rec.HISReplicated) { ApplicationArea = All; }
                // Start HIS Ticket#200179817
                field(HISKlatt; Rec.HISKlatt)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                // Stop HIS Ticket#200179817
            }
            group(HISJobReportingFieldGrp)
            {
                Caption = 'Job Reporting';
                Editable = KVSPSAGlobalAllFieldsEditable;

                field("HISQuote Value (LCY)"; Rec."HISQuote Value (LCY)") { ApplicationArea = All; }
            }
        }
    }
    actions
    {
        addafter(History)
        {
            group(HISHoermann)
            {
                Caption = 'Hörmann', Locked = true;
                action(HISHandymanOrders)
                {
                    ApplicationArea = All;
                    Caption = 'Handyman Orders', Comment = 'Zugehörige Handyman-Aufträge';
                    Image = OrderList;

                    trigger OnAction()
                    var
                        InboundOrderHeader: Record "GSG Inbound Order Header";
                        HandymanOrders: Page "HISHandyman Orders";
                    begin
                        InboundOrderHeader.SetRange(MainOrder, Rec."No.");
                        HandymanOrders.SetTableView(InboundOrderHeader);
                        HandymanOrders.RunModal();
                    end;
                }
                action(HISGuaranteeStatements)
                {
                    ApplicationArea = All;
                    Caption = 'Guarantee Statements';
                    Image = InsuranceRegisters;
                    RunObject = page "HISGuarantee Statement List";
                    RunPageLink = "Job No." = field(filter("No."));
                }
                action(HISLinkedJobs)
                {
                    ApplicationArea = All;
                    Caption = 'Linked Jobs';
                    Image = Job;

                    trigger OnAction()
                    var
                        rJob: Record Job;
                    begin
                        rJob.SetRange("KVSPSAExt. Job No.", Rec."No.");
                        if not rJob.FindSet(false) then begin
                            Message(TextSubJobExists, Rec."No.");
                            exit;
                        end;
                        Page.RunModal(Page::"Job List", rJob);
                    end;
                }
                action(HISJobAdditionRates)
                {
                    ApplicationArea = All;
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
        addafter(KVSPSACreateNewVersion)
        {
            action(HISForecastCreationBatch)
            {
                ApplicationArea = All;
                Caption = 'Create Forecast Batch';
                Ellipsis = true;
                Image = CreateLinesFromJob;
                RunObject = report HISCreateJobForecastBatch;
            }
        }
        addlast("KVSPSA Forecast")
        {
            action(HISProcessForecastWizard)
            {
                ApplicationArea = All;
                Caption = 'Process Forecast';
                Image = Forecast;

                trigger OnAction()
                begin
                    Rec.HISStartForecastProcess();

                    CurrPage.Update(false);
                end;
            }
        }
        addafter(Action26)
        {
            group(HISAction50021)
            {
                Caption = 'Hörmann', Locked = true;
                action(HISSetLoss)
                {
                    ApplicationArea = All;
                    Caption = 'Enter Job Loss';
                    Image = CloseDocument;

                    trigger OnAction()
                    var
                        HISJobStatusBudgetModifCheck: Codeunit HISJobStatusBudgetModifCheck;
                    begin
                        HISJobStatusBudgetModifCheck.SetJobLost(Rec);
                    end;
                }
                action(HISCopyJob)
                {
                    ApplicationArea = All;
                    Caption = 'Copy Job';
                    Image = Copy;

                    trigger OnAction()
                    var
                        JobLoc: Record Job;
                        CopyJobLoc: Report "HISCopy Job";
                    begin
                        JobLoc.SetRange("No.", Rec."No.");
                        CopyJobLoc.SetTableView(JobLoc);
                        CopyJobLoc.RunModal();
                    end;
                }
                action(HISCopyJobs)
                {
                    ApplicationArea = All;
                    Caption = 'Copy multiple Jobs';
                    Image = Process;
                    RunObject = report "HISCopy Jobs";
                }
                action(HISNewAudit)
                {
                    ApplicationArea = All;
                    Caption = 'New Audit';
                    Image = Answers;

                    trigger OnAction()
                    var
                        AuditMgt: Codeunit "HISNew Audit Management";
                    begin
                        AuditMgt.CreateAuditFct(Enum::HISAuditType::Job, Rec."No.", Enum::HISAuditDocumentType::Empty, '', '', Rec."Starting Date", Rec."No.");
                    end;
                }
                action(HISExcelExportImport)
                {
                    ApplicationArea = All;
                    Caption = 'Excel Export/Import';
                    Image = Excel;

                    trigger OnAction()
                    var
                        ExcelMappingHeader: Record "HISExcel Mapping Header";
                    begin
                        ExcelMappingHeader.RunExcelDefinition(Page::"Job Card");
                    end;
                }
            }
        }
        addafter("Send Job Quote")
        {
            action(HISJobCosts)
            {
                ApplicationArea = All;
                Caption = 'Job Costs';
                Image = "Report";

                trigger OnAction()
                var
                    PSAJobPSPHeader: Record KVSPSAJobPSPHeader;
                    RepJobPSPCosts: Report "HISHBP PSA Job PSP Costs";
                begin
                    PSAJobPSPHeader.SetRange("Job No.", Rec."No.");
                    if PSAJobPSPHeader.FindLast() then begin
                        PSAJobPSPHeader.SetRecFilter();
                        PSAJobPSPHeader.SetFilter("Date Filter", 'Q');
                        RepJobPSPCosts.SetTableView(PSAJobPSPHeader);
                        RepJobPSPCosts.RunModal();
                    end else
                        Message(HISText001, Rec."No.");
                end;
            }
            group(HISAction50007)
            {
                Caption = 'Hörmann', Locked = true;
                action(HISJobReporting)
                {
                    ApplicationArea = All;
                    Caption = 'Job Reporting';
                    Image = "Report";

                    trigger OnAction()
                    var
                        JobReportingMgt: Codeunit HISJobReportingMgt;
                    begin
                        JobReportingMgt.PrintJobReporting(Rec);
                    end;
                }
                action(HISDirectoryContrMgt)
                {
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Project label construction folder';
                    Image = "Report";

                    trigger OnAction()
                    var
                        JobReportingMgt: Codeunit HISJobReportingMgt;
                    begin
                        JobReportingMgt.PrintProjectLblConstrFolder(Rec);
                    end;
                }
                action(HISOrderOpening)
                {
                    ApplicationArea = All;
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
                action(HISCreateJobShipment)
                {
                    ApplicationArea = All;
                    Caption = 'Create Job Shipment';
                    Image = CreateDocument;

                    trigger OnAction()
                    begin
                        Rec.CreateJobShipment(Rec);
                    end;
                }
            }
        }
        // HOER83-101
        addafter("KVSPSA PSP")
        {
            action(HISReducedPSP)
            {
                ApplicationArea = All;
                Caption = 'WBS (Reduced)';
                Image = ResourcePlanning;
                ToolTip = 'Opens the WBS without recalculating it. The values are read in a few grouped queries when the page is opened.';

                trigger OnAction()
                var
                    ReducedPSPMgt: Codeunit HISReducedPSPMgt;
                begin
                    ReducedPSPMgt.ShowReducedPSP(Rec);
                end;
            }
        }
        addafter("KVSPSA PSPWithBudgetOpenWorkPackage")
        {
            action(HISReducedPSPWithBudget)
            {
                ApplicationArea = All;
                Caption = 'WBS Incl. Budget View (Reduced)';
                Image = ProdBOMMatrixPerVersion;
                ToolTip = 'Opens the WBS incl. budget view without recalculating the WBS. The values are read in a few grouped queries when the page is opened.';

                trigger OnAction()
                var
                    ReducedPSPMgt: Codeunit HISReducedPSPMgt;
                begin
                    ReducedPSPMgt.ShowReducedPSPWithBudget(Rec, false);
                end;
            }
            action(HISReducedPSPWithBudgetOpenWP)
            {
                ApplicationArea = All;
                Caption = 'WBS Incl. Budget (Open WPs, Reduced)';
                Enabled = not KVSPSAGlobalOpenFromJobArchived;
                Image = ProdBOMMatrixPerVersion;
                ToolTip = 'Opens the WBS incl. budget view with the open work packages without recalculating the WBS.';
                Visible = not KVSPSAGlobalOpenFromJobArchived;

                trigger OnAction()
                var
                    ReducedPSPMgt: Codeunit HISReducedPSPMgt;
                begin
                    ReducedPSPMgt.ShowReducedPSPWithBudget(Rec, true);
                end;
            }
            action(HISPSPWithBudgetNoFlowFields)
            {
                ApplicationArea = All;
                Caption = 'WBS Incl. Budget View (without FlowFields)';
                Image = ProdBOMMatrixPerVersion;
                ToolTip = 'Opens the WBS incl. budget view without recalculating the WBS and without the columns that are calculated from entries and documents.';

                trigger OnAction()
                var
                    ReducedPSPMgt: Codeunit HISReducedPSPMgt;
                begin
                    ReducedPSPMgt.ShowPSPWithBudgetNoFlowFields(Rec);
                end;
            }
        }
        addafter("KVSPSA PSP_Promoted")
        {
            actionref(HISReducedPSP_Promoted; HISReducedPSP) { }
        }
        addafter("KVSPSA PSPWithBudget_Promoted")
        {
            actionref(HISReducedPSPWithBudget_Promoted; HISReducedPSPWithBudget) { }
            actionref(HISPSPWithBudgetNoFlowFields_Promoted; HISPSPWithBudgetNoFlowFields) { }
        }
        addlast(Category_Process)
        {
            actionref(HISLinkedJobs_Promoted; HISLinkedJobs) { }
            actionref(HISJobAdditionRates_Promoted; HISJobAdditionRates) { }
            actionref(HISCopyJob_Promoted; HISCopyJob) { }
        }
        addfirst(Category_Report)
        {
            actionref(HISJobReporting_Promoted; HISJobReporting) { }
            actionref(HISDirectoryContrMgt_Promoted; HISDirectoryContrMgt) { }
            actionref(HISProjectLabelConstr_Promoted; HISProjectLabelConstr) { }
            actionref(HISOrderOpening_Promoted; HISOrderOpening) { }
            actionref(HISCreateJobShipment_Promoted; HISCreateJobShipment) { }
        }
        addlast(Category_Report)
        {
            actionref(HISJobCosts_Promoted; HISJobCosts) { }
        }
        addlast(Category_Category10)
        {
            actionref(HISProcessForecastWizardPromoted; HISProcessForecastWizard) { }
        }
    }
    trigger OnOpenPage()
    begin
        SetHLGFieldsVisible();
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        SkipPageClosingConfirm := true;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        CloseActionLoc: Action;
    begin
        CloseActionLoc := CloseAction;
        exit(HandleUserInteractionOnClosePage(CloseActionLoc));
    end;

    var
        GlobalJobsSetup: Record "Jobs Setup";
        HasGotJobsSetup: Boolean;
        HLGFieldVisible: Boolean;
        SkipPageClosingConfirm: Boolean;
        HISText001: Label 'No PSP Header exists for Job %1';
        TextSubJobExists: Label 'No Jobs are linked to %1.';

    local procedure CalcAdvanceBalance(): Decimal
    var
        JobLedgerEntry: Record "Job Ledger Entry";
    begin
        // HOER46-339: the field is evaluated on every page refresh; the setup is read once per page instance
        // and the sum is covered by key HISKey2 on the job ledger entry (Job No., Gen. Prod. Posting Group).
        if Rec."No." = '' then
            exit(0);

        if not HasGotJobsSetup then begin
            GlobalJobsSetup.Get();
            HasGotJobsSetup := true;
        end;

        JobLedgerEntry.SetRange("Job No.", Rec."No.");
        if GlobalJobsSetup.HISAdvProdPostingGroupFilter <> '' then
            JobLedgerEntry.SetFilter("Gen. Prod. Posting Group", '%1', GlobalJobsSetup.HISAdvProdPostingGroupFilter)
        else
            JobLedgerEntry.SetFilter("KVSADVDeposit Code", '<> %1', '');

        JobLedgerEntry.CalcSums("Line Amount (LCY)");
        exit(JobLedgerEntry."Line Amount (LCY)");
    end;

    local procedure HandleUserInteractionOnClosePage(var CloseAction: Action): Boolean
    var
        JobsSetup: Record "Jobs Setup";
        PSAMandatoryFieldsLibLoc: Codeunit "KVSPSA Mandatory Fields Lib";
        C_ClosePageConfirm: Label 'Do you want to finish project maintenance?';
    begin
        if SkipPageClosingConfirm then
            exit(true);

        if CloseAction <> Action::OK then
            exit(true);

        JobsSetup.Get();

        if not JobsSetup."HISConfRelease Close Job Card" then
            exit(true);

        if Rec.KVSPSAMaintenance <> Rec.KVSPSAMaintenance::"In Progress" then
            exit(true);

        if Confirm(C_ClosePageConfirm, false) then begin
            PSAMandatoryFieldsLibLoc.FinishJob(Rec);
            if Rec.KVSPSAStatusCheckingMandFields = Rec.KVSPSAStatusCheckingMandFields::Incomplete then
                exit(false);

            CurrPage.Editable(false);
            exit(true);
        end;
        exit(true);
    end;

    local procedure SetHLGFieldsVisible()
    var
        JobSetup: Record "Jobs Setup";
    begin
        JobSetup.Get();
        HLGFieldVisible := JobSetup."HISUse HLG Job Fields";
    end;
}
