pageextension 50038 HISJobList extends "Job List"
{
    layout
    {
        modify("KVSPSA Responsibility Center")
        {
            Visible = true;
        }
        addafter("Project Manager")
        {
            field("HISPost. Sales CrM. Amount Adv."; Rec.HISPostSalesCrMAmountAdv) { ApplicationArea = All; }
            field("HISRequest Date"; Rec."HISRequest Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISCreation Date"; Rec."Creation Date") { ApplicationArea = All; }
            field("HISOffer Date"; Rec."HISOffer Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISPlanned Warranty Begin Date"; Rec."HISPlanned Warranty Begin Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISWarranty Begin Date"; Rec."HISWarranty Begin Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISWarranty Duration"; Rec."HISWarranty Duration")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISWarranty End Date"; Rec."HISWarranty End Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISOrder Estimation"; Rec."HISOrder Estimation")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISPriority; Rec.HISPriority)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISBusiness Area"; Rec."HISBusiness Area") { ApplicationArea = All; }
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISQuote Value (LCY)"; Rec."HISQuote Value (LCY)")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISDescription 2"; Rec."Description 2") { ApplicationArea = All; }
            field("HISBudgeted Cost PSP"; Rec."HISBudgeted Cost PSP Active") { ApplicationArea = All; }
            field("HISPurch. Liability w. OH.L1(LCY)"; Rec."HISPurchLiability w OH.L1(LCY)") { ApplicationArea = All; }
            field("HISEnding Date"; Rec."Ending Date") { ApplicationArea = All; }
            field("HISClosing Invoice created"; Rec."KVSPSAClosing Invoice created") { ApplicationArea = All; }
            field("HISClosing Date"; Rec."KVSPSAClosing Date") { ApplicationArea = All; }
            field("HISInvoiced Line Amount (LCY)"; Rec.KVSPSAInvoicedLineAmountLCY) { ApplicationArea = All; }
            field("HISPost. Sales Inv. Amount Adv."; Rec.HISPostSalesInvAmountAdv) { ApplicationArea = All; }

            field(HISTotalPostedSalesAmount; Rec.HISPostSalesInvAmountAdv - Rec.HISPostSalesCrMAmountAdv)
            {
                ApplicationArea = All;
                Caption = 'Posted Sales Adv. Total';
            }
            field(HISBlocked; Rec.Blocked) { ApplicationArea = All; }
            field("HISGlobal Dimension 1 Code"; Rec."Global Dimension 1 Code") { ApplicationArea = All; }

            field(HISKVSKBAMaintenance; Rec.KVSPSAMaintenance) { ApplicationArea = All; }
            field("HISTest Job-Team On Time-Posting"; Rec.KVSPSATestJobTeamOnTimePosting) { ApplicationArea = All; }
            field("HISPSP Job Template Code"; Rec."KVSPSAPSP Job Template Code") { ApplicationArea = All; }
            field("HISBill-to Address"; Rec."Bill-to Address") { ApplicationArea = All; }
            field("HISBill-to Country/Region Code"; Rec."Bill-to Country/Region Code") { ApplicationArea = All; }
            field("HISBill-to City"; Rec."Bill-to City") { ApplicationArea = All; }
            field("HISBill-to Post Code"; Rec."Bill-to Post Code") { ApplicationArea = All; }
            field("HISResponsible Name"; Rec."KVSPSAResponsible Name") { ApplicationArea = All; }
            field("HISPerson Responsible Substitute"; Rec.KVSPSAPersonResponsibleSubstit) { ApplicationArea = All; }
            field("HISResponsible Substitute Name"; Rec.KVSPSAResponsibleSubstitName) { ApplicationArea = All; }
            field("HISUsage Cost (LCY)"; Rec."KVSPSAUsage Cost (LCY)") { ApplicationArea = All; }
            field("HISSell-to Address"; Rec."Sell-to Address") { ApplicationArea = All; }
            field("HISSell-to Country/Region Code"; Rec."Sell-to Country/Region Code") { ApplicationArea = All; }
            field("HISSell-to City"; Rec."Sell-to City") { ApplicationArea = All; }
            field("HISSell-to Post Code"; Rec."Sell-to Post Code") { ApplicationArea = All; }
            field("HISTime Liability (LCY)"; Rec."KVSPSATime Liability (LCY)") { ApplicationArea = All; }
            field("HISPayment Terms Code"; Rec."Payment Terms Code") { ApplicationArea = All; }
            field("HISOrder Date"; Rec."HISOrder Date") { ApplicationArea = All; }
            field(HISOpeningDate; Rec.HISOpeningDate) { ApplicationArea = All; }
            field("HISShipping Date"; Rec."HISShipping Date") { ApplicationArea = All; }
            field("HISPlanned Ending Date"; Rec."HISPlanned Ending Date") { ApplicationArea = All; }
            field("HISPostings Allowed Until"; Rec."HISPostings Allowed Until") { ApplicationArea = All; }
            field("HISJob Loss Reason Code"; Rec."HISJob Loss Reason Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISJob Loss Reason Description"; Rec."HISJob Loss Reason Description")
            {
                ApplicationArea = All;
                DrillDown = false;
                Visible = false;
            }
            field("HISIndividual Field Caption 1"; Rec."HISIndividual Field Caption 1") { ApplicationArea = All; }
            field("HISIndividual Field Value 1"; Rec."HISIndividual Field Value 1")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(1);
            }
            field("HISIndividual Field Caption 2"; Rec."HISIndividual Field Caption 2") { ApplicationArea = All; }
            field("HISIndividual Field Value 2"; Rec."HISIndividual Field Value 2")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(2);
            }
            field("HISIndividual Field Caption 3"; Rec."HISIndividual Field Caption 3") { ApplicationArea = All; }
            field("HISIndividual Field Value 3"; Rec."HISIndividual Field Value 3")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(3);
            }
            field("HISIndividual Field Caption 4"; Rec."HISIndividual Field Caption 4") { ApplicationArea = All; }
            field("HISIndividual Field Value 4"; Rec."HISIndividual Field Value 4")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(4);
            }
            field("HISIndividual Field Caption 5"; Rec."HISIndividual Field Caption 5") { ApplicationArea = All; }
            field("HISIndividual Field Value 5"; Rec."HISIndividual Field Value 5")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(5);
            }
            field("HISIndividual Field Caption 6"; Rec."HISIndividual Field Caption 6") { ApplicationArea = All; }
            field("HISIndividual Field Value 6"; Rec."HISIndividual Field Value 6")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(6);
            }
            field("HISFinal Invoice Created"; Rec."HISFinal Invoice Created")
            {
                ApplicationArea = All;
                Visible = false;
            }

            field("HISDeactivated with Cl. Invoice"; Rec."HISDeactivated with Cl Invoice") { ApplicationArea = All; }
            field("HISJob Proceeds"; Rec."HISJob Proceeds") { ApplicationArea = All; }
            field("HISNo. of Sub Jobs"; Rec."HISNo. of Sub Jobs")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISJob Content"; Rec."HISJob Content")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISJob Phase"; Rec."HISJob Phase")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISStrategy; Rec.HISStrategy)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISPM; Rec.HISPM)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISAT FT"; Rec."HISAT FT")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISAT RGB"; Rec."HISAT RGB")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISHiLIS WMS"; Rec."HISHiLIS WMS")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of FT-Drives"; Rec."HISNo. of FT-Drives")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISStorage Type"; Rec."HISStorage Type")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Pitches"; Rec."HISNo. of Pitches")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of Robots"; Rec."HISNo. of Robots")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISPenalized; Rec.HISPenalized)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISStart of Assembly"; Rec."HISStart of Assembly")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISSOP; Rec.HISSOP)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISDB1; Rec.HISDB1)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISDB2; Rec.HISDB2)
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISNo. of RBG"; Rec."HISNo. of RBG")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
    actions
    {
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
        addafter(History)
        {
            group(HISHoermann)
            {
                Caption = 'Hörmann', Locked = true;

                action(HIS_GuaranteeStatements)
                {
                    ApplicationArea = All;
                    Caption = 'Guarantee Statements';
                    Image = InsuranceRegisters;
                    RunObject = page "HISGuarantee Statement List";
                    RunPageLink = "Job No." = field(filter("No."));
                    RunPageView = sorting("No.");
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
        addafter(CopyJob)
        {
            action(HISCopyJobs)
            {
                ApplicationArea = All;
                Caption = 'Copy multiple Jobs';
                Image = Process;
                RunObject = report "HISCopy Jobs";
            }
        }
        addafter("KVSPSA CreateNewVersion")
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
        addafter("<Action9>")
        {
            group(HISAction50016)
            {
                Caption = 'Hörmann', Locked = true;

                action(HISKVS_CloseJobs)
                {
                    ApplicationArea = All;
                    Caption = 'Complete Jobs/Create Closing Invoice';
                    Image = ChangeStatus;
                    RunObject = report HISCompleteJobsCreateClsgInv;
                    RunPageOnRec = true;
                }
                action(HISExcelExportImport)
                {
                    ApplicationArea = All;
                    Caption = 'Excel Export/Import';
                    Image = Excel;

                    trigger OnAction()
                    var
                        ExcelMappingHeader: Record "HISExcel Mapping Header";
                        RecRef: RecordRef;
                    begin
                        RecRef.GetTable(Rec);
                        ExcelMappingHeader.RunExcelDefinitionWithFilter(Page::"Job Card", RecRef);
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
                    HBPPSAJobPSPCosts: Report "HISHBP PSA Job PSP Costs";
                    NoPSPHeaderFoundMsg: Label 'No PSP Header exists for Job %1', Comment = '%1 = Job Number';
                begin
                    PSAJobPSPHeader.SetRange("Job No.", Rec."No.");
                    if PSAJobPSPHeader.FindLast() then begin
                        PSAJobPSPHeader.SetRecFilter();
                        PSAJobPSPHeader.SetFilter("Date Filter", '%1..%2', CalcDate('<-CQ>', Today), CalcDate('<CQ>', Today));
                        HBPPSAJobPSPCosts.SetTableView(PSAJobPSPHeader);
                        HBPPSAJobPSPCosts.RunModal();
                    end else
                        Message(NoPSPHeaderFoundMsg, Rec."No.");
                end;
            }
        }
        addafter(Action23)
        {
            group(HISAction50012)
            {
                Caption = 'Hörmann', Locked = true;
                action(HISJobReporting)
                {
                    ApplicationArea = All;
                    Caption = 'Job Reporting';
                    Image = "Report";
                    RunPageOnRec = true;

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
                action(HISOrderOpening)
                {
                    ApplicationArea = All;
                    Caption = 'Order opening';
                    Image = "Report";

                    trigger OnAction()
                    var
                        Job: Record Job;
                    begin
                        Rec.TestField("No.");
                        Job := Rec;
                        Job.SetRecFilter();
                        Report.RunModal(Report::HISOrderOpening, true, false, Job);
                    end;
                }
                action(HISRecordCount)
                {
                    ApplicationArea = All;
                    Caption = 'Record Count';
                    Image = Questionaire;

                    trigger OnAction()
                    var
                        NoOfRecordsMsg: Label 'No. of Records in Filter %1: %2';
                    begin
                        Message(NoOfRecordsMsg, Rec.GetFilters, Rec.Count);
                    end;
                }
            }
        }
        addfirst(Category_Report)
        {
            actionref(HISJobReporting_Promoted; HISJobReporting) { }
            actionref(HISDirectoryContrMgt_Promoted; HISDirectoryContrMgt) { }

            actionref(HISOrderOpening_Promoted; HISOrderOpening) { }
        }
        addafter("KVSPSA CreateNewVersion_Promoted")
        {
            actionref(HISForecastCreationBatchPromoted; HISForecastCreationBatch) { }
        }
        // HOER83-101
        addafter("KVSPSA PSP")
        {
            action(HISReducedPSP)
            {
                ApplicationArea = All;
                Caption = 'WBS (Reduced)';
                Image = ResourcePlanning;
                Scope = Repeater;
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
                Scope = Repeater;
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
                Image = ProdBOMMatrixPerVersion;
                Scope = Repeater;
                ToolTip = 'Opens the WBS incl. budget view with the open work packages without recalculating the WBS.';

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
                Scope = Repeater;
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
        addlast(Category_Report)
        {
            actionref(HISJobCosts_Promoted; HISJobCosts) { }
        }
        addlast(Category_Category8)
        {
            actionref(HISProcessForecastWizardPromoted; HISProcessForecastWizard) { }
        }
    }
    views
    {
        addlast
        {
            view(ViewName)
            {
                Caption = 'Hörmann Logistik';
                SharedLayout = false;

                layout
                {
                    modify("HISNo. of Sub Jobs") { Visible = true; }
                    modify("HISJob Content") { Visible = true; }

                    modify("HISJob Phase") { Visible = true; }

                    modify(HISStrategy) { Visible = true; }

                    modify(HISPM) { Visible = true; }

                    modify("HISAT FT") { Visible = true; }

                    modify("HISAT RGB") { Visible = true; }

                    modify("HISHiLIS WMS") { Visible = true; }

                    modify("HISNo. of FT-Drives") { Visible = true; }

                    modify("HISStorage Type") { Visible = true; }

                    modify("HISNo. of Pitches") { Visible = true; }

                    modify("HISNo. of Robots") { Visible = true; }

                    modify(HISPenalized) { Visible = true; }

                    modify("HISStart of Assembly") { Visible = true; }

                    modify(HISSOP) { Visible = true; }

                    modify(HISDB1) { Visible = true; }

                    modify(HISDB2) { Visible = true; }

                    modify("HISNo. of RBG") { Visible = true; }
                }
            }
        }
    }
    var
        TextSubJobExists: Label 'No Jobs are linked to %1.';
}
