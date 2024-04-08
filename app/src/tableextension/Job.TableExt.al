tableextension 50038 HISJob extends Job
{
    // #1..233
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-08  stw     153          Extend Status with Lost
    //                         540          New Field: "Postings allowed until"
    //                                       - Don't block job on validate "Final Invoice Created"
    //                                       set function OpenEvalEntriesExisting from local to global
    //                         38           IndividualFields
    //                         281          New Field "Final Invoice Created" (Boolean)
    //                         102          New Field "Job Posting in Quote"
    //                         1055         new field 50601 Deactivated with Cl. Invoice (Boolean)
    //                         51           New Field: Quote Value (LCY)
    //                         54           New Field Purchase Liability w. OH.(LCY), Change Code
    //                         96           New Field Purch. Liability w. OH.L2 (LCY)
    //                         39           New Field 50800 Outline Agreement No. (Code 20)
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         70           Handle Diff. No. Series
    //                         174          New function "CreateJobShipment"
    //                         38           New Function for Job List PSA
    //                         815/HIS009   New Fields "Job Proceeds", "Post. Sales Inv. Amount Adv."
    //                         922          posting after "Closing Invoice created" allowed, if User "Edit Job Closing"
    //                                       Delete Check in Bill-to contact no. OnValidate (Blocked -> Error Linked Entry)
    //                         922          field 50000: DEU caption changed to "Schlussrechnungsdatum"
    //                                      change status to completed: check UserSetup
    //                         1093         Correct Captions, Editable False for HIS002
    //                         1306         Skip Block Check
    //                         1420         Transfer Administration Job from Job Template to new integrated Dimension Value
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS044  2020-01-14  DAKO    100049059    Field "Ext. Job No." Table relation added (no validation and no test)
    // 002 HIS061  2020-02-06  DAKO    100049059    New Field "No. of Sub Jobs"
    // 003 HIS093  2020-06-24  DAKO    100056249    New DropDown FieldGroup Field "Responsibility Center"
    // 004 HIS102  2020-07-31  DAKO    KT1082/83    New Fields "HISWarranty Begin Date", "HISWarranty End Date", "HISWarranty Duration", "HISPlanned Warranty Begin Date", "Priority", "Order Estimation"
    // 005 HIS108  2020-08-11  DAKO    100058059    New Fields "Request Date", "Offer Date"
    // 006 HIS121  2020-09-10  DAKO    100059500    New Field "Post. Sales CrM. Amount Adv."
    // 007 HIS122  2020-09-10  DAKO    100059501    New Field "No. of archived Purch. Orders"
    // 008 HIS197  2021-02-02  DAKO    200043730    Transfer Responsibility Center from Template
    // 009 HIS206  2021-02-12  DAKO    200045731    New Fields "Order Date", "Shipping Date", "Planned Ending Date"
    // 021 HIS253  2021-05-10  DAKO    200047176    New Function Call "HisMgt.UpdateDocsFromJob" to Update Dimensions in open Documents
    // 022 HIS273  2021-06-14  DAKO    200051797    New Field "Business Area"
    // 023 HIS284  2021-06-15  DAKO    200051037    New Field "Credit Booking"
    // 025 HIS     2022-05-12  DAKO    Merge        New Fields 50050..50068
    // 026 HIS     2023-02-28  DAKO                 New Field VT Job No.
    // 027 HIS     2023-03-02  DAKO                 New Field "Product Comm. Grp. Code"
    // 028 HIS     2023-05-05  DAKO                 New Field "Commission Posted"
    // 029 HIS     2023-07-10  DAKO                 New Fields for Audit Result
    // 030 HIS     2023-07-18  DAKO                 New Field "Job Classification"
    // 031 HIS     2023-09-06  DAKO                 New Fields "PL AT", "PL AT Name", "PL IT", "PL IT Name"
    // 032 HIS     2023-10-17  DAKO                 Status finish "No Quote Check Job finish"
    fields
    {
        modify(status)
        {
            Trigger onbeforevalidate()
            var
                UserSetupLoc: Record "User Setup";
                JobStatusBudgetModifCheck: Codeunit HISJobStatusBudgetModifCheck;
                C_KVS_UseSetLostFunctionErr: Label 'Status "Lost" must only be set with Function "Set Job Lost".';
                C_KVS_NoAllowancetoChangeStatusErr: Label 'You have, regarding to field %1 in user setup, no allowance to change the job status.';
            begin
                if Rec.Status <> xRec.Status then
                    if JobStatusBudgetModifCheck.RecordMustBeChecked() then
                        Error(C_KVS_NoAllowancetoChangeStatusErr, UserSetupLoc.FieldCaption("HISAllow Job Status Change"));
            end;
        }
        modify("KVSPSAResponsibility Center")
        {
            trigger OnAfterValidate()
            var
                NewAdditionRate, ExistingAdditionRate : Record HISAdditionRate;
            begin
                ExistingAdditionRate.Reset();
                ExistingAdditionRate.SetRange(JobNo, Rec."No.");
                if ExistingAdditionRate.FindSet(true) then
                    repeat
                        if not NewAdditionRate.Get(
                          Rec."KVSPSAResponsibility Center", ExistingAdditionRate.JobNo, ExistingAdditionRate.AdditionCode, ExistingAdditionRate.GeneralProductPostingGroup, ExistingAdditionRate.StartingDate)
                        then begin
                            NewAdditionRate := ExistingAdditionRate;
                            NewAdditionRate.ResponsibilityCenter := Rec."KVSPSAResponsibility Center";
                            NewAdditionRate.UpdateDefaultRate();
                            NewAdditionRate.Insert();
                            ExistingAdditionRate.Delete(false);
                        end;
                    until ExistingAdditionRate.Next() = 0;
            end;
        }
        // ToDo : Job Status
        // modify(Status)
        // {
        //     OptionCaption = 'Planning,Quote,Open,Completed,,,,,Lost';

        //     //Unsupported feature: Property Modification (OptionString) on "Status(Field 19)".

        //     Description = 'KVS Extend Status with Lost';
        // }
        modify("KVSPSAExt. Job No.")
        {
            //Unsupported feature: Property Insertion (ValidateTableRelation) on ""Ext. Job No."(Field 5025983)".

            //Unsupported feature: Property Insertion (TestTableRelation) on ""Ext. Job No."(Field 5025983)".

            Description = 'KVS TableRelation without Validation';
            TableRelation = Job;
        }

        //Unsupported feature: Code Modification on "Status(Field 19).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if xRec.Status <> Status then begin
          if Status = Status::Completed then
            Validate(Complete,true);
          if xRec.Status = xRec.Status::Completed then
            if DIALOG.Confirm(StatusChangeQst) then
              Validate(Complete,false)
            else
        #8..17
            PerformAutoReserve(JobPlanningLine);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if xRec.Status <> Status then begin
          // START KVS001.stw
          // IF Status = Status::Completed THEN
          if Status in [Status::Completed,Status::Lost] then
          // STOP KVS001.stw
            Validate(Complete,true);
          // START KVS001.stw
          // IF xRec.Status = xRec.Status::Completed THEN
          if xRec.Status in [xRec.Status::Completed,xRec.Status::Lost] then
          // STOP KVS001.stw
        #5..20
        */
        //end;

        //Unsupported feature: Code Modification on ""Sell-to Customer No."(Field 5026060).OnValidate".

        //trigger "(Field 5026060)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // Start psa104.rb
        ConfirmedLoc := true;
        ExistLedgEntriesLoc := false;
        #4..108
          "Sell-to Customer No." := xRec."Sell-to Customer No.";
        end;
        // Stop psa104.rb

        // START PSA169.stw
        "Responsibility Center" := UserSetupMgt.GetRespCenter(6,Cust."Responsibility Center"); // 6 = Job
        // STOP PSA169.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..111
        // HIS197.DAKO++
        if "Responsibility Center" = '' then
        // HIS197.DAKO--
        // START PSA169.stw
          "Responsibility Center" := UserSetupMgt.GetRespCenter(6,Cust."Responsibility Center"); // 6 = Job
        // STOP PSA169.stw
        */
        //end;
        field(50000; "HISPostings Allowed Until"; Date)
        {
            Caption = 'Postings allowed until';
            DataClassification = CustomerContent;

        }
        field(50001; "HISWarranty Begin Date"; Date)
        {
            Caption = 'Warranty Begin Date';
            DataClassification = CustomerContent;
            Description = 'HIS102.DKO';

            trigger OnValidate()
            begin
                // HIS102.DAKO++
                if "HISWarranty End Date" <> 0D then
                    if "HISWarranty End Date" < "HISWarranty Begin Date" then
                        Error(C_HIS_CheckWarrantyDate2Err, FieldCaption("HISWarranty Begin Date"), FieldCaption("HISWarranty End Date"));

                if "HISWarranty Duration" <> ZeroDateFormula then
                    if "HISWarranty Begin Date" <> 0D then
                        "HISWarranty End Date" := CalcDate("HISWarranty Duration", "HISWarranty Begin Date");
                // HIS102.DAKO--
            end;
        }
        field(50002; "HISWarranty End Date"; Date)
        {
            Caption = 'Warranty End Date';
            DataClassification = CustomerContent;
            Description = 'HIS102.DKO';

            trigger OnValidate()
            begin
                // HIS102.DAKO++
                if ("HISWarranty Begin Date" <> 0D) and ("HISWarranty End Date" <> 0D) then
                    if "HISWarranty Begin Date" > "HISWarranty End Date" then
                        Error(C_HIS_CheckWarrantyDate1Err, FieldCaption("HISWarranty End Date"), FieldCaption("HISWarranty Begin Date"));
                // HIS102.DAKO--
            end;
        }
        field(50003; "HISWarranty Duration"; DateFormula)
        {
            Caption = 'Warranty Duration';
            DataClassification = CustomerContent;
            Description = 'HIS102.DKO';

            trigger OnValidate()
            begin
                // HIS102.DAKO++
                if "HISWarranty Duration" <> ZeroDateFormula then
                    if "HISWarranty Begin Date" <> 0D then
                        "HISWarranty End Date" := CalcDate("HISWarranty Duration", "HISWarranty Begin Date")
                    else
                        if "HISPlanned Warranty Begin Date" <> 0D then
                            "HISWarranty End Date" := CalcDate("HISWarranty Duration", "HISPlanned Warranty Begin Date");
                // HIS102.DAKO--
            end;
        }
        field(50004; "HISPlanned Warranty Begin Date"; Date)
        {
            Caption = 'Planned Warranty Begin Date';
            DataClassification = CustomerContent;
            Description = 'HIS102.DKO';

            trigger OnValidate()
            begin
                // HIS102.DAKO++
                if "HISWarranty Begin Date" = 0D then
                    if "HISWarranty Duration" <> ZeroDateFormula then
                        if "HISPlanned Warranty Begin Date" <> 0D then
                            "HISWarranty End Date" := CalcDate("HISWarranty Duration", "HISPlanned Warranty Begin Date");
                // HIS102.DAKO--
            end;
        }
        field(50008; HISPriority; Option)
        {
            Caption = 'Priority';
            DataClassification = CustomerContent;
            Description = 'HIS102.DKO';
            OptionCaption = ' ,A,B,C,D,E,F,G';
            OptionMembers = " ",A,B,C,D,E,F,G;
        }
        field(50009; "HISOrder Estimation"; Integer)
        {
            Caption = 'Order Estimation';
            DataClassification = CustomerContent;
            Description = 'HIS102.DKO';
            MaxValue = 100;
            MinValue = 0;
        }
        field(50010; HISPostSalesInvAmountAdv; Decimal)
        {
            CalcFormula = sum("Sales Invoice Line".Amount where("Job No." = field("No."),
                                                                 "Prepayment Line" = const(true)));
            Caption = 'Post. Sales Inv. Amount Adv.';
            Description = 'HIS009.DKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50011; "HISJob Proceeds"; Decimal)
        {
            CalcFormula = sum(KVSPSAJobPSPLine."Total Price (ICY)" where(Type = const("Work Package"),
                                                                            "Job No." = field("No."),
                                                                            Active = const(true)));
            Caption = 'Job Proceeds';
            Description = 'HIS009.DKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50012; "HISRequest Date"; Date)
        {
            Caption = 'Request Date';
            DataClassification = CustomerContent;
            Description = 'HIS108.DKO';
        }
        field(50013; "HISOffer Date"; Date)
        {
            Caption = 'Offer Date';
            DataClassification = CustomerContent;
            Description = 'HIS108.DKO';
        }
        field(50014; HISPostSalesCrMAmountAdv; Decimal)
        {
            CalcFormula = sum("Sales Cr.Memo Line".Amount where("Job No." = field("No."),
                                                                 "Prepayment Line" = const(true)));
            Caption = 'Post. Sales CrM. Amount Adv.';
            Description = 'HIS121.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50015; HISNoOfArchivedPurchOrders; Integer)
        {
            CalcFormula = count("Purchase Header Archive" where("Document Type" = const(Order),
                                                                 "KVSPSAJob No." = field("No.")));
            Caption = 'No. of archived Purch. Orders';
            Description = 'HIS122.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50017; "HISCredit Booking"; Boolean)
        {
            Caption = 'Credit Booking';
            DataClassification = CustomerContent;
            Description = 'HIS284.DAKO';
        }
        field(50020; "HISNo. of Sub Jobs"; Integer)
        {
            CalcFormula = count(Job where("KVSPSAExt. Job No." = field("No.")));
            Caption = 'No. of Sub Jobs';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50030; "HISOrder Date"; Date)
        {
            Caption = 'Order Date';
            DataClassification = CustomerContent;
            Description = 'HIS206.DAKO';
        }
        field(50031; "HISShipping Date"; Date)
        {
            Caption = 'Shipping Date';
            DataClassification = CustomerContent;
            Description = 'HIS206.DAKO';
        }
        field(50032; "HISPlanned Ending Date"; Date)
        {
            Caption = 'Planned Ending Date';
            DataClassification = CustomerContent;
            Description = 'HIS206.DAKO';
        }
        field(50040; "HISBusiness Area"; Code[20])
        {
            Caption = 'Business Area';
            DataClassification = CustomerContent;
            Description = 'HIS273.DAKO';
            TableRelation = "HISBusiness Area";
        }
        field(50050; "HISJob Content"; Text[250])
        {
            Caption = 'Job Content';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50051; "HISJob Phase"; Code[20])
        {
            Caption = 'Job Phase';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
            TableRelation = HISAttribute.Code where("Table No." = const(167));
        }
        field(50052; HISStrategy; Text[250])
        {
            Caption = 'Strategy';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50053; HISPM; Boolean)
        {
            Caption = 'PM';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50054; "HISAT FT"; Boolean)
        {
            Caption = 'AT FT';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50055; "HISAT RGB"; Boolean)
        {
            Caption = 'AT RBG';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50056; "HISHiLIS WMS"; Boolean)
        {
            Caption = 'HiLIS WMS';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50057; "HISNo. of FT-Drives"; Decimal)
        {
            Caption = 'No. of FT-Drives';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50058; "HISStorage Type"; Option)
        {
            Caption = 'Storage Type';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
            OptionCaption = 'built-in,silo';
            OptionMembers = "built-in",silo;
        }
        field(50059; "HISNo. of Pitches"; Decimal)
        {
            Caption = 'No. of Pitches';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50060; "HISNo. of Robots"; Decimal)
        {
            Caption = 'No. of Robots';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50061; HISPenalized; Boolean)
        {
            Caption = 'Penalized';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50062; "HISBranch of Contact"; Code[10])
        {
            CalcFormula = max("Contact Industry Group"."Industry Group Code" where("Contact No." = field("Sell-to Contact No.")));
            Caption = 'Branch of Contact';
            Description = 'HIS416.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50063; "HISStart of Assembly"; Date)
        {
            Caption = 'Start of Assembly';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50064; HISSOP; Date)
        {
            Caption = 'SOP';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50065; HISDB1; Decimal)
        {
            Caption = 'DB1';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50066; HISDB2; Decimal)
        {
            Caption = 'DB2';
            DataClassification = CustomerContent;
            Description = 'HIS416.DAKO';
        }
        field(50067; "HISBranch Description"; Text[100])
        {
            CalcFormula = lookup("Industry Group".Description where(Code = field("HISBranch of Contact")));
            Caption = 'Branch Description';
            Description = 'HIS416.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50068; "HISNo. of RBG"; Decimal)
        {
            Caption = 'No. of RBG';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 0;
            Description = 'HIS416.DAKO';
        }
        field(50070; "HISVT Job No."; Code[20])
        {
            Caption = 'VT Job No.';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = Job."No.";
        }
        field(50071; "HISJob Classification"; Option)
        {
            Caption = 'Job Classification';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            OptionCaption = ' ,A,B,C';
            OptionMembers = " ",A,B,C;
        }
        field(50075; "HISProduct Comm. Grp. Code"; Code[10])
        {
            Caption = 'Product Comm. Grp. Code';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = KVSKBAProductCommissionGroup;
        }
        field(50080; "HISNo. of Ports"; Decimal)
        {
            Caption = 'No. of Ports';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50081; "HISBin Size"; Option)
        {
            Caption = 'Bin Size';
            DataClassification = CustomerContent;
            OptionCaption = ' ,220mm,330mm,425mm';
            OptionMembers = " ","220mm","330mm","425mm";
        }
        field(50082; "HISERP System Customer"; Text[50])
        {
            Caption = 'ERP System Customer';
            DataClassification = CustomerContent;
        }
        field(50083; "HISGoods in /h"; Decimal)
        {
            Caption = 'Goods in /h';
            DataClassification = CustomerContent;
        }
        field(50084; "HISPicks /h"; Decimal)
        {
            Caption = 'Picks /h';
            DataClassification = CustomerContent;
        }
        field(50085; "HISPL AT"; Code[20])
        {
            Caption = 'PL AT';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = Resource."No.";
        }
        field(50086; "HISPL AT Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISPL AT")));
            Caption = 'PL AT Name';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50087; "HISPL IT"; Code[20])
        {
            Caption = 'PL IT';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = Resource."No.";
        }
        field(50088; "HISPL IT Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISPL IT")));
            Caption = 'PL IT Name';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50090; "HISAudit Result"; Decimal)
        {
            CalcFormula = average("HISAudit Header".Rating where("Audit Type" = const(Job),
                                                               "Audit Reference" = field("No."),
                                                               "Relevant to Assessment" = const(true),
                                                               Date = field("Posting Date Filter"),
                                                               Optional = const(false),
                                                               Status = const(Released)));
            Caption = 'Audit Result';
            Description = 'HIS468';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50091; "HISOptional Audit Result"; Decimal)
        {
            CalcFormula = average("HISAudit Header".Rating where("Audit Type" = const(Job),
                                                               "Audit Reference" = field("No."),
                                                               "Relevant to Assessment" = const(true),
                                                               Date = field("Posting Date Filter"),
                                                               Optional = const(true),
                                                               Status = const(Released)));
            Caption = 'Optional Audit Result';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50099; "HISCommission Posted (SP2)"; Boolean)
        {
            Caption = 'Commission Posted (SP2)';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            Editable = false;
        }
        field(50100; "HISCommission Posted (SP)"; Boolean)
        {
            Caption = 'Commission Posted (SP)';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            Editable = false;
        }
        field(50500; "HISIndividual Field Caption 1"; Text[50])
        {
            Caption = 'Individual Field Caption 1';
            DataClassification = CustomerContent;

        }
        field(50501; "HISIndividual Field Value 1"; Text[50])
        {
            Caption = 'Individual Field Value 1';
            CaptionClass = GetIndividualFieldCaption(1);
            DataClassification = CustomerContent;

        }
        field(50502; "HISIndividual Field Caption 2"; Text[50])
        {
            Caption = 'Individual Field Caption 2';
            DataClassification = CustomerContent;

        }
        field(50503; "HISIndividual Field Value 2"; Text[50])
        {
            Caption = 'Individual Field Value 2';
            CaptionClass = GetIndividualFieldCaption(2);
            DataClassification = CustomerContent;

        }
        field(50504; "HISIndividual Field Caption 3"; Text[50])
        {
            Caption = 'Individual Field Caption 3';
            DataClassification = CustomerContent;

        }
        field(50505; "HISIndividual Field Value 3"; Text[50])
        {
            Caption = 'Individual Field Value 3';
            CaptionClass = GetIndividualFieldCaption(3);
            DataClassification = CustomerContent;

        }
        field(50506; "HISIndividual Field Caption 4"; Text[50])
        {
            Caption = 'Individual Field Caption 4';
            DataClassification = CustomerContent;

        }
        field(50507; "HISIndividual Field Value 4"; Text[50])
        {
            Caption = 'Individual Field Value 4';
            CaptionClass = GetIndividualFieldCaption(4);
            DataClassification = CustomerContent;

        }
        field(50508; "HISIndividual Field Caption 5"; Text[50])
        {
            Caption = 'Individual Field Caption 5';
            DataClassification = CustomerContent;

        }
        field(50509; "HISIndividual Field Value 5"; Text[50])
        {
            Caption = 'Individual Field Value 5';
            CaptionClass = GetIndividualFieldCaption(5);
            DataClassification = CustomerContent;

        }
        field(50510; "HISIndividual Field Caption 6"; Text[50])
        {
            Caption = 'Individual Field Caption 6';
            DataClassification = CustomerContent;

        }
        field(50512; "HISIndividual Field Value 6"; Text[50])
        {
            Caption = 'Individual Field Value 6';
            CaptionClass = GetIndividualFieldCaption(6);
            DataClassification = CustomerContent;

        }
        field(50520; "HISJob Loss Reason Code"; Code[20])
        {
            Caption = 'Job Loss Reason Code';
            DataClassification = CustomerContent;

            Editable = false;
            TableRelation = HISJobLossReason;
        }
        field(50521; "HISJob Loss Reason Description"; Text[50])
        {
            AccessByPermission = tabledata HISJobLossReason = R;
            CalcFormula = lookup(HISJobLossReason.Description where(Code = field("HISJob Loss Reason Code")));
            Caption = 'Job Loss Reason Description';

            Editable = false;
            FieldClass = FlowField;
        }
        field(50525; "HISFinal Invoice Created"; Boolean)
        {
            Caption = 'Final Invoice Created';
            DataClassification = CustomerContent;


            trigger OnValidate()
            begin
                if "HISFinal Invoice Created" then
                    CheckOpenPurchaseOrders();
            end;
        }
        field(50600; "HISJob Posting in Quote"; Boolean)
        {
            Caption = 'Job Posting in Status Quote';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                JobStatusBudgetModifCheck: Codeunit HISJobStatusBudgetModifCheck;
            begin
                if Rec."HISJob Posting in Quote" <> xRec."HISJob Posting in Quote" then
                    JobStatusBudgetModifCheck.CheckUserPermOnJobPostingBeforeValidateInJob(Rec.FieldCaption("HISJob Posting in Quote"));
            end;
        }
        field(50601; "HISDeactivated with Cl Invoice"; Boolean)
        {
            Caption = 'Deactivated with Cl. Invoice';
            DataClassification = CustomerContent;

            Editable = false;
        }
        field(50610; "HISQuote Value (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            Caption = 'Quote Value (LCY)';
            DataClassification = CustomerContent;

        }
        field(50611; "HISPurchLiability w OH.L1(LCY)"; Decimal)
        {
            CalcFormula = sum("Purchase Line"."HISOutstAmt w. OH Lvl 1 (LCY)" where("Document Type" = const(Order),
                                                                                     "Job No." = field("No.")));
            Caption = 'Purchase Liability with Overhead Level 1 (LCY)';
            Description = 'KVS: Like Field 5026058, but with Overhead Level 1 (New Field in PurchLine)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50612; "HISPurchLiability w OH.L2(LCY)"; Decimal)
        {
            CalcFormula = sum("Purchase Line"."HISOutstAmt w. OH Lvl 2 (LCY)" where("Document Type" = const(Order),
                                                                                     "Job No." = field("No.")));
            Caption = 'Purchase Liability with Overhead Level 2 (LCY)';
            Description = 'KVS: Like Field 5026058, but with Overhead  Level 2 (New Field in PurchLine)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; HISLost; Boolean)
        {
            Caption = 'Lost';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50800; "HISOutline Agreement No."; Code[20])
        {
            Caption = 'Outline Agreement No.';
            DataClassification = CustomerContent;
            TableRelation = "HISOutline Agreement";
        }

    }

    keys
    {
        key(HISKey1; HISLost) { }
    }

    trigger OnBeforeRename()
    var
        NewAdditionRate, ExistingAdditionRate : Record HISAdditionRate;
    begin
        ExistingAdditionRate.SetRange(JobNo, xRec."No.");
        if not ExistingAdditionRate.FindSet(true) then
            exit;
        repeat
            NewAdditionRate := ExistingAdditionRate;
            NewAdditionRate.JobNo := Rec."No.";
            NewAdditionRate.Insert(false);
        until ExistingAdditionRate.Next() = 0;
        ExistingAdditionRate.DeleteAll(false);
    end;

    //Unsupported feature: Property Deletion (Local) on "JobLedgEntryExist(PROCEDURE 5)".

    //Unsupported feature: Code Modification on "JobLedgEntryExist(PROCEDURE 5)".

    //procedure JobLedgEntryExist();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    Clear(JobLedgEntry);
    JobLedgEntry.SetCurrentKey("Job No.");
    JobLedgEntry.SetRange("Job No.","No.");
    #4..15
    // Stop psa119.mr

    exit(JobLedgEntry.FindFirst);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    // START KVS: Set Global
    #1..18
    */
    //end;

    //Unsupported feature: Code Modification on "UpdateCust(PROCEDURE 4)".

    //procedure UpdateCust();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if "Bill-to Customer No." <> '' then begin
      Cust.Get("Bill-to Customer No.");
      // Start psa01.mr
    #4..61
      // START PSA208.stw
      "Salesperson Code" := Cust."Salesperson Code";
      // STOP PSA208.stw
      UpdateBillToCont("Bill-to Customer No.");
      CopyDefaultDimensionsFromCustomer;
    end else begin
    #68..130
    // Stop psa96.mr

    OnAfterUpdateBillToCust(Rec);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..64
        // KT1559.DAKO++
      "Credit Booking" := Cust."Credit Booking";
      // KT1559.DAKO--
    #65..133
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: _KVSLoc_) (VariableCollection) on "TestBlocked(PROCEDURE 6)".

    //Unsupported feature: Variable Insertion (Variable: UserSetupLoc) (VariableCollection) on "TestBlocked(PROCEDURE 6)".

    //Unsupported feature: Variable Insertion (Variable: SingleInstanceMgt) (VariableCollection) on "TestBlocked(PROCEDURE 6)".

    //Unsupported feature: Code Modification on "TestBlocked(PROCEDURE 6)".

    //procedure TestBlocked();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    OnBeforeTestBlocked(Rec);

    // Start psa113.mr
    if (Status = Status::Completed) or
       "Closing Invoice created"
    then
      Error(C_PSA067,"No.");
    // Stop psa113.mr
    #9..14
    // Stop psa150.dde
      exit;
    Error(TestBlockedErr,TableCaption,"No.",Blocked);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    OnBeforeTestBlocked(Rec);

    // START KVS001.stw
    if SingleInstanceMgt.GetSkipJobChecksForAdditionCalculation then begin
      exit;
    end;
    UserSetupLoc.Get(UserId);
    // STOP KVS001.stw
    #2..4
       // START KVS001.stw
       // "Closing Invoice created"
       ("Closing Invoice created" and not UserSetupLoc."Edit Job Closing")
       // STOP KVS001.stw
    #6..17
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: HISMgt) (VariableCollection) on "UpdateDimIntoPSP(PROCEDURE 5025903)".

    //Unsupported feature: Code Modification on "UpdateDimIntoPSP(PROCEDURE 5025903)".

    //procedure UpdateDimIntoPSP();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // START PSA153.stw
    EntryChangingFunction.UpdatePSPLineFromJob(Rec,FromDeletePar,DefDimPar,UserQuestionPar);
    // STOP PSA153.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    // HIS253.DAKO++
    HISMgt.UpdateDocsFromJob(Rec,FromDeletePar,DefDimPar,UserQuestionPar);
    // HIS253.DAKO--
    */
    //end;

    //Unsupported feature: Code Modification on "CalcBudgetIndicators(PROCEDURE 5025862)".

    //procedure CalcBudgetIndicators();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // Start psa115.mr + START PSA172.stw
    // Use Global instead of local variables
    GetJobSetup;
    #4..6
      exit;
    SetFilter("PSP Job-Version Filter","Active Version No.");
    SetFilter("PSP Job-Budgetfilter","PSP Job-Version Filter");
    CalcFields("Budgeted Cost PSP","Usage Cost (LCY)","Time Liability (LCY)","Purchase Liability (LCY)");
    StockLiabilityLoc := CalcStockLiability;

    if "Budgeted Cost PSP" = 0 then
      exit;

    TotalUsageLoc :=  "Usage Cost (LCY)" + "Time Liability (LCY)" + "Purchase Liability (LCY)" + StockLiabilityLoc;
    UsageIndicatorLoc := TotalUsageLoc * 100 / "Budgeted Cost PSP";
    "Budget Usage percentage" := UsageIndicatorLoc;
    //start psa232.mr
    #20..31
    "Budget Indicator" := CompanyInfo."Red Signal Light";
    //start psa232.mr
    // Stop psa115.mr + PSA172.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..9
    // START KVS001.stw
    // CALCFIELDS("Budgeted Cost PSP","Usage Cost (LCY)","Time Liability (LCY)","Purchase Liability (LCY)");
    CalcFields("Budgeted Cost PSP","Usage Cost (LCY)","Time Liability (LCY)","Purch. Liability w. OH.L1(LCY)");
    // STOP KVS001.stw
    #11..15
    // START KVS001.stw
    // TotalUsageLoc :=  "Usage Cost (LCY)" + "Time Liability (LCY)" + "Purchase Liability (LCY)" + StockLiabilityLoc;
    TotalUsageLoc :=  "Usage Cost (LCY)" + "Time Liability (LCY)" + "Purch. Liability w. OH.L1(LCY)" + StockLiabilityLoc;
    // STOP KVS001.stw
    #17..34
    */
    //end;

    //Unsupported feature: Property Deletion (Local) on "OpenEvalEntriesExisting(PROCEDURE 5025867)".

    //Unsupported feature: Code Modification on "OpenEvalEntriesExisting(PROCEDURE 5025867)".

    //procedure OpenEvalEntriesExisting();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    jobEvalEntriesLoc.Reset;
    jobEvalEntriesLoc.SetCurrentKey("Job No.","Evaluation Book Code","G/L Integration","Posting Date");
    jobEvalEntriesLoc.SetRange("Job No.","No.");
    #4..11
        end;
      until jobEvalEntriesLoc.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    // KVS: Global!
    #1..14
    */
    //end;

    //Unsupported feature: Code Modification on "CheckToFinish(PROCEDURE 5025851)".

    //procedure CheckToFinish();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // start psa229.tl
    ResultLoc := true;
    PurchCountLoc := 0;
    SalesCountLoc := 0;

    LastDocumentTypeLoc := 0;
    LastDocumentNoLoc := '';
    PurchaseLineLoc.Reset;
    PurchaseLineLoc.SetCurrentKey("Document Type","Job No.","Document No.");
    PurchaseLineLoc.SetRange("Job No.","No.");
    if (PurchaseLineLoc.FindSet) then begin
      repeat
    #13..42
    end;
    exit (ResultLoc);
    // stop psa229.tl
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..4
    LastDocumentTypeLoc := 0;
    LastDocumentNoLoc := '';
    // HIS.DAKO++
    GetJobSetup;
    // HIS.DAKO--
    PurchaseLineLoc.Reset;
    PurchaseLineLoc.SetCurrentKey("Document Type","Job No.","Document No.");
    // HIS.DAKO++
    if JobsSetup."No Quote Check Job finish" then
      PurchaseLineLoc.SetFilter("Document Type",'<>%1',PurchaseLineLoc."Document Type"::Quote);
    // HIS.DAKO--
    #10..45
    */
    //end;

    local procedure GetIndividualFieldCaption(FieldNoPar: Integer): Text
    begin
        // START KVS001.stw
        if not (FieldNoPar in [1 .. 6]) then
            Error(C_KVS_InternalErrorErr);
        case FieldNoPar of
            1:
                exit("HISIndividual Field Caption 1");
            2:
                exit("HISIndividual Field Caption 2");
            3:
                exit("HISIndividual Field Caption 3");
            4:
                exit("HISIndividual Field Caption 4");
            5:
                exit("HISIndividual Field Caption 5");
            6:
                exit("HISIndividual Field Caption 6");
        end;
        // STOP KVS001.stw
    end;

    procedure GetIndividualFieldCaption2(FieldNoPar: Integer): Text
    begin
        // START KVS001.stw
        if not (FieldNoPar in [1 .. 6]) then
            Error(C_KVS_InternalErrorErr);
        exit(StrSubstNo(C_KVS_IndFieldCaptionTxt, FieldNoPar));
        // STOP KVS001.stw
    end;

    procedure AssistEditWithoutWriting(JobVar: Record Job): Boolean
    var
        JobsSetup: Record "Jobs Setup";
        SingleInstanceMgtLoc: Codeunit "HISSingle Instance Mgt";
        SelectedLoc: Boolean;
    begin
        // START KVS001.stw
        //GetJobSetup;
        JobsSetup.Get();
        JobsSetup.TestField("Job Nos.");
        SelectedLoc := NoSeriesMgt.SelectSeries(JobsSetup."Job Nos.", JobVar."No. Series", "No. Series");
        if SelectedLoc then
            SingleInstanceMgtLoc.SetJobNoSeries("No. Series")
        else
            SingleInstanceMgtLoc.SetJobNoSeries('');
        exit(SelectedLoc);
        // STOP KVS001.stw
    end;

    procedure CreateJobShipment(JobPar: Record Job)
    var
        JobsSetup: Record "Jobs Setup";
        JobShipment: Record "KVSPSAJob Document Header";
        JobShipmentHeader: Record "KVSPSAJob Document Header";
        JobShipmentLine: Record "KVSPSAJob Document Line";
        JobShipmentPage: Page "KVSPSAJob Shipment";
    begin
        // START KVS001.stw
        //GetJobSetup;
        JobsSetup.Get();
        JobShipmentHeader.Init();
        JobShipmentHeader."Document Type" := JobShipmentHeader."Document Type"::"Job Shipment";
        JobShipmentHeader."No." := '';
        JobShipmentHeader.Insert(true);
        JobShipmentHeader.Validate("Job No.", JobPar."No.");
        JobShipmentHeader."Posting Date" := Today;
        JobShipmentHeader.Modify();

        JobShipmentLine.Init();
        JobShipmentLine."Document Type" := JobShipmentLine."Document Type"::"Job Shipment";
        JobShipmentLine."Document No." := JobShipmentHeader."No.";
        JobShipmentLine."Line No." := 10000;
        JobShipmentLine."Job No." := JobPar."No.";
        JobShipmentLine.Validate(Type, JobShipmentLine.Type::Item);
        JobShipmentLine.Validate("No.", JobsSetup."HISItem No. for Job Shipment");
        JobShipmentLine."Position No." := '1';
        JobShipmentLine.Description := JobPar.Description;
        JobShipmentLine."Description 2" := JobPar."Description 2";
        JobShipmentLine."No Usage Posting" := true;
        JobShipmentLine.Validate(Quantity, 1);

        JobShipmentLine.Insert();

        if Confirm(C_KVS_ConfirmJobShipmentCreated, true, JobShipmentHeader."No.") then begin
            Commit();
            JobShipment.SetRange("Document Type", JobShipmentHeader."Document Type");
            JobShipment.SetRange("No.", JobShipmentHeader."No.");
            JobShipmentPage.SetTableView(JobShipment);
            JobShipmentPage.RunModal();
        end;
        // STOP KVS001.stw
    end;

    local procedure CheckOpenPurchaseOrders()
    var
        PurchaseLineLoc: Record "Purchase Line";
        HandledLoc: Boolean;
    begin
        // START KVS001.stw
        OnBeforeCheckOpenPurchaseOrders(Rec, HandledLoc);
        if HandledLoc then
            exit;

        PurchaseLineLoc.Reset();
        PurchaseLineLoc.SetRange("Job No.", "No.");
        PurchaseLineLoc.SetRange("Document Type", PurchaseLineLoc."Document Type"::Order);
        PurchaseLineLoc.SetFilter("Outstanding Quantity", '<>0');
        if not PurchaseLineLoc.IsEmpty then
            Message(C_KVS_PurchOrdersExistMsg);
        // STOP KVS001.stw
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckOpenPurchaseOrders(var JobVar: Record Job; var HandledVar: Boolean)
    begin
    end;


    procedure ShowPSPWithBudgetSales(OnlyOpenPSPLinesPar: Boolean)
    var
        PSPHeaderLoc: Record KVSPSAJobPSPHeader;
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        // DAKO++
        CalcFields("KVSPSAActive Job Budget Name", "KVSPSAActive Version No.");
        if "KVSPSAActive Version No." = '' then begin
            PSPHeaderLoc.SetRange("Job No.", "No.");
            if not PSPHeaderLoc.FindLast() then begin
                PSPHeaderLoc.Init();
                PSPHeaderLoc."Job No." := "No.";
                PSPHeaderLoc."Job Budget Name" := PSPHeaderLoc.FindStandardBudget();
                PSPHeaderLoc.CreateNew();  //Version No.
                PSPHeaderLoc.Active := true;
                PSPHeaderLoc.Insert(true);
                Commit();
            end;
        end else
            PSPHeaderLoc.Get("No.", "KVSPSAActive Job Budget Name", "KVSPSAActive Version No.");
        PSAJobPSPLineLoc.Reset();
        PSAJobPSPLineLoc.FilterGroup(2);
        PSAJobPSPLineLoc.SetRange("Job No.", "No.");
        PSAJobPSPLineLoc.SetRange("Job Budget Name", PSPHeaderLoc."Job Budget Name");
        PSAJobPSPLineLoc.SetRange("Version No.", PSPHeaderLoc."Version No.");
        PSAJobPSPLineLoc.FilterGroup(0);
        if OnlyOpenPSPLinesPar then
            PSAJobPSPLineLoc.SetRange("Work Status", PSAJobPSPLineLoc."Work Status"::open, PSAJobPSPLineLoc."Work Status"::"in progress");
        Page.Run(Page::"HISJob Budget Change Log List", PSAJobPSPLineLoc);
        // DAKO--
    end;

    procedure ShowPSPSales()
    var
        PSPHeaderLoc: Record KVSPSAJobPSPHeader;
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        // DAKO++
        CalcFields("KVSPSAActive Job Budget Name", "KVSPSAActive Version No.");
        if PSPHeaderLoc.Get("No.", "KVSPSAActive Job Budget Name", "KVSPSAActive Version No.") then begin
            PSAJobPSPLineLoc.Reset();
            PSAJobPSPLineLoc.FilterGroup(2);
            PSAJobPSPLineLoc.SetRange("Job No.", "No.");
            PSAJobPSPLineLoc.SetRange("Job Budget Name", PSPHeaderLoc."Job Budget Name");
            PSAJobPSPLineLoc.SetRange("Version No.", PSPHeaderLoc."Version No.");
            PSAJobPSPLineLoc.FilterGroup(0);
            Page.Run(Page::"HISHLG PSP Lines with Budget", PSAJobPSPLineLoc);
        end;
        // DAKO--
    end;

    //Unsupported feature: Property Modification (Fields) on "DropDown(FieldGroup 1)".

    var
        ZeroDateFormula: DateFormula;
        C_HIS_CheckWarrantyDate1Err: Label '%1 is not allowed to be before %2.';
        C_HIS_CheckWarrantyDate2Err: Label '%1 is not allowed to be after %2.';
        C_KVS_ConfirmJobShipmentCreated: Label 'Job Shipment %1 created, do you want to modify the document?';
        C_KVS_IndFieldCaptionTxt: Label 'Individual Field %1';
        C_KVS_InternalErrorErr: Label 'Internal Error. Parameter is not valid.';
        C_KVS_PurchOrdersExistMsg: Label 'There exists purchase orders which still have to be shipped.';

    local procedure CheckUserPermissionJobStatus()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        UserSetup.TestField("HISSet Job Status to Completed", true);
    end;
}
