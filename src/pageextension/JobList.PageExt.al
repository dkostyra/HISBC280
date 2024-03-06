#pragma implicitwith disable
pageextension 50038 "HISJob List" extends "Job List"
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
            // ToDo : Advance Payment
            // field("HISPost. Sales CrM. Amount Adv."; Rec."Post. Sales CrM. Amount Adv.")
            // {
            //     Caption = 'Post. Sales CrM. Amount Adv.';
            // }
            field("HISRequest Date"; Rec."HISRequest Date")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISCreation Date"; Rec."Creation Date")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISOffer Date"; Rec."HISOffer Date")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field("HISPlanned Warranty Begin Date"; Rec."HISPlanned Warranty Begin Date")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field("HISWarranty Begin Date"; Rec."HISWarranty Begin Date")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field("HISWarranty Duration"; Rec."HISWarranty Duration")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field("HISWarranty End Date"; Rec."HISWarranty End Date")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field("HISOrder Estimation"; Rec."HISOrder Estimation")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field(HISPriority; Rec.HISPriority)
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
            field("HISBusiness Area"; Rec."HISBusiness Area")
            {
                ApplicationArea = All;
            }
            field("HISOutline Agreement No."; Rec."HISOutline Agreement No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQuote Value (LCY)"; Rec."HISQuote Value (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBudgeted Cost PSP"; Rec."KVSPSABudgeted Cost PSP")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPurch. Liability w. OH.L1(LCY)"; Rec."HISPurchLiability w OH.L1(LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISEnding Date"; Rec."Ending Date")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISClosing Invoice created"; Rec."KVSPSAClosing Invoice created")
            {
                ApplicationArea = All;
            }
            field("HISClosing Date"; Rec."KVSPSAClosing Date")
            {
                ApplicationArea = All;
            }
            field("HISInvoiced Line Amount (LCY)"; Rec.KVSPSAInvoicedLineAmountLCY)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            // // ToDo : Advance Payment
            // field("HISPost. Sales Inv. Amount Adv."; Rec."Post. Sales Inv. Amount Adv.")
            // {
            //     Description = 'KVS New';
            // }

            // field(HISTotalPostedSalesAmount; Rec."Post. Sales Inv. Amount Adv." - Rec."Post. Sales CrM. Amount Adv.")
            // {
            //     Caption = 'Posted Sales Adv. Total';
            //     Description = 'KVS New';
            // }
            field(HISBlocked; Rec.Blocked)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISGlobal Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }

            field(HISKVSKBAMaintenance; Rec.KVSPSAMaintenance)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISTest Job-Team On Time-Posting"; Rec.KVSPSATestJobTeamOnTimePosting)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPSP Job Template Code"; Rec."KVSPSAPSP Job Template Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBill-to Address"; Rec."Bill-to Address")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBill-to Country/Region Code"; Rec."Bill-to Country/Region Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBill-to City"; Rec."Bill-to City")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISBill-to Post Code"; Rec."Bill-to Post Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISResponsible Name"; Rec."KVSPSAResponsible Name")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPerson Responsible Substitute"; Rec.KVSPSAPersonResponsibleSubstit)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISResponsible Substitute Name"; Rec.KVSPSAResponsibleSubstitName)
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISUsage Cost (LCY)"; Rec."KVSPSAUsage Cost (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISSell-to Address"; Rec."Sell-to Address")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISSell-to Country/Region Code"; Rec."Sell-to Country/Region Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISSell-to City"; Rec."Sell-to City")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISSell-to Post Code"; Rec."Sell-to Post Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISTime Liability (LCY)"; Rec."KVSPSATime Liability (LCY)")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPayment Terms Code"; Rec."Payment Terms Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISOrder Date"; Rec."HISOrder Date")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISShipping Date"; Rec."HISShipping Date")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPlanned Ending Date"; Rec."HISPlanned Ending Date")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISPostings Allowed Until"; Rec."HISPostings Allowed Until")
            {
                ApplicationArea = All;
            }
            field("HISJob Loss Reason Code"; Rec."HISJob Loss Reason Code")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
            field("HISJob Loss Reason Description"; Rec."HISJob Loss Reason Description")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
                Visible = false;
            }
            field("HISIndividual Field Caption 1"; Rec."HISIndividual Field Caption 1")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 1"; Rec."HISIndividual Field Value 1")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(1);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 2"; Rec."HISIndividual Field Caption 2")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 2"; Rec."HISIndividual Field Value 2")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(2);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 3"; Rec."HISIndividual Field Caption 3")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 3"; Rec."HISIndividual Field Value 3")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(3);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 4"; Rec."HISIndividual Field Caption 4")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 4"; Rec."HISIndividual Field Value 4")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(4);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 5"; Rec."HISIndividual Field Caption 5")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 5"; Rec."HISIndividual Field Value 5")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(5);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 6"; Rec."HISIndividual Field Caption 6")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 6"; Rec."HISIndividual Field Value 6")
            {
                ApplicationArea = All;
                CaptionClass = Rec.GetIndividualFieldCaption2(6);
                Description = 'KVS New';
            }
            field("HISFinal Invoice Created"; Rec."HISFinal Invoice Created")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Visible = false;
            }
            // ToDo : Advanve Payment
            // field("HISDeactivated with Cl. Invoice"; Rec."Deactivated with Cl. Invoice")
            // {
            //     Description = 'KVS New';
            // }
            field("HISJob Proceeds"; Rec."HISJob Proceeds")
            {
                ApplicationArea = All;
            }
            field("HISNo. of Sub Jobs"; Rec."HISNo. of Sub Jobs")
            {
                ApplicationArea = All;
                Visible = HLGFieldVisible;
            }
            field("HISJob Content"; Rec."HISJob Content")
            {
                ApplicationArea = All;
                Visible = HLGFieldVisible;
            }
            field("HISJob Phase"; Rec."HISJob Phase")
            {
                ApplicationArea = All;
                Visible = HLGFieldVisible;
            }
            field(HISStrategy; Rec.HISStrategy)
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
                    ApplicationArea = All;
                    Caption = 'Guarantee Statements';
                    Description = 'HIS New';
                    Image = InsuranceRegisters;
                    RunObject = page "HISGuarantee Statement List";
                    RunPageLink = "Job No." = field(filter("No."));
                    RunPageView = sorting("No.");
                }
                action(HISLinkedJobs)
                {
                    ApplicationArea = All;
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
        addafter(CopyJob)
        {
            action("HISCopy Jobs")
            {
                ApplicationArea = All;
                Caption = 'Copy multiple Jobs';
                Image = Process;
                RunObject = report "HISCopy Jobs";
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
                    ApplicationArea = All;
                    Caption = 'PSP Sales';
                    Image = Sales;

                    trigger OnAction()
                    begin
                        // START KVS001.stw
                        Rec.ShowPSPSales();
                        // STOP KVS001.stw
                    end;
                }
                action(HISKVS_CloseJobs)
                {
                    ApplicationArea = All;
                    Caption = 'Complete Jobs/Create Closing Invoice';
                    Description = 'KVS New';
                    Image = ChangeStatus;
                    RunObject = report "Compl. Jobs/Create Clsg Inv.";
                    RunPageOnRec = true;
                }
                action("HISExcel Export/Import")
                {
                    ApplicationArea = All;
                    Caption = 'Excel Export/Import';
                    Description = 'HIS New';
                    Image = Excel;

                    trigger OnAction()
                    var
                        irExcelMapHeader: Record "HISExcel Mapping Header";
                        iExcelMapList: Page "HISExcel Mapping List";
                    begin
                        // HIS105.DAKO++
                        Rec.FilterGroup(0);
                        irExcelMapHeader.SetRange("Page ID", Page::"Job Card");
                        irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                        Rec.FilterGroup(2);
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
                //     Promoted = false;

                //     trigger OnAction()
                //     var
                //         HitlistByButtonLoc: Page hisHitlistByButton;
                //         ECMBridgeSetupLoc: Record "ECMBridge Setup";
                //     begin
                //         // Start KVS015.hhx24
                //         Clear(HitlistByButtonLoc);
                //         ECMBridgeSetupLoc.Get;
                //         HitlistByButtonLoc.InitECMBridge(Rec.TableName, Rec.GetPosition(false), ECMBridgeSetupLoc.FieldMapGlobalSearch);
                //         HitlistByButtonLoc.Run;
                //         // Stop KVS015.hhx24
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
                        PSAJobPSPHeader.SetFilter("Date Filter", 'Q');  // HIS.DAKO
                        RP50075.SetTableView(PSAJobPSPHeader);
                        RP50075.RunModal();
                    end else
                        Message(HISText001, Rec."No.");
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
                    ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Directory Folder Construction Management';
                    Description = 'KVS New';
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
                    Description = 'KVS New';
                    Image = "Report";
                    Promoted = true;
                    PromotedCategory = "Report";
                    PromotedIsBig = true;
                }
                action(HISOrderOpening)
                {
                    ApplicationArea = All;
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
                        Rec.TestField("No.");
                        JobLoc := Rec;
                        JobLoc.SetRecFilter();
                        Report.RunModal(Report::"HISOrder Opening", true, false, JobLoc);
                        // STOP KVS001.stw
                    end;
                }
                action("HISRecord Count")
                {
                    ApplicationArea = All;
                    Caption = 'Record Count';
                    Image = Questionaire;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = "Report";

                    trigger OnAction()
                    var
                        NoOfRecordsMsg: Label 'No. of Records in Filter %1: %2';
                    begin
                        Message(NoOfRecordsMsg, Rec.GetFilters, Rec.Count);
                    end;
                }
            }
        }
    }

    var
        HLGFieldVisible: Boolean;
        HISText001: Label 'No PSP Header exists for Job %1';
        TextErrExcelMap: Label 'No Excel Mapping Definitions found.';
        TextSubJobExists: Label 'No Jobs are linked to %1.';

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
        JobSetup.Get();
        HLGFieldVisible := JobSetup."HISUse HLG Job Fields";
        // HIS.DAKO--
    end;
}

#pragma implicitwith restore
