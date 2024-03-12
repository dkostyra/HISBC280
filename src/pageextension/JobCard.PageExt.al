// ToDo : ECM Integration
pageextension 50037 "HISJob Card" extends "Job Card"
{
    // #1..28
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     38           IndividualFields
    //                         39           Add "Outline Agreement No." - in Invoicing Tab
    //                         51           Add Quote Value (LCY), Print Job Reporting
    //                         70           AssistButton for No.
    //                         102          Add "Job Posting IN Quote" to Register "Posting"
    //                         153          Show Job Loss Reason + Description
    //                         172          added Action: DirectoryContrMgt
    //                         173          added Action: ProjectLabelConstr
    //                         171          new Action "OrderOpening"
    //                         174          new action "CreateJobShipment"
    //                         281          New Field "Final Invoice Created"
    //                         528          New Action: CopyJob
    //                         601          confirm close page if mandatory fields must be checked
    //                         540          New Field: "Postings allowed until"
    //                         601          Bugfix on close page after delete
    //                                      - Global Variables added: _KVSV_, SkipPageClosingConfirm
    //                         1055         new field 50601 Deactivated with Cl. Invoice (Boolean)
    //                         1093         Implement HIS002
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS044  2020-01-20  DAKO    100049059    New PageAction LinkedJobs
    // ** 002 HIS061  2020-02-06  DAKO    100049059    New Field "No. of Sub Jobs"
    // 003 HIS102  2020-07-31  DAKO    KT1082/83    New Fields "Warranty Begin Date", "Warranty End Date", "Warranty Duration", "Planned Warranty Begin Date", "Priority", "Order Estimation"
    // 004 HIS105  2020-08-11  DAKO                 New PageAction "Excel Export/Import"
    // 005 HIS108  2020-08-11  DAKO    100058059    New Fields "Request Date", "Offer Date"
    // 006 HIS140  2020-12-01  DAKO    HIS140       New Action "New Audit"
    // 007 HIS206  2021-02-12  DAKO    200045731    New Fields "Order Date", "Shipping Date", "Planned Ending Date"
    // 008 HIS273  2021-06-14  DAKO    200051797    New Field "Business Area"
    // 009 HIS284  2021-06-15  DAKO    200051037    New Field "Credit Booking"
    // 010 HIS317  2021-09-01  DAKO    200053195    New PageAction "Guarantee Statements"
    // 011 HIS     2021-11-10  DAKO    (mr 539)     ECM Bridge
    // 011 HIS     2022-07-14  DAKO                 New PageActions "Job Costs", "Record Count"
    // 012 HHX24   2023-02-16  HHX24   HOER46-24    New PageAction "DMS Global-Search"
    // 013 HIS     2023-03-02  DAKO                 New Field "Product Comm. Grp. Code", "Commission Posted (SP)" + (SP2)
    // 014 HIS     2023-07-10  DAKO                 New Fields for Audit Result
    // 015 HIS     2023-07-18  DAKO                 New Field "Job Classification"
    // 016 HIS     2023-09-06  DAKO                 New Fields "PL AT", "PL AT Name", "PL IT", "PL IT Name"
    layout
    {
        modify("No.")
        {
            AssistEdit = true;
            Description = 'KVS AssistEdit True';
        }

        //Unsupported feature: Code Modification on ""No."(Control 2).OnAssistEdit".

        //trigger "(Control 2)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if AssistEdit(xRec) then
          CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        // START KVS001.stw
        if AssistEditWithoutWriting(xRec) then begin
          CurrPage.Update(true);
        end;
        // IF AssistEdit(xRec) THEN
        //   CurrPage.UPDATE;
        // STOP KVS001.stw
        */
        //end;
        addafter(status)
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
        addafter("Search Description")
        {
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
        }
        addafter("Project Manager")
        {
            field("HISIndividual Field Caption 1"; Rec."HISIndividual Field Caption 1")
            {
                ApplicationArea = All;
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if Rec."HISIndividual Field Caption 1" <> xRec."HISIndividual Field Caption 1" then
                        CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 1"; Rec."HISIndividual Field Value 1")
            {
                ApplicationArea = All;
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 2"; Rec."HISIndividual Field Caption 2")
            {
                ApplicationArea = All;
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if Rec."HISIndividual Field Caption 2" <> xRec."HISIndividual Field Caption 2" then
                        CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 2"; Rec."HISIndividual Field Value 2")
            {
                ApplicationArea = All;
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 3"; Rec."HISIndividual Field Caption 3")
            {
                ApplicationArea = All;
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if Rec."HISIndividual Field Caption 3" <> xRec."HISIndividual Field Caption 3" then
                        CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 3"; Rec."HISIndividual Field Value 3")
            {
                ApplicationArea = All;
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 4"; Rec."HISIndividual Field Caption 4")
            {
                ApplicationArea = All;
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if Rec."HISIndividual Field Caption 4" <> xRec."HISIndividual Field Caption 4" then
                        CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 4"; Rec."HISIndividual Field Value 4")
            {
                ApplicationArea = All;
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 5"; Rec."HISIndividual Field Caption 5")
            {
                ApplicationArea = All;
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if Rec."HISIndividual Field Caption 5" <> xRec."HISIndividual Field Caption 5" then
                        CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 5"; Rec."HISIndividual Field Value 5")
            {
                ApplicationArea = All;
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 6"; Rec."HISIndividual Field Caption 6")
            {
                ApplicationArea = All;
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if Rec."HISIndividual Field Caption 6" <> xRec."HISIndividual Field Caption 6" then
                        CurrPage.Update(true);
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 6"; Rec."HISIndividual Field Value 6")
            {
                ApplicationArea = All;
                Description = 'KVS';
            }
        }
        addafter(Status)
        {
            field("HISJob Loss Reason Code"; Rec."HISJob Loss Reason Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISJob Loss Reason Description"; Rec."HISJob Loss Reason Description")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFinal Invoice Created"; Rec."HISFinal Invoice Created")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            // ToDo : Advance payment
            // field("HISDeactivated with Cl. Invoice"; Rec."Deactivated with Cl. Invoice")
            // {
            //     Description = 'KVS New';
            // }
        }
        addafter(Posted)
        {
            group(HISControl50033)
            {
                Caption = 'Hörmann';
                Description = 'KVS New';
                field("HISBusiness Area"; Rec."HISBusiness Area")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';

                    trigger OnValidate()
                    begin
                        // START KVS001.stw
                        CurrPage.SaveRecord();
                        // STOP KVS001.stw
                    end;
                }
                field("HISJob Posting in Quote"; Rec."HISJob Posting in Quote")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISCredit Booking"; Rec."HISCredit Booking")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISPostings Allowed Until"; Rec."HISPostings Allowed Until")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                    Editable = not Rec."KVSPSAClosing Invoice created";
                }
                field("HISRequest Date"; Rec."HISRequest Date")
                {
                    ApplicationArea = All;
                }
                field("HISOffer Date"; Rec."HISOffer Date")
                {
                    ApplicationArea = All;
                }
                field("HISOrder Date"; Rec."HISOrder Date")
                {
                    ApplicationArea = All;
                }
                field("HISShipping Date"; Rec."HISShipping Date")
                {
                    ApplicationArea = All;
                }
                field("HISPlanned Ending Date"; Rec."HISPlanned Ending Date")
                {
                    ApplicationArea = All;
                }
                field("HISPlanned Warranty Begin Date"; Rec."HISPlanned Warranty Begin Date")
                {
                    ApplicationArea = All;
                }
                field("HISWarranty Begin Date"; Rec."HISWarranty Begin Date")
                {
                    ApplicationArea = All;
                }
                field("HISWarranty Duration"; Rec."HISWarranty Duration")
                {
                    ApplicationArea = All;
                }
                field("HISWarranty End Date"; Rec."HISWarranty End Date")
                {
                    ApplicationArea = All;
                }
                field("HISOrder Estimation"; Rec."HISOrder Estimation")
                {
                    ApplicationArea = All;
                }
                field(HISPriority; Rec.HISPriority)
                {
                    ApplicationArea = All;
                }
                // ToDo : Advance Payment
                // field("HISPost. Sales Inv. Amount Adv."; Rec. "Post. Sales Inv. Amount Adv.") { }
                // field("HISPost. Sales CrM. Amount Adv."; Rec."Post. Sales CrM. Amount Adv.")
                // {
                //     Caption = 'Post. Sales CrM. Amount Adv.';
                // }
                field("HISNo. of archived Purch. Orders"; Rec.HISNoOfArchivedPurchOrders)
                {
                    ApplicationArea = All;
                }
                field("HISJob Proceeds"; Rec."HISJob Proceeds")
                {
                    ApplicationArea = All;
                }
                field("HISProduct Comm. Grp. Code"; Rec."HISProduct Comm. Grp. Code")
                {
                    ApplicationArea = All;
                }
                field("HISCommission Posted (SP)"; Rec."HISCommission Posted (SP)")
                {
                    ApplicationArea = All;
                }
                field("HISCommission Posted (SP2)"; Rec."HISCommission Posted (SP2)")
                {
                    ApplicationArea = All;
                }
                field("HISAudit Result"; Rec."HISAudit Result")
                {
                    ApplicationArea = All;
                }
                field("HISOptional Audit Result"; Rec."HISOptional Audit Result")
                {
                    ApplicationArea = All;
                }
            }
            group("Hörmann Logistik")
            {
                Caption = 'Hörmann Logistik';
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
                field("HISNo. of Ports"; Rec."HISNo. of Ports")
                {
                    ApplicationArea = All;
                }
                field("HISBin Size"; Rec."HISBin Size")
                {
                    ApplicationArea = All;
                }
                // ToDo : New Fields For HLG Job Information
                // field("HISERP System Customer"; "RP System Customer") { }
                // field("HISGoods in /h"; "Goods in /h") { }
                // field("HISPicks /h"; "Picks /h") { }
                // field("HISJob Classification"; "Job Classification") { }
            }
            group("HISJob Reporting")
            {
                Caption = 'Job Reporting';
                Description = 'KVS New';
                field("HISQuote Value (LCY)"; Rec."HISQuote Value (LCY)")
                {
                    ApplicationArea = All;
                }
            }
            // ToDo : ECM Integration
            // part(QueryPart; HISHitlistByPart)
            // {
            //     Caption = 'DMS-Documents';
            //     Description = 'ECM';
            //     Visible = false;
            // }
        }
        // addafter(Control1905767507)
        // {
        //     part(FilePlan; HISFilePlan)
        //     {
        //         Caption = 'File Plan';
        //         Description = 'ECM';
        //         Visible = false;
        //     }
        // }
    }
    actions
    {
        addafter(History)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann';
                action("HISGuarantee Statements")
                {
                    ApplicationArea = All;
                    Caption = 'Guarantee Statements';
                    Description = 'HIS New';
                                    Image = InsuranceRegisters;
                    RunObject = page "HISGuarantee Statement List";
                    RunPageLink = "Job No." = field(filter("No."));
                }
                action(HISLinkedJobs)
                {
                    ApplicationArea = All;
                    Caption = 'Linked Jobs';
                    Image = Job;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    var
                        rJob: Record Job;
                    begin
                        // HIS044.dako++
                        rJob.SetRange("KVSPSAExt. Job No.", Rec."No.");
                        if not rJob.FindSet(false) then begin
                            Message(TextSubJobExists, Rec."No.");
                            exit;
                        end;
                        Page.RunModal(Page::"Job List", rJob);
                        // HIS044.dako--
                    end;
                }
                action(HISKVS_JobAdditionRates)
                {
                    ApplicationArea = All;
                    Caption = 'Job Addition Rates';
                    Description = 'KVS New';
                    Enabled = false;
                    Image = LineDiscount;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                                    //PromotedCategory = Process;
                    RunObject = page "HISJob Addition Rates";
                    RunPageLink = "Job No." = field("No.");
                    RunPageView = sorting("Responsibility Center", "Job No.", "Addition Code", "Gen. Product Posting Group", "Starting Date");
                    Visible = false;
                }
            }
        }
        addafter(Action26)
        {
            group(HISAction50021)
            {
                Caption = 'Hörmann';
                action(HISSetLoss)
                {
                    ApplicationArea = All;
                    Caption = 'Enter Job Loss';
                    Description = 'KVS New';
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
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    var
                        JobLoc: Record Job;
                        CopyJobLoc: Report "HISCopy Job";
                    begin
                        // START KVS001.stw
                        JobLoc.SetRange("No.", Rec."No.");
                        CopyJobLoc.SetTableView(JobLoc);
                        CopyJobLoc.RunModal();
                        // STOP KVS001.stw
                    end;
                }
                action("HISCopy Jobs")
                {
                    ApplicationArea = All;
                    Caption = 'Copy multiple Jobs';
                    Image = Process;
                    RunObject = report "HISCopy Jobs";
                }
                action("HISNew Audit")
                {
                    ApplicationArea = All;
                    Caption = 'New Audit';
                    Description = 'HIS New';
                    Image = Answers;

                    trigger OnAction()
                    var
                        AuditMgt: Codeunit "HISNew Audit Management";
                    begin
                        // HIS140.DAKO++
                        AuditMgt.CreateAudit(3 /*Job*/, Rec."No.", Enum::HISAuditDocumentTypes::Empty, '', '', Rec."Starting Date", Rec."No.");
                        // HIS140.DAKO--
                    end;
                }
                action("HISExcel Export/Import")
                {
                    ApplicationArea = All;
                    Caption = 'Excel Export/Import';
                    Image = Excel;

                    trigger OnAction()
                    var
                        irExcelMapHeader: Record "HISExcel Mapping Header";
                        iExcelMapList: Page "HISExcel Mapping List";
                    begin
                        // HIS105.DAKO++
                        irExcelMapHeader.FilterGroup(2);
                        irExcelMapHeader.SetRange("Page ID", Page::"Job Card");
                        irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                        irExcelMapHeader.FilterGroup(0);
                        if not irExcelMapHeader.FindFirst() then
                            Error(TextErrExcelMap);
                        iExcelMapList.SetTableView(irExcelMapHeader);
                        iExcelMapList.RunModal();
                        // HIS105.DAKO--
                    end;
                }
                // ToDo : ECM Bridge DMS Global Search
                // action(HISDMSSearch)
                // {
                //     Caption = 'DMS global search';
                //     Image = ViewDocumentLine;
                //     Promoted = true;
                //     PromotedCategory = Process;
                //     PromotedIsBig = true;

                //     trigger OnAction()
                //     var
                //         HitlistByButtonLoc: Page HISHitlistByButton;
                //         ECMBridgeSetupLoc: Record "ECMBridge Setup";
                //     begin
                //         // Start KVS012.hhx24
                //         Clear(HitlistByButtonLoc);
                //         ECMBridgeSetupLoc.Get;
                //         HitlistByButtonLoc.InitECMBridge(Rec.TableName, Rec.GetPosition(false), ECMBridgeSetupLoc.FieldMapGlobalSearch);
                //         HitlistByButtonLoc.Run;
                //         // Stop KVS012.hhx24
                //     end;
                // }
            }
        }
        addafter("Send Job Quote")
        {
            action("HISJob Costs")
            {
                ApplicationArea = All;
                Caption = 'Job Costs';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                var
                    PSAJobPSPHeader: Record KVSPSAJobPSPHeader;
                    RP50075: Report "HISHBP PSA Job PSP Costs";
                begin
                    PSAJobPSPHeader.SetRange("Job No.", Rec."No.");
                    if PSAJobPSPHeader.FindLast() then begin
                        PSAJobPSPHeader.SetRecFilter();
                        PSAJobPSPHeader.SetFilter("Date Filter", 'Q');
                        RP50075.SetTableView(PSAJobPSPHeader);
                        RP50075.RunModal();
                    end else
                        Message(HISText001, Rec."No.");
                end;
            }
            group(HISAction50007)
            {
                Caption = 'Hörmann';
                action(HISJobReporting)
                {
                    ApplicationArea = All;
                    Caption = 'Job Reporting';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
                action(HISDirectoryContrMgt)
                {
                    ApplicationArea = All;
                    Caption = 'Directory Folder Construction Management';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        HISJobReportingSubscribers: Codeunit "HISJob Reporting Subscribers";
                    begin
                        HISJobReportingSubscribers.PrintDirectoryConstrMgt(Rec);
                    end;
                }
                action(HISProjectLabelConstr)
                {
                    ApplicationArea = All;
                    Caption = 'Project label construction folder';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
                action(HISOrderOpening)
                {
                    ApplicationArea = All;
                    Caption = 'Order opening';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        JobLoc: Record Job;
                    begin
                        // START KVS001.stw
                        Rec.TestField("No.");
                        JobLoc := Rec;
                        JobLoc.SetRecFilter();
                        Report.RunModal(Report::"HISOrder Opening", true, false, JobLoc);
                        // STOP KVS001.stw
                    end;
                }
                action(HISCreateJobShipment)
                {
                    ApplicationArea = All;
                    Caption = 'Create Job Shipment';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        // START KVS001.stw
                        Rec.CreateJobShipment(Rec);
                        // STOP KVS001.stw
                    end;
                }
            }
        }
    }
    //ECMManagementLoc: Codeunit "ECM Management";

    var
        HLGFieldVisible: Boolean;
        SkipPageClosingConfirm: Boolean;
        HISText001: Label 'No PSP Header exists for Job %1';
        TextErrExcelMap: Label 'No Excel Mapping Definitions found.';
        TextSubJobExists: Label 'No Jobs are linked to %1.';

    //Unsupported feature: Code Insertion on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //begin
    /*
    // START ECM001.stw
    if FilePlanActive then
      CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
    if QueryActive then
      CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
    // STOP ECM001.stw
    */
    //end;

    //Unsupported feature: Code Insertion on "OnDeleteRecord".

    //trigger OnDeleteRecord(): Boolean
    //begin
    /*
    // START KVS001.stw
    SkipPageClosingConfirm := true;
    // STOP KVS001.stw
    */
    //end;

    //Unsupported feature: Code Insertion on "OnModifyRecord".

    //trigger OnModifyRecord(): Boolean
    //begin
    /*
    // START ECM001.stw
    if QueryActive then begin
      CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
      CurrPage.QueryPart.PAGE.QueryAction;
    end;
    // STOP ECM001.stw
    */
    //end;

    //Unsupported feature: Code Insertion on "OnNextRecord".

    //trigger OnNextRecord()
    //Parameters and return type have not been exported.
    //begin
    /*
    // START ECM001.stw
    Next(Steps);
    if FilePlanActive then begin
      CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
      CurrPage.FilePlan.PAGE.ArchiveActionFileplan;
    end;
    if QueryActive then begin
      CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false),0,CurrPage.ObjectId);
      CurrPage.QueryPart.PAGE.QueryAction;
    end;
    exit(Steps);
    // STOP ECM001.stw
    */
    //end;

    //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

    //trigger (Variable: _ECMLoc_)()
    //Parameters and return type have not been exported.
    //begin
    /*
    */
    //end;

    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    SetNoFieldVisible;
    IsCountyVisible := FormatAddress.UseCounty("Bill-to Country/Region Code");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    SetNoFieldVisible;
    IsCountyVisible := FormatAddress.UseCounty("Bill-to Country/Region Code");

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::Job,2);
    QueryActive := ECMManagementLoc.ECMActive(DATABASE::Job,1);
    // STOP ECM001.stw
    // HIS.DAKO++
    SetHLGFieldsVisible;
    // HIS.DAKO--
    */
    //end;

    //Unsupported feature: Code Insertion on "OnQueryClosePage".

    //trigger OnQueryClosePage(CloseAction: Action): Boolean
    //var
    //_KVSLoc_: Boolean;
    //CloseActionLoc: Action;
    //begin
    /*
    // START KVS001.stw
    CloseActionLoc := CloseAction;
    exit(HandleUserInteractionOnClosePage(CloseActionLoc));
    // STOP KVS001.stw
    */
    //end;

    local procedure _KVSF_()
    begin
    end;

    local procedure HandleUserInteractionOnClosePage(var CloseActionVar: Action): Boolean
    var
        JobSetupLoc: Record "Jobs Setup";
        PSAMandatoryFieldsLibLoc: Codeunit "KVSPSA Mandatory Fields Lib";
        C_ClosePageConfirm: Label 'Do you want to finish project maintenance?';
    begin
        // START KVS001.stw
        if SkipPageClosingConfirm then
            exit(true);

        JobSetupLoc.Get();

        if (CloseActionVar <> Action::OK) or
           not JobSetupLoc."HISConfRelease Close Job Card"
        then
            //EXIT;
            exit(true);  // HIS.DAKO
        //ToDo : Sanction Check Maintenance
        if Rec.KVSPSAMaintenance <> Rec.KVSPSAMaintenance::"In Progress" then
            // EXIT;
            exit(true);  // HIS.DAKO

        if Confirm(C_ClosePageConfirm, false) then begin
            PSAMandatoryFieldsLibLoc.FinishJob(Rec);
            if Rec.KVSPSAStatusCheckingMandFields = Rec.KVSPSAStatusCheckingMandFields::Incomplete then
                exit(false)
            else begin
                CurrPage.Editable(false);
                exit(true);
            end;
        end;
        exit(true);
        // STOP KVS001.stw
    end;

    local procedure _HIS_()
    begin
    end;

    local procedure SetHLGFieldsVisible()
    var
        JobSetup: Record "Jobs Setup";
    begin
        // HIS.DAKO++
        JobSetup.Get();
        HLGFieldVisible := JobSetup."HISUse HLG Job Fields";
        // HIS.DAKO--
    end;
}

