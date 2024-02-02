#pragma implicitwith disable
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
            // ToDo : Advance Payment
            // field("HISPost. Sales CrM. Amount Adv."; Rec."Post. Sales CrM. Amount Adv.")
            // {
            //     Caption = 'Post. Sales CrM. Amount Adv.';
            // }
            field("HISRequest Date"; Rec."hisRequest Date")
            {
                Visible = false;
            }
            field("HISCreation Date"; Rec."Creation Date")
            {
                Description = 'HIS New';
            }
            field("HISOffer Date"; Rec."hisOffer Date")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISPlanned Warranty Begin Date"; Rec."hisPlanned Warranty Begin Date")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISWarranty Begin Date"; Rec."hisWarranty Begin Date")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISWarranty Duration"; Rec."hisWarranty Duration")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISWarranty End Date"; Rec."hisWarranty End Date")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISOrder Estimation"; Rec."hisOrder Estimation")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field(HISPriority; Rec.hisPriority)
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISBusiness Area"; Rec."hisBusiness Area")
            {
            }
            field("HISOutline Agreement No."; Rec."hisOutline Agreement No.")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISQuote Value (LCY)"; Rec."hisQuote Value (LCY)")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISDescription 2"; Rec."Description 2")
            {
                Description = 'KVS New';
            }
            field("HISBudgeted Cost PSP"; Rec."kvspsaBudgeted Cost PSP")
            {
                Description = 'KVS New';
            }
            field("HISPurch. Liability w. OH.L1(LCY)"; Rec."hisPurchLiability w OH.L1(LCY)")
            {
                Description = 'KVS New';
            }
            field("HISEnding Date"; Rec."Ending Date")
            {
                Description = 'KVS New';
            }
            field("HISClosing Invoice created"; Rec."KVSPSAClosing Invoice created")
            {
            }
            field("HISClosing Date"; Rec."kvspsaClosing Date")
            {
            }
            field("HISInvoiced Line Amount (LCY)"; Rec.KVSPSAInvoicedLineAmountLCY)
            {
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
                Description = 'KVS New';
            }
            field("HISGlobal Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                Description = 'KVS New';
            }

            field(KVSKBAMaintenance; Rec.KVSPSAMaintenance)
            {
                Description = 'KVS New';
            }
            field("HISTest Job-Team On Time-Posting"; Rec.KVSPSATestJobTeamOnTimePosting)
            {
                Description = 'KVS New';
            }
            field("HISPSP Job Template Code"; Rec."kvspsaPSP Job Template Code")
            {
                Description = 'KVS New';
            }
            field("HISBill-to Address"; Rec."Bill-to Address")
            {
                Description = 'KVS New';
            }
            field("HISBill-to Country/Region Code"; Rec."Bill-to Country/Region Code")
            {
                Description = 'KVS New';
            }
            field("HISBill-to City"; Rec."Bill-to City")
            {
                Description = 'KVS New';
            }
            field("HISBill-to Post Code"; Rec."Bill-to Post Code")
            {
                Description = 'KVS New';
            }
            field("HISResponsible Name"; Rec."kvspsaResponsible Name")
            {
                Description = 'KVS New';
            }
            field("HISPerson Responsible Substitute"; Rec."KVSPSAPersonResponsibleSubstit")
            {
                Description = 'KVS New';
            }
            field("HISResponsible Substitute Name"; Rec.KVSPSAResponsibleSubstitName)
            {
                Description = 'KVS New';
            }
            field("HISUsage Cost (LCY)"; Rec."kvspsaUsage Cost (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISSell-to Address"; Rec."Sell-to Address")
            {
                Description = 'KVS New';
            }
            field("HISSell-to Country/Region Code"; Rec."Sell-to Country/Region Code")
            {
                Description = 'KVS New';
            }
            field("HISSell-to City"; Rec."Sell-to City")
            {
                Description = 'KVS New';
            }
            field("HISSell-to Post Code"; Rec."Sell-to Post Code")
            {
                Description = 'KVS New';
            }
            field("HISTime Liability (LCY)"; Rec."kvspsaTime Liability (LCY)")
            {
                Description = 'KVS New';
            }
            field("HISPayment Terms Code"; Rec."Payment Terms Code")
            {
                Description = 'KVS New';
            }
            field("HISOrder Date"; Rec."hisOrder Date")
            {
                Description = 'KVS New';
            }
            field("HISShipping Date"; Rec."hisShipping Date")
            {
                Description = 'KVS New';
            }
            field("HISPlanned Ending Date"; Rec."hisPlanned Ending Date")
            {
                Description = 'KVS New';
            }
            field("HISPostings Allowed Until"; Rec."hisPostings Allowed Until")
            {
            }
            field("HISJob Loss Reason Code"; Rec."hisJob Loss Reason Code")
            {
                Description = 'KVS New';
                Visible = false;
            }
            field("HISJob Loss Reason Description"; Rec."hisJob Loss Reason Description")
            {
                Description = 'KVS New';
                DrillDown = false;
                Visible = false;
            }
            field("HISIndividual Field Caption 1"; Rec."HISIndividual Field Caption 1")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 1"; Rec."hisIndividual Field Value 1")
            {
                CaptionClass = Rec.GetIndividualFieldCaption2(1);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 2"; Rec."HISIndividual Field Caption 2")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 2"; Rec."hisIndividual Field Value 2")
            {
                CaptionClass = Rec.GetIndividualFieldCaption2(2);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 3"; Rec."HISIndividual Field Caption 3")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 3"; Rec."hisIndividual Field Value 3")
            {
                CaptionClass = Rec.GetIndividualFieldCaption2(3);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 4"; Rec."HISIndividual Field Caption 4")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 4"; Rec."hisIndividual Field Value 4")
            {
                CaptionClass = Rec.GetIndividualFieldCaption2(4);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 5"; Rec."HISIndividual Field Caption 5")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 5"; Rec."hisIndividual Field Value 5")
            {
                CaptionClass = Rec.GetIndividualFieldCaption2(5);
                Description = 'KVS New';
            }
            field("HISIndividual Field Caption 6"; Rec."HISIndividual Field Caption 6")
            {
                Description = 'KVS New';
            }
            field("HISIndividual Field Value 6"; Rec."HISIndividual Field Value 6")
            {
                CaptionClass = Rec.GetIndividualFieldCaption2(6);
                Description = 'KVS New';
            }
            field("HISFinal Invoice Created"; Rec."hisFinal Invoice Created")
            {
                Description = 'KVS New';
                Visible = false;
            }
            // ToDo : Advanve Payment
            // field("HISDeactivated with Cl. Invoice"; Rec."Deactivated with Cl. Invoice")
            // {
            //     Description = 'KVS New';
            // }
            field("HISJob Proceeds"; Rec."hisJob Proceeds")
            {
            }
            field("HISNo. of Sub Jobs"; Rec."hisNo. of Sub Jobs")
            {
                Visible = HLGFieldVisible;
            }
            field("HISJob Content"; Rec."hisJob Content")
            {
                Visible = HLGFieldVisible;
            }
            field("HISJob Phase"; Rec."hisJob Phase")
            {
                Visible = HLGFieldVisible;
            }
            field(HISStrategy; Rec.hisStrategy)
            {
                Visible = HLGFieldVisible;
            }
            field(HISPM; Rec.hisPM)
            {
                Visible = HLGFieldVisible;
            }
            field("HISAT FT"; Rec."hisAT FT")
            {
                Visible = HLGFieldVisible;
            }
            field("HISAT RGB"; Rec."hisAT RGB")
            {
                Visible = HLGFieldVisible;
            }
            field("HISHiLIS WMS"; Rec."hisHiLIS WMS")
            {
                Visible = HLGFieldVisible;
            }
            field("HISNo. of FT-Drives"; Rec."hisNo. of FT-Drives")
            {
                Visible = HLGFieldVisible;
            }
            field("HISStorage Type"; Rec."hisStorage Type")
            {
                Visible = HLGFieldVisible;
            }
            field("HISNo. of Pitches"; Rec."hisNo. of Pitches")
            {
                Visible = HLGFieldVisible;
            }
            field("HISNo. of Robots"; Rec."hisNo. of Robots")
            {
                Visible = HLGFieldVisible;
            }
            field(HISPenalized; Rec.hisPenalized)
            {
                Visible = HLGFieldVisible;
            }
            field("HISStart of Assembly"; Rec."hisStart of Assembly")
            {
                Visible = HLGFieldVisible;
            }
            field(HISSOP; Rec.hisSOP)
            {
                Visible = HLGFieldVisible;
            }
            field(HISDB1; Rec.hisDB1)
            {
                Visible = HLGFieldVisible;
            }
            field(HISDB2; Rec.hisDB2)
            {
                Visible = HLGFieldVisible;
            }
            field("HISNo. of RBG"; Rec."hisNo. of RBG")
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
                    RunObject = Page "HISGuarantee Statement List";
                    RunPageLink = "Job No." = FIELD(FILTER("No."));
                    RunPageView = SORTING("No.");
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
                        rJob.SetRange("kvspsaExt. Job No.", Rec."No.");
                        if not rJob.FindSet(false) then begin
                            Message(TextSubJobExists, Rec."No.");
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
                    RunObject = Page "hisJob Addition Rates";
                    RunPageLink = "Job No." = FIELD("No.");
                    RunPageView = SORTING("Responsibility Center", "Job No.", "Addition Code", "Gen. Product Posting Group", "Starting Date");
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
                RunObject = Report "hisCopy Jobs";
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
                        Rec.ShowPSPSales;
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
                        irExcelMapHeader: Record "HISExcel Mapping Header";
                        iExcelMapList: Page "HISExcel Mapping List";
                    begin
                        // HIS105.DAKO++
                        Rec.FilterGroup(0);
                        irExcelMapHeader.SetRange("Page ID", PAGE::"Job Card");
                        irExcelMapHeader.SetRange(Status, irExcelMapHeader.Status::Released);
                        Rec.FilterGroup(2);
                        if not irExcelMapHeader.FindFirst then
                            Error(TextErrExcelMap);
                        iExcelMapList.SetTableView(irExcelMapHeader);
                        iExcelMapList.RunModal;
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
                Caption = 'Job Costs';
                Image = "Report";
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                var
                    PSAJobPSPHeader: Record KVSPSAJobPSPHeader;
                    RP50075: Report "hisHBP PSA Job PSP Costs";
                begin
                    PSAJobPSPHeader.SetRange("Job No.", Rec."No.");
                    if PSAJobPSPHeader.FindLast then begin
                        PSAJobPSPHeader.SetRecFilter;
                        PSAJobPSPHeader.SetFilter("Date Filter", 'Q');  // HIS.DAKO
                        RP50075.SetTableView(PSAJobPSPHeader);
                        RP50075.RunModal;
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
                        Rec.TestField("No.");
                        JobLoc := Rec;
                        JobLoc.SetRecFilter;
                        REPORT.RunModal(REPORT::"hisOrder Opening", true, false, JobLoc);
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
                        Message(NoOfRecordsMsg, Rec.GetFilters, Rec.Count);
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
        HLGFieldVisible := JobSetup."hisUse HLG Job Fields";
        // HIS.DAKO--
    end;
}

#pragma implicitwith restore

