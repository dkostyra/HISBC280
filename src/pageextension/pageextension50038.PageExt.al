pageextension 50038 HISpageextension50038 extends "Job List"
{
    // #1..25
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     39           Add "Outline Agreement No."
    //                         51           Add Quote Value (LCY), Print Job Reporting
    //                         136          New Fields Added:
    //                                      - "Description 2"
    //                                      - "Sell-to Customer No."
    //                                      - "Sell-to Contact No."
    //                                      - "Sell-to Name"
    //                                      - "Person Responsible"
    //                                      - "Salesperson Code"
    //                                      - "Salesperson Name"
    //                                      - "Search Description"
    //                                      - "Planning Direction"
    //                                      - "Fixed Starting Date"
    //                                      - "Fixed Ending date"
    //                                      - "Ending Date On Order"
    //                                      - "Active Job Budget Name"
    //                                      - "Active Version No."
    //                                      - "No Transfer To TempVision"
    //                                      - "Outline Agreement No."
    //                                      - "Quote Value (LCY)"
    //                                      - "Description 2"
    //                                      - "Budgeted Cost PSP"
    //                                      - "Purch. Liability w. OH.L1(LCY)"
    //                                      - "Ending Date"
    //                                      - "Invoiced Line Amount (LCY)"
    //                                      - Blocked
    //                                      - "Global Dimension 1 Code"
    //                                      - Maintenance
    //                                      - "Test Job-Team On Time-Posting"
    //                                      - "PSP Job Template Code"
    //                                      - "Bill-to Address"
    //                                      - "Bill-to Country/Region Code"
    //                                      - "Bill-to City"
    //                                      - "Bill-to Post Code"
    //                                      - "Responsible Name"
    //                                      - "Person Responsible Substitute"
    //                                      - "Responsible Substitute Name"
    //                                      - "Usage Cost (LCY)"
    //                                      - "Sell-to Address"
    //                                      - "Sell-to Country/Region Code"
    //                                      - "Sell-to City"
    //                                      - "Sell-to Post Code"
    //                                      - "Time Liability (LCY)"
    //                                      - "Payment Terms Code"
    //                         153          Show Job Loss Reason + Description
    //                         172          added Action: DirectoryContrMgt
    //                         173          added Action: ProjectLabelConstr
    //                         171          new Action "OrderOpening"
    //                         38           New Function for Job List PSA
    //                         281          New Field "Final Invoice Created" (Boolean)
    //                         540          New Action added: <Report Compl. Jobs/Create Clsg>
    //                         815/HIS009   Show new Fields "Job Proceeds", "Post. Sales Inv. Amount Adv."
    //                         1055         new field 50601 Deactivated with Cl. Invoice (Boolean)
    //                         1159         HIS002
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS044  2020-01-20  DAKO    100049059    New PageAction LinkedJobs
    // 002 HIS072  2020-04-21  DAKO    100053899    New Field "Creation Date"
    // 003 HIS102  2020-07-31  DAKO    KT1082/83    New Fields "Warranty Begin Date", "Warranty End Date", "Warranty Duration", "Planned Warranty Begin Date", "Priority", "Order Estimation"
    // 004 HIS105  2020-08-11  DAKO                 New PageAction "Excel Export/Import"
    // 005 HIS108  2020-08-11  DAKO    100058059    New Fields "Request Date", "Offer Date"
    // 006 HIS121  2020-09-10  DAKO    100059500    New Field "Post. Sales CrM. Amount Adv."
    // 007 HIS260  2021-05-17  DAKO    200050698    Missing Hörmann Fields inserted
    // 010 HIS317  2021-09-01  DAKO    200053195    New PageAction "Guarantee Statements"
    // 011 HIS     2022-07-14  DAKO                 New PageActions "Job Costs", "Record Count"
    // 012 HIS     2022-10-19  DAKO                 New Field "business Area"
    // 013 HIS     2022-10-25  DAKO                 Action "Job Reporting" corrected
    // 014 HIS     2022-10-27  DAKO                 Field "Job Proceeds" Visible = TRUE
    // 015         2023-02-16  HHX24    HOER46-24   New PageAction "DMS-Qeury"
    // 016 HIS     2023-07-11  DAKO                 New Fields "Closing Date", "Closing Invoice created"
    // 017 HIS     2023-12-07  DAKO                 New Field "Postings Allowed Until"
    layout
    {
        addafter("Project Manager")
        {
            field("HISPost. Sales CrM. Amount Adv."; "Post. Sales CrM. Amount Adv.")
            {
                Caption = 'Post. Sales CrM. Amount Adv.';
            }
            field("HISRequest Date"; "Request Date")
            {
                Visible = false;
            }
            field("HISCreation Date"; "Creation Date")
            {
                Description = 'HIS New';
            }
            field("HISOffer Date"; "Offer Date")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISPlanned Warranty Begin Date"; "Planned Warranty Begin Date")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISWarranty Begin Date"; "Warranty Begin Date")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISWarranty Duration"; "Warranty Duration")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISWarranty End Date"; "Warranty End Date")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISOrder Estimation"; "Order Estimation")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field(HISPriority; Priority)
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISBusiness Area"; "Business Area")
            {
            }
            field("HISOutline Agreement No."; "Outline Agreement No.")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQuote Value (LCY)"; "Quote Value (LCY)")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISDescription 2"; "Description 2")
            {
                Description = 'KVS New';
            }
            field("HISBudgeted Cost PSP"; "Budgeted Cost PSP")
            {
                Description = 'KVS New';
            }
            field("HISPurch. Liability w. OH.L1(LCY)"; "Purch. Liability w. OH.L1(LCY)")
            {
                Description = 'KVS New';
            }
            field("HISEnding Date"; "Ending Date")
            {
                Description = 'KVS New';
            }
            field("HISClosing Invoice created"; "Closing Invoice created")
            {
            }
            field("HISClosing Date"; "Closing Date")
            {
            }
            field("HISInvoiced Line Amount (LCY)"; "Invoiced Line Amount (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPost. Sales Inv. Amount Adv."; "Post. Sales Inv. Amount Adv.")
            {
                Description = 'KVS New';
            }
            field(HISTotalPostedSalesAmount; "Post. Sales Inv. Amount Adv." - "Post. Sales CrM. Amount Adv.")
            {
                Caption = 'Posted Sales Adv. Total';
                Description = 'KVS New';
            }
            field(HISBlocked; Blocked)
            {
                Description = 'KVS New';
            }
            field("HISGlobal Dimension 1 Code"; "Global Dimension 1 Code")
            {
                Description = 'KVS New';
            }
            field(HISMaintenance; Maintenance)
            {
                Description = 'KVS New';
            }
            field("HISTest Job-Team On Time-Posting"; "Test Job-Team On Time-Posting")
            {
                Description = 'KVS New';
            }
            field("HISPSP Job Template Code"; "PSP Job Template Code")
            {
                Description = 'KVS New';
            }
            field("HISBill-to Address"; "Bill-to Address")
            {
                Description = 'KVS New';
            }
            field("HISBill-to Country/Region Code"; "Bill-to Country/Region Code")
            {
                Description = 'KVS New';
            }
            field("HISBill-to City"; "Bill-to City")
            {
                Description = 'KVS New';
            }
            field("HISBill-to Post Code"; "Bill-to Post Code")
            {
                Description = 'KVS New';
            }
            field("HISResponsible Name"; "Responsible Name")
            {
                Description = 'KVS New';
            }
            field("HISPerson Responsible Substitute"; "Person Responsible Substitute")
            {
                Description = 'KVS New';
            }
            field("HISResponsible Substitute Name"; "Responsible Substitute Name")
            {
                Description = 'KVS New';
            }
            field("HISUsage Cost (LCY)"; "Usage Cost (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISSell-to Address"; "Sell-to Address")
            {
                Description = 'KVS New';
            }
            field("HISSell-to Country/Region Code"; "Sell-to Country/Region Code")
            {
                Description = 'KVS New';
            }
            field("HISSell-to City"; "Sell-to City")
            {
                Description = 'KVS New';
            }
            field("HISSell-to Post Code"; "Sell-to Post Code")
            {
                Description = 'KVS New';
            }
            field("HISTime Liability (LCY)"; "Time Liability (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPayment Terms Code"; "Payment Terms Code")
            {
                Description = 'KVS New';
            }
            field("HISOrder Date"; "Order Date")
            {
                Description = 'KVS New';
            }
            field("HISShipping Date"; "Shipping Date")
            {
                Description = 'KVS New';
            }
            field("HISPlanned Ending Date"; "Planned Ending Date")
            {
                Description = 'KVS New';
            }
            field("HISPostings Allowed Until"; "Postings Allowed Until")
            {
            }
            field("HISJob Loss Reason Code"; "Job Loss Reason Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISJob Loss Reason Description"; "Job Loss Reason Description")
            {
                Description = 'KVS New';
                DrillDown = false;
                Visible = false;
            }
            field("HISIndividual Field Caption 1"; "Individual Field Caption 1")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 1"; "Individual Field Value 1")
            {
                CaptionClass = GetIndividualFieldCaption2(1);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 2"; "Individual Field Caption 2")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 2"; "Individual Field Value 2")
            {
                CaptionClass = GetIndividualFieldCaption2(2);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 3"; "Individual Field Caption 3")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 3"; "Individual Field Value 3")
            {
                CaptionClass = GetIndividualFieldCaption2(3);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 4"; "Individual Field Caption 4")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 4"; "Individual Field Value 4")
            {
                CaptionClass = GetIndividualFieldCaption2(4);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 5"; "Individual Field Caption 5")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 5"; "Individual Field Value 5")
            {
                CaptionClass = GetIndividualFieldCaption2(5);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 6"; "Individual Field Caption 6")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 6"; "Individual Field Value 6")
            {
                CaptionClass = GetIndividualFieldCaption2(6);
                Description = 'KVS New';
            }
            field("HISFinal Invoice Created"; "Final Invoice Created")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISDeactivated with Cl. Invoice"; "Deactivated with Cl. Invoice")
            {
                Description = 'KVS New';
            }
            field("HISJob Proceeds"; "Job Proceeds")
            {
            }
            field("HISNo. of Sub Jobs"; "No. of Sub Jobs")
            {
                Visible = HLGFieldVisible;
            }
            field("HISJob Content"; "Job Content")
            {
                Visible = HLGFieldVisible;
            }
            field("HISJob Phase"; "Job Phase")
            {
                Visible = HLGFieldVisible;
            }
            field(HISStrategy; Strategy)
            {
                Visible = HLGFieldVisible;
            }
            field(HISPM; PM)
            {
                Visible = HLGFieldVisible;
            }
            field("HISAT FT"; "AT FT")
            {
                Visible = HLGFieldVisible;
            }
            field("HISAT RGB"; "AT RGB")
            {
                Visible = HLGFieldVisible;
            }
            field("HISHiLIS WMS"; "HiLIS WMS")
            {
                Visible = HLGFieldVisible;
            }
            field("HISNo. of FT-Drives"; "No. of FT-Drives")
            {
                Visible = HLGFieldVisible;
            }
            field("HISStorage Type"; "Storage Type")
            {
                Visible = HLGFieldVisible;
            }
            field("HISNo. of Pitches"; "No. of Pitches")
            {
                Visible = HLGFieldVisible;
            }
            field("HISNo. of Robots"; "No. of Robots")
            {
                Visible = HLGFieldVisible;
            }
            field(HISPenalized; Penalized)
            {
                Visible = HLGFieldVisible;
            }
            field("HISStart of Assembly"; "Start of Assembly")
            {
                Visible = HLGFieldVisible;
            }
            field(HISSOP; SOP)
            {
                Visible = HLGFieldVisible;
            }
            field(HISDB1; DB1)
            {
                Visible = HLGFieldVisible;
            }
            field(HISDB2; DB2)
            {
                Visible = HLGFieldVisible;
            }
            field("HISNo. of RBG"; "No. of RBG")
            {
                Visible = HLGFieldVisible;
            }
        }
    }
    actions
    {
        addafter(History)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Description = 'KVS New';
                action(HIS_GuaranteeStatements)
                {
                    Caption = 'Guarantee Statements';
                    Description = 'HIS New';
                    Image = InsuranceRegisters;
                    RunObject = Page "Guarantee Statement List";
                    RunPageLink = "Job No." = FIELD (FILTER ("No."));
                    RunPageView = SORTING ("No.");
                }
                action(HISLinkedJobs)
                {
                    Caption = 'Linked Jobs';
                    Description = 'HIS New';
                    Image = Job;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    var
                        rJob: Record Job;
                    begin
                        // HIS044.dako++
                        rJob.SetRange("Ext. Job No.", "No.");
                        if not rJob.FindSet(false) then begin
                            Message(TextSubJobExists, "No.");
                            exit;
                        end;
                        PAGE.RunModal(PAGE::"Job List", rJob);
                        // HIS044.dako--
                    end;
                }
                action(HISKVS_JobAdditionRates)
                {
                    Caption = 'Job Addition Rates';
                    Enabled = false;
                    Image = LineDiscount;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;
                    RunObject = Page "Job Addition Rates";
                    RunPageLink = "Job No." = FIELD ("No.");
                    RunPageView = SORTING ("Responsibility Center", "Job No.", "Addition Code", "Gen. Product Posting Group", "Starting Date");
                    Visible = false;
                }
            }
        }
        addafter(CopyJob)
        {
            action("HISCopy Jobs")
            {
                Caption = 'Copy multiple Jobs';
                Image = Process;
                RunObject = Report "Copy Jobs";
            }
        }
        addafter("<Action9>")
        {
            group(HISAction50016)
            {
                Caption = 'Hörmann';
                Description = 'KVS New';
                action(HISPSPSales)
                {
                    Caption = 'PSP Sales';
                    Image = Sales;

                    trigger OnAction()
                    begin
                        // START KVS001.stw
                        ShowPSPSales;
                        // STOP KVS001.stw
                    end;
                }
                action(HISKVS_CloseJobs)
                {
                    Caption = 'Complete Jobs/Create Closing Invoice';
                    Description = 'KVS New';
                    Image = ChangeStatus;
                    RunObject = Report "Compl. Jobs/Create Clsg Inv.";
                    RunPageOnRec = true;
                }
                action("HISExcel Export/Import")
                {
                    Caption = 'Excel Export/Import';
                    Description = 'HIS New';
                    Image = Excel;

                    trigger OnAction()
                    var
                        irExcelMapHeader: Record "Excel Mapping Header";
                        iExcelMapList: Page "Excel Mapping List";
                    begin
                        // HIS105.DAKO++
                        FilterGroup(0);
                        irExcelMapHeader.SetRange("Page ID", PAGE::"Job Card");
                        irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                        FilterGroup(2);
                        if not irExcelMapHeader.FindFirst then
                            Error(TextErrExcelMap);
                        iExcelMapList.SetTableView(irExcelMapHeader);
                        iExcelMapList.RunModal;
                        // HIS105.DAKO--
                    end;
                }
                action(HISDMSSearch)
                {
                    Caption = 'DMS global search';
                    Image = ViewDocumentLine;
                    Promoted = false;

                    trigger OnAction()
                    var
                        HitlistByButtonLoc: Page HitlistByButton;
                        ECMBridgeSetupLoc: Record "ECMBridge Setup";
                    begin
                        // Start KVS015.hhx24
                        Clear(HitlistByButtonLoc);
                        ECMBridgeSetupLoc.Get;
                        HitlistByButtonLoc.InitECMBridge(TableName, GetPosition(false), ECMBridgeSetupLoc.FieldMapGlobalSearch);
                        HitlistByButtonLoc.Run;
                        // Stop KVS015.hhx24
                    end;
                }
            }
        }
        addafter("Send Job Quote")
        {
            action("HISJob Costs")
            {
                Caption = 'Job Costs';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                var
                    PSAJobPSPHeader: Record "PSA Job PSP-Header";
                    RP50075: Report "HBP PSA Job PSP Costs";
                begin
                    PSAJobPSPHeader.SetRange("Job No.", "No.");
                    if PSAJobPSPHeader.FindLast then begin
                        PSAJobPSPHeader.SetRecFilter;
                        PSAJobPSPHeader.SetFilter("Date Filter", 'Q');  // HIS.DAKO
                        RP50075.SetTableView(PSAJobPSPHeader);
                        RP50075.RunModal;
                    end else
                        Message(HISText001, "No.");
                end;
            }
        }
        addafter(Action23)
        {
            group(HISAction50012)
            {
                Caption = 'Hörmann';
                action(HISJobReporting)
                {
                    Caption = 'Job Reporting';
                    Description = 'KVS New';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                    RunPageOnRec = true;
                }
                action(HISDirectoryContrMgt)
                {
                    Caption = 'Directory Folder Construction Management';
                    Description = 'KVS New';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
                action(HISProjectLabelConstr)
                {
                    Caption = 'Project label construction folder';
                    Description = 'KVS New';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
                action(HISOrderOpening)
                {
                    Caption = 'Order opening';
                    Description = 'KVS New';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        JobLoc: Record Job;
                    begin
                        // START KVS001.stw
                        TestField("No.");
                        JobLoc := Rec;
                        JobLoc.SetRecFilter;
                        REPORT.RunModal(REPORT::"Order Opening", true, false, JobLoc);
                        // STOP KVS001.stw
                    end;
                }
                action("HISRecord Count")
                {
                    Caption = 'Record Count';
                    Image = Questionaire;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";

                    trigger OnAction()
                    var
                        NoOfRecordsMsg: Label 'No. of Records in Filter %1: %2';
                    begin
                        Message(NoOfRecordsMsg, GetFilters, Count);
                    end;
                }
            }
        }
    }

    var
        TextSubJobExists: Label 'No Jobs are linked to %1.';
        TextErrExcelMap: Label 'No Excel Mapping Definitions found.';
        HISText001: Label 'No PSP Header exists for Job %1';
        _HISV_: Boolean;
        HLGFieldVisible: Boolean;


        //Unsupported feature: Code Insertion on "OnOpenPage".

        //trigger OnOpenPage()
        //begin
        /*
        // HIS.DAKO++
        SetHLGFieldsVisible;
        // HIS.DAKO--
        */
        //end;

    local procedure _HIS_()
    begin
    end;

    local procedure SetHLGFieldsVisible()
    var
        JobSetup: Record "Jobs Setup";
    begin
        // HIS.DAKO++
        JobSetup.Get;
        HLGFieldVisible := JobSetup."Use HLG Job Fields";
        // HIS.DAKO--
    end;
}

