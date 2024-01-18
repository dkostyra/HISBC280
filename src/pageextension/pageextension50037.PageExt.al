pageextension 50037 HISpageextension50037 extends "Job Card"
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
        addafter("Search Description")
        {
            field("HISPL AT"; "PL AT")
            {
                Visible = HLGFieldVisible;
            }
            field("HISPL AT Name"; "PL AT Name")
            {
                Visible = HLGFieldVisible;
            }
            field("HISPL IT"; "PL IT")
            {
                Visible = HLGFieldVisible;
            }
            field("HISPL IT Name"; "PL IT Name")
            {
                Visible = HLGFieldVisible;
            }
        }
        addafter("Project Manager")
        {
            field("HISIndividual Field Caption 1"; "Individual Field Caption 1")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if "Individual Field Caption 1" <> xRec."Individual Field Caption 1" then begin
                        CurrPage.Update(true);
                    end;
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 1"; "Individual Field Value 1")
            {
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 2"; "Individual Field Caption 2")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if "Individual Field Caption 2" <> xRec."Individual Field Caption 2" then begin
                        CurrPage.Update(true);
                    end;
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 2"; "Individual Field Value 2")
            {
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 3"; "Individual Field Caption 3")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if "Individual Field Caption 3" <> xRec."Individual Field Caption 3" then begin
                        CurrPage.Update(true);
                    end;
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 3"; "Individual Field Value 3")
            {
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 4"; "Individual Field Caption 4")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if "Individual Field Caption 4" <> xRec."Individual Field Caption 4" then begin
                        CurrPage.Update(true);
                    end;
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 4"; "Individual Field Value 4")
            {
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 5"; "Individual Field Caption 5")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if "Individual Field Caption 5" <> xRec."Individual Field Caption 5" then begin
                        CurrPage.Update(true);
                    end;
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 5"; "Individual Field Value 5")
            {
                Description = 'KVS';
            }
            field("HISIndividual Field Caption 6"; "Individual Field Caption 6")
            {
                Description = 'KVS';

                trigger OnValidate()
                begin
                    // START KVS001.stw
                    if "Individual Field Caption 6" <> xRec."Individual Field Caption 6" then begin
                        CurrPage.Update(true);
                    end;
                    // STOP KVS001.stw
                end;
            }
            field("HISIndividual Field Value 6"; "Individual Field Value 6")
            {
                Description = 'KVS';
            }
        }
        addafter(Status)
        {
            field("HISJob Loss Reason Code"; "Job Loss Reason Code")
            {
                Description = 'KVS New';
            }
            field("HISJob Loss Reason Description"; "Job Loss Reason Description")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
            field("HISFinal Invoice Created"; "Final Invoice Created")
            {
                Description = 'KVS New';
            }
            field("HISDeactivated with Cl. Invoice"; "Deactivated with Cl. Invoice")
            {
                Description = 'KVS New';
            }
        }
        addafter(Posted)
        {
            group(HISControl50033)
            {
                Caption = 'Hörmann';
                Description = 'KVS New';
                field("HISBusiness Area"; "Business Area")
                {
                    Description = 'KVS New';
                }
                field("HISOutline Agreement No."; "Outline Agreement No.")
                {
                    Description = 'KVS New';

                    trigger OnValidate()
                    begin
                        // START KVS001.stw
                        CurrPage.SaveRecord;
                        // STOP KVS001.stw
                    end;
                }
                field("HISJob Posting in Quote"; "Job Posting in Quote")
                {
                    Description = 'KVS New';
                }
                field("HISCredit Booking"; "Credit Booking")
                {
                    Description = 'KVS New';
                }
                field("HISPostings Allowed Until"; "Postings Allowed Until")
                {
                    Description = 'KVS New';
                    Editable = NOT "CLosing invoice created";
                }
                field("HISRequest Date"; "Request Date")
                {
                }
                field("HISOffer Date"; "Offer Date")
                {
                }
                field("HISOrder Date"; "Order Date")
                {
                }
                field("HISShipping Date"; "Shipping Date")
                {
                }
                field("HISPlanned Ending Date"; "Planned Ending Date")
                {
                }
                field("HISPlanned Warranty Begin Date"; "Planned Warranty Begin Date")
                {
                }
                field("HISWarranty Begin Date"; "Warranty Begin Date")
                {
                }
                field("HISWarranty Duration"; "Warranty Duration")
                {
                }
                field("HISWarranty End Date"; "Warranty End Date")
                {
                }
                field("HISOrder Estimation"; "Order Estimation")
                {
                }
                field(HISPriority; Priority)
                {
                }
                field("HISPost. Sales Inv. Amount Adv."; "Post. Sales Inv. Amount Adv.")
                {
                }
                field("HISPost. Sales CrM. Amount Adv."; "Post. Sales CrM. Amount Adv.")
                {
                    Caption = 'Post. Sales CrM. Amount Adv.';
                }
                field("HISNo. of archived Purch. Orders"; "No. of archived Purch. Orders")
                {
                }
                field("HISJob Proceeds"; "Job Proceeds")
                {
                }
                field("HISProduct Comm. Grp. Code"; "Product Comm. Grp. Code")
                {
                }
                field("HISCommission Posted (SP)"; "Commission Posted (SP)")
                {
                }
                field("HISCommission Posted (SP2)"; "Commission Posted (SP2)")
                {
                }
                field("HISAudit Result"; "Audit Result")
                {
                }
                field("HISOptional Audit Result"; "Optional Audit Result")
                {
                }
            }
            group("Hörmann Logistik")
            {
                Caption = 'Hörmann Logistik';
                Visible = HLGFieldVisible;
                field("HISNo. of Sub Jobs"; "No. of Sub Jobs")
                {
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
                            field(HISStrategy; Strategy)
                            {
                                MultiLine = true;
                                Visible = HLGFieldVisible;
                            }
                            field("HISJob Content"; "Job Content")
                            {
                                MultiLine = true;
                                Visible = HLGFieldVisible;
                            }
                        }
                    }
                }
                field("HISJob Phase"; "Job Phase")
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
                field("HISVT Job No."; "VT Job No.")
                {
                    Visible = HLGFieldVisible;
                }
                field("HISNo. of Ports"; "No. of Ports")
                {
                }
                field("HISBin Size"; "Bin Size")
                {
                }
                field("HISERP System Customer"; "ERP System Customer")
                {
                }
                field("HISGoods in /h"; "Goods in /h")
                {
                }
                field("HISPicks /h"; "Picks /h")
                {
                }
                field("HISJob Classification"; "Job Classification")
                {
                }
            }
            group("HISJob Reporting")
            {
                Caption = 'Job Reporting';
                Description = 'KVS New';
                field("HISQuote Value (LCY)"; "Quote Value (LCY)")
                {
                }
            }
            part(QueryPart; HitlistByPart)
            {
                Caption = 'DMS-Documents';
                Description = 'ECM';
                Visible = false;
            }
        }
        addafter(Control1905767507)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'ECM';
                Visible = false;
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
                action("HISGuarantee Statements")
                {
                    Caption = 'Guarantee Statements';
                    Description = 'HIS New';
                    Image = InsuranceRegisters;
                    RunObject = Page "Guarantee Statement List";
                    RunPageLink = "Job No." = FIELD (FILTER ("No."));
                }
                action(HISLinkedJobs)
                {
                    Caption = 'Linked Jobs';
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
                    Description = 'KVS New';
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
        addafter(Action26)
        {
            group(HISAction50021)
            {
                Caption = 'Hörmann';
                action(HISSetLoss)
                {
                    Caption = 'Enter Job Loss';
                    Description = 'KVS New';
                    Image = CloseDocument;
                }
                action(HISCopyJob)
                {
                    Caption = 'Copy Job';
                    Image = Copy;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Process;

                    trigger OnAction()
                    var
                        JobLoc: Record Job;
                        CopyJobLoc: Report "Copy Job";
                    begin
                        // START KVS001.stw
                        JobLoc.SetRange("No.", Rec."No.");
                        CopyJobLoc.SetTableView(JobLoc);
                        CopyJobLoc.RunModal;
                        // STOP KVS001.stw
                    end;
                }
                action("HISCopy Jobs")
                {
                    Caption = 'Copy multiple Jobs';
                    Image = Process;
                    RunObject = Report "Copy Jobs";
                }
                action("HISNew Audit")
                {
                    Caption = 'New Audit';
                    Description = 'HIS New';
                    Image = Answers;

                    trigger OnAction()
                    var
                        AuditMgt: Codeunit "Old Audit Management";
                    begin
                        // HIS140.DAKO++
                        AuditMgt.CreateAudit(3 /*Job*/, "No.", 0 /*Nothing*/, '', '', "Starting Date");
                        // HIS140.DAKO--

                    end;
                }
                action("HISExcel Export/Import")
                {
                    Caption = 'Excel Export/Import';
                    Image = Excel;

                    trigger OnAction()
                    var
                        irExcelMapHeader: Record "Excel Mapping Header";
                        iExcelMapList: Page "Excel Mapping List";
                    begin
                        // HIS105.DAKO++
                        irExcelMapHeader.FilterGroup(2);
                        irExcelMapHeader.SetRange("Page ID", PAGE::"Job Card");
                        irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                        irExcelMapHeader.FilterGroup(0);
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
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        HitlistByButtonLoc: Page HitlistByButton;
                        ECMBridgeSetupLoc: Record "ECMBridge Setup";
                    begin
                        // Start KVS012.hhx24
                        Clear(HitlistByButtonLoc);
                        ECMBridgeSetupLoc.Get;
                        HitlistByButtonLoc.InitECMBridge(TableName, GetPosition(false), ECMBridgeSetupLoc.FieldMapGlobalSearch);
                        HitlistByButtonLoc.Run;
                        // Stop KVS012.hhx24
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
                        PSAJobPSPHeader.SetFilter("Date Filter", 'Q');
                        RP50075.SetTableView(PSAJobPSPHeader);
                        RP50075.RunModal;
                    end else
                        Message(HISText001, "No.");
                end;
            }
            group(HISAction50007)
            {
                Caption = 'Hörmann';
                action(HISJobReporting)
                {
                    Caption = 'Job Reporting';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
                action(HISDirectoryContrMgt)
                {
                    Caption = 'Directory Folder Construction Management';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
                action(HISProjectLabelConstr)
                {
                    Caption = 'Project label construction folder';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
                action(HISOrderOpening)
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
                        // START KVS001.stw
                        TestField("No.");
                        JobLoc := Rec;
                        JobLoc.SetRecFilter;
                        REPORT.RunModal(REPORT::"Order Opening", true, false, JobLoc);
                        // STOP KVS001.stw
                    end;
                }
                action(HISCreateJobShipment)
                {
                    Caption = 'Create Job Shipment';
                    Image = CreateDocument;
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        // START KVS001.stw
                        CreateJobShipment(Rec);
                        // STOP KVS001.stw
                    end;
                }
            }
        }
    }

    var
        _ECMLoc_: Boolean;
        ECMManagementLoc: Codeunit "ECM Management";

    var
        TextSubJobExists: Label 'No Jobs are linked to %1.';
        TextErrExcelMap: Label 'No Excel Mapping Definitions found.';
        _ECM_: Boolean;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;
        _KVS_: Boolean;
        SkipPageClosingConfirm: Boolean;
        HISText001: Label 'No PSP Header exists for Job %1';
        _HISV_: Boolean;
        HLGFieldVisible: Boolean;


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
        C_ClosePageConfirm: Label 'Do you want to finish project maintenance?';
        JobSetupLoc: Record "Jobs Setup";
        PSAMandatoryFieldsLibLoc: Codeunit "PSA Mandatory Fields Lib";
    begin
        // START KVS001.stw
        if SkipPageClosingConfirm then begin
            exit(true);
        end;

        JobSetupLoc.Get;

        if (CloseActionVar <> ACTION::OK) or
           not JobSetupLoc."Conf. Release Close Job Card"
        then begin
            //EXIT;
            exit(true);  // HIS.DAKO
        end;
        if Maintenance <> Maintenance::"In Progress" then begin
            // EXIT;
            exit(true);  // HIS.DAKO
        end;

        if Confirm(C_ClosePageConfirm, false) then begin
            PSAMandatoryFieldsLibLoc.FinishJob(Rec);
            if Rec."Status Checking Mand. Fields" = Rec."Status Checking Mand. Fields"::Incomplete then begin
                exit(false);
            end else begin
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
        JobSetup.Get;
        HLGFieldVisible := JobSetup."Use HLG Job Fields";
        // HIS.DAKO--
    end;
}

