// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-01-20  AnMa    200177341   new field "Implementierungsart"
// 2026-02-19  AnMa    200179817   new field "Klatt"

tableextension 50038 HISJob extends Job
{
    fields
    {
        modify("Bill-to Customer No.")
        {
            trigger OnAfterValidate()
            var
                Customer: Record Customer;
            begin
                if Customer.Get(Rec."Bill-to Customer No.") then
                    Rec."HISCredit Booking" := Customer."HISCredit Booking";
            end;
        }
        modify("KVSPSAClosing Invoice created")
        {
            trigger OnAfterValidate()
            begin
                if Rec."KVSPSAClosing Invoice created" then
                    BlockPSP();
            end;
        }
        modify("KVSPSAJob Type")
        {
            trigger OnAfterValidate()
            var
                JobAutoDimensionMgt: Codeunit HISJobAutoDimensionMgt;
            begin
                if (CurrFieldNo <> 0) and
                   (Rec."KVSPSAJob Type" <> xRec."KVSPSAJob Type")
                then
                    JobAutoDimensionMgt.ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("KVSPSAJob Type"), Rec."KVSPSAJob Type");
            end;
        }
        modify("KVSPSAResponsibility Center")
        {
            trigger OnBeforeValidate()
            var
                Job: Record Job;
            begin
                Job.SetLoadFields("No.");
                if Job.Get(Rec."No.") then
                    Rec.Modify(true);
            end;

            trigger OnAfterValidate()
            var
                DefDim: Record "Default Dimension";
                DimValue: Record "Dimension Value";
                GLSetup: Record "General Ledger Setup";
                ExistingAdditionRate, NewAdditionRate : Record HISAdditionRate;
                Management: Codeunit HISManagement;
            begin
                GLSetup.Get();
                DefDim."Dimension Code" := GLSetup."Global Dimension 1 Code";
                DefDim."Dimension Value Code" := Rec."Global Dimension 1 Code";
                if Rec."Global Dimension 1 Code" = '' then
                    Management.UpdateDocsFromJob(Rec, true, DefDim, true)
                else begin
                    DimValue.Get(DefDim."Dimension Code", DefDim."Dimension Value Code");
                    Management.UpdateDocsFromJob(Rec, false, DefDim, true);
                end;

                ExistingAdditionRate.Reset();
                ExistingAdditionRate.SetRange(JobNo, Rec."No.");
                if ExistingAdditionRate.FindSet(true) then
                    repeat
                        if not NewAdditionRate.Get(Rec."KVSPSAResponsibility Center", ExistingAdditionRate.JobNo, ExistingAdditionRate.WorkPackageCode, ExistingAdditionRate.AdditionCode, ExistingAdditionRate.GeneralProductPostingGroup, ExistingAdditionRate.StartingDate) then begin
                            NewAdditionRate := ExistingAdditionRate;
                            NewAdditionRate.ResponsibilityCenter := Rec."KVSPSAResponsibility Center";
                            NewAdditionRate.UpdateDefaultRate();
                            NewAdditionRate.Insert();
                            ExistingAdditionRate.Delete(false);
                        end;
                    until ExistingAdditionRate.Next() = 0;
            end;
        }
        modify("Person Responsible")
        {
            trigger OnAfterValidate()
            var
                AuditHeader: Record "HISAudit Header";
            begin
                if Rec."Person Responsible" <> '' then begin
                    AuditHeader.SetRange("Responsible Resource No.", xRec."Person Responsible");
                    AuditHeader.SetRange("Job No.", Rec."No.");
                    AuditHeader.ModifyAll("Responsible Resource No.", Rec."Person Responsible");
                end;
            end;
        }
        modify("Sell-to Contact No.")
        {
            trigger OnAfterValidate()
            var
                JobAutoDimensionMgt: Codeunit HISJobAutoDimensionMgt;
            begin
                if Rec."Sell-to Country/Region Code" <> xRec."Sell-to Country/Region Code" then
                    JobAutoDimensionMgt.ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("Sell-to Country/Region Code"), Rec."Sell-to Country/Region Code");
            end;
        }
        modify("Sell-to Customer No.")
        {
            trigger OnAfterValidate()
            var
                Customer: Record Customer;
                KVSPSAJobTemplate: Record "KVSPSAJob Template";
                JobAutoDimensionMgt: Codeunit HISJobAutoDimensionMgt;
                UserSetupMgt: Codeunit "User Setup Management";
            begin
                // Prio 1: Projektvorlage
                if Rec."KVSPSAResponsibility Center" = '' then
                    if KVSPSAJobTemplate.Get(Rec."KVSPSAPSP Job Template Code") then
                        if KVSPSAJobTemplate."HISResponsibility Center" <> '' then
                            Rec.Validate("KVSPSAResponsibility Center", KVSPSAJobTemplate."HISResponsibility Center");

                // Prio 2: Einstellung Debitor
                if Rec."KVSPSAResponsibility Center" = '' then
                    if Customer.Get(Rec."Sell-to Customer No.") then
                        if Customer."Responsibility Center" <> '' then
                            Rec.Validate("KVSPSAResponsibility Center", UserSetupMgt.GetRespCenter(6, Customer."Responsibility Center"));

                if Rec."Sell-to Country/Region Code" <> xRec."Sell-to Country/Region Code" then
                    JobAutoDimensionMgt.ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("Sell-to Country/Region Code"), Rec."Sell-to Country/Region Code");
            end;
        }
        modify(Status)
        {
            trigger OnBeforeValidate()
            var
                UserSetupLoc: Record "User Setup";
                JobStatusBudgetModifCheck: Codeunit HISJobStatusBudgetModifCheck;
                C_KVS_NoAllowancetoChangeStatusErr: Label 'You have, regarding to field %1 in user setup, no allowance to change the job status.';
            begin
                if Rec.Status <> xRec.Status then begin
                    if JobStatusBudgetModifCheck.RecordMustBeChecked() then
                        Error(C_KVS_NoAllowancetoChangeStatusErr, UserSetupLoc.FieldCaption("HISAllow Job Status Change"));
                    if Rec.Status = Enum::"Job Status"::Completed then begin
                        UserSetupLoc.Get(UserId);
                        UserSetupLoc.TestField("HISSet Job Status to Completed", true);
                    end;
                end;
            end;

            trigger OnAfterValidate()
            var
                JobPSPLine: Record KVSPSAJobPSPLine;
                ConfirmMgt: Codeunit "Confirm Management";
                ConfirmLabel: Label 'Do you want to update Work Status of all empty PSP-Lines to Open?';
            begin
                if (xRec.Status in [xRec.Status::Planning, xRec.Status::Quote]) and (Rec.Status = Rec.Status::Open) then begin
                    JobPSPLine.SetRange("Job No.", Rec."No.");
                    JobPSPLine.SetRange("Version No.", Rec."KVSPSAActive Version No.");
                    JobPSPLine.SetRange(Type, JobPSPLine.Type::"Work Package");
                    JobPSPLine.SetRange("Work Status", JobPSPLine."Work Status"::" ");
                    //if not JobPSPLine.IsEmpty then
                    if ConfirmMgt.GetResponseOrDefault(ConfirmLabel, true) then
                        UpdatePSPLineWorkStatusOpen(JobPSPLine);
                end;
            end;
        }
        field(50000; "HISPostings Allowed Until"; Date)
        {
            Caption = 'Postings allowed until';
            DataClassification = CustomerContent;
        }
        field(50001; "HISWarranty Begin Date"; Date)
        {
            Caption = 'Warranty Begin Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                C_HIS_CheckWarrantyDate2Err: Label '%1 is not allowed to be after %2.';
            begin
                if "HISWarranty End Date" <> 0D then
                    if "HISWarranty End Date" < "HISWarranty Begin Date" then
                        Error(C_HIS_CheckWarrantyDate2Err, FieldCaption("HISWarranty Begin Date"), FieldCaption("HISWarranty End Date"));

                if "HISWarranty Duration" <> ZeroDateFormula then
                    if "HISWarranty Begin Date" <> 0D then
                        "HISWarranty End Date" := CalcDate("HISWarranty Duration", "HISWarranty Begin Date");
            end;
        }
        field(50002; "HISWarranty End Date"; Date)
        {
            Caption = 'Warranty End Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            var
                CheckWarrantyDate1Err: Label '%1 is not allowed to be before %2.';
            begin
                if ("HISWarranty Begin Date" <> 0D) and ("HISWarranty End Date" <> 0D) then
                    if "HISWarranty Begin Date" > "HISWarranty End Date" then
                        Error(CheckWarrantyDate1Err, FieldCaption("HISWarranty End Date"), FieldCaption("HISWarranty Begin Date"));
            end;
        }
        field(50003; "HISWarranty Duration"; DateFormula)
        {
            Caption = 'Warranty Duration';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "HISWarranty Duration" <> ZeroDateFormula then
                    if "HISWarranty Begin Date" <> 0D then
                        "HISWarranty End Date" := CalcDate("HISWarranty Duration", "HISWarranty Begin Date")
                    else
                        if "HISPlanned Warranty Begin Date" <> 0D then
                            "HISWarranty End Date" := CalcDate("HISWarranty Duration", "HISPlanned Warranty Begin Date");
            end;
        }
        field(50004; "HISPlanned Warranty Begin Date"; Date)
        {
            Caption = 'Planned Warranty Begin Date';
            DataClassification = CustomerContent;

            trigger OnValidate()
            begin
                if "HISWarranty Begin Date" = 0D then
                    if "HISWarranty Duration" <> ZeroDateFormula then
                        if "HISPlanned Warranty Begin Date" <> 0D then
                            "HISWarranty End Date" := CalcDate("HISWarranty Duration", "HISPlanned Warranty Begin Date");
            end;
        }
        field(50005; HISLost; Boolean)
        {
            Caption = 'Lost';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50006; HISForecastFinished; Boolean)
        {
            Caption = 'Forecast Finished';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50008; HISPriority; Option)
        {
            Caption = 'Priority';
            DataClassification = CustomerContent;
            OptionCaption = ' ,A,B,C,D,E,F,G';
            OptionMembers = " ",A,B,C,D,E,F,G;
        }
        field(50009; "HISOrder Estimation"; Integer)
        {
            Caption = 'Order Estimation';
            DataClassification = CustomerContent;
            MaxValue = 100;
            MinValue = 0;
        }
        field(50010; HISPostSalesInvAmountAdv; Decimal)
        {
            CalcFormula = sum("Sales Invoice Line".Amount where("Job No." = field("No."),
                                                                 KVSADVAdvance = const(true)));
            Caption = 'Post. Sales Inv. Amount Adv.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50011; "HISJob Proceeds"; Decimal)
        {
            CalcFormula = sum(KVSPSAJobPSPLine."Total Price (ICY)" where(Type = const("Work Package"),
                                                                            "Job No." = field("No."),
                                                                            Active = const(true)));
            Caption = 'Job Proceeds';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50012; "HISRequest Date"; Date)
        {
            Caption = 'Request Date';
            DataClassification = CustomerContent;
        }
        field(50013; "HISOffer Date"; Date)
        {
            Caption = 'Offer Date';
            DataClassification = CustomerContent;
        }
        field(50014; HISPostSalesCrMAmountAdv; Decimal)
        {
            CalcFormula = sum("Sales Cr.Memo Line".Amount where("Job No." = field("No."),
                                                                 KVSADVAdvance = const(true)));
            Caption = 'Post. Sales CrM. Amount Adv.';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50015; HISNoOfArchivedPurchOrders; Integer)
        {
            CalcFormula = count("Purchase Header Archive" where("Document Type" = const(Order),
                                                                 "KVSPSAJob No." = field("No.")));
            Caption = 'No. of archived Purch. Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50017; "HISCredit Booking"; Boolean)
        {
            Caption = 'Credit Booking';
            DataClassification = CustomerContent;
        }
        field(50020; "HISNo. of Sub Jobs"; Integer)
        {
            CalcFormula = count(Job where("KVSPSAExt. Job No." = field("No.")));
            Caption = 'No. of Sub Jobs';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50030; "HISOrder Date"; Date)
        {
            Caption = 'Order Date';
            DataClassification = CustomerContent;
        }
        field(50031; "HISShipping Date"; Date)
        {
            Caption = 'Shipping Date';
            DataClassification = CustomerContent;
        }
        field(50032; "HISPlanned Ending Date"; Date)
        {
            Caption = 'Planned Ending Date';
            DataClassification = CustomerContent;
        }
        field(50035; HISPrepaymentClosingDate; Date)
        {
            Caption = 'Prepayment Closing Date';
            DataClassification = CustomerContent;
        }
        field(50040; "HISBusiness Area"; Code[20])
        {
            Caption = 'Business Area';
            DataClassification = CustomerContent;
            TableRelation = "HISBusiness Area";
        }
        field(50016; "HISBudgeted Cost PSP Active"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = sum(KVSPSAJobPSPLine."Total Cost (LCY)" where(
                "Job No." = field("No."),
                "Version No." = field("KVSPSAActive Version No."),
                "Job Budget Name" = field("KVSPSAPSP Job-Budgetfilter"),
                Type = const("Work Package"),
                "No." = field("KVSPSAWork Package Filter"),
                "Phase Code" = field("KVSPSAPhase Filter"),
                "Task Code" = field("KVSPSATask Filter"),
                "Step Code" = field("KVSPSAStep Filter"),
                "Starting Date" = field("Posting Date Filter")));
            Caption = 'Budgeted Cost WBS (active)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50041; HISDimensionsInPSPmissing; Boolean)
        {
            CalcFormula = exist(KVSPSAJobPSPLine where(
                "Job No." = field("No."),
                "Version No." = field("KVSPSAActive Version No."),
                Type = const("Work Package"),
                "No." = filter(<> ''),
                "Dimension Set ID" = const(0)));
            Caption = 'Dimensions in PSP missing';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50050; "HISJob Content"; Text[250])
        {
            Caption = 'Job Content';
            DataClassification = CustomerContent;
        }
        field(50051; "HISJob Phase"; Code[20])
        {
            Caption = 'Job Phase';
            DataClassification = CustomerContent;
            TableRelation = HISAttribute.Code where(
                "Table No." = const(Database::Job));
        }
        field(50052; HISStrategy; Text[250])
        {
            Caption = 'Strategy';
            DataClassification = CustomerContent;
        }
        field(50053; HISPM; Boolean)
        {
            Caption = 'PM';
            DataClassification = CustomerContent;
        }
        field(50054; "HISAT FT"; Boolean)
        {
            Caption = 'AT FT';
            DataClassification = CustomerContent;
        }
        field(50055; "HISAT RGB"; Boolean)
        {
            Caption = 'AT RBG';
            DataClassification = CustomerContent;
        }
        field(50056; "HISHiLIS WMS"; Boolean)
        {
            Caption = 'HiLIS WMS';
            DataClassification = CustomerContent;
        }
        field(50057; "HISNo. of FT-Drives"; Decimal)
        {
            Caption = 'No. of FT-Drives';
            DataClassification = CustomerContent;
        }
        field(50058; "HISStorage Type"; Option)
        {
            Caption = 'Storage Type';
            DataClassification = CustomerContent;
            OptionCaption = 'built-in,silo';
            OptionMembers = "built-in",silo;
        }
        field(50059; "HISNo. of Pitches"; Decimal)
        {
            Caption = 'No. of Pitches';
            DataClassification = CustomerContent;
        }
        field(50060; "HISNo. of Robots"; Decimal)
        {
            Caption = 'No. of Robots';
            DataClassification = CustomerContent;
        }
        field(50061; HISPenalized; Boolean)
        {
            Caption = 'Penalized';
            DataClassification = CustomerContent;
        }
        field(50062; "HISBranch of Contact"; Code[10])
        {
            CalcFormula = max("Contact Industry Group"."Industry Group Code" where("Contact No." = field("Sell-to Contact No.")));
            Caption = 'Branch of Contact';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50063; "HISStart of Assembly"; Date)
        {
            Caption = 'Start of Assembly';
            DataClassification = CustomerContent;
        }
        field(50064; HISSOP; Date)
        {
            Caption = 'SOP';
            DataClassification = CustomerContent;
        }
        field(50065; HISDB1; Decimal)
        {
            Caption = 'DB1';
            DataClassification = CustomerContent;
        }
        field(50066; HISDB2; Decimal)
        {
            Caption = 'DB2';
            DataClassification = CustomerContent;
        }
        field(50067; "HISBranch Description"; Text[100])
        {
            CalcFormula = lookup("Industry Group".Description where(Code = field("HISBranch of Contact")));
            Caption = 'Branch Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50068; "HISNo. of RBG"; Decimal)
        {
            Caption = 'No. of RBG';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 0;
        }
        field(50070; "HISVT Job No."; Code[20])
        {
            Caption = 'VT Job No.';
            DataClassification = CustomerContent;
            TableRelation = Job."No.";
        }
        field(50071; "HISJob Classification"; Option)
        {
            Caption = 'Job Classification';
            DataClassification = CustomerContent;
            OptionCaption = ' ,A,B,C';
            OptionMembers = " ",A,B,C;
        }
        field(50075; "HISProduct Comm. Grp. Code"; Code[10])
        {
            Caption = 'Product Comm. Grp. Code';
            DataClassification = CustomerContent;
            TableRelation = KVSKBAProductCommissionGroup;
        }
        field(50076; "HISProtection class"; Enum HISProtectionClass)
        {
            Caption = 'Protection Class';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                "HISInfoSecurity requirement" := SetSecurity("HISProtection class", "HISProject risk assessment");
            end;
        }
        field(50077; "HISProject risk assessment"; Enum HISProjectRiskAssessment)
        {
            Caption = 'Project risk assessment';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                "HISInfoSecurity requirement" := SetSecurity("HISProtection class", "HISProject risk assessment");
            end;
        }
        field(50078; "HISInfoSecurity requirement"; Enum "HISInfoSecurity requirement")
        {
            Caption = 'Information Security requirement';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50079; "HISNo. of AGV"; Integer)
        {
            Caption = 'No. of AGV';
            DataClassification = CustomerContent;
        }
        field(50080; "HISNo. of Ports"; Decimal)
        {
            Caption = 'No. of Ports';
            DataClassification = CustomerContent;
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
            TableRelation = Resource."No.";
        }
        field(50086; "HISPL AT Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISPL AT")));
            Caption = 'PL AT Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50087; "HISPL IT"; Code[20])
        {
            Caption = 'PL IT';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
        }
        field(50088; "HISPL IT Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISPL IT")));
            Caption = 'PL IT Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50089; "HISNo. of Pick-Robots"; Integer)
        {
            Caption = 'No. of Pick-Robots';
            DataClassification = CustomerContent;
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
            Editable = false;
            FieldClass = FlowField;
        }
        field(50091; "HISOptional Audit Result"; Decimal)
        {
            CalcFormula = average("HISAudit Header".Rating where(
                "Audit Type" = const(Job),
                "Audit Reference" = field("No."),
                "Relevant to Assessment" = const(true),
                Date = field("Posting Date Filter"),
                Optional = const(true),
                Status = const(Released)));
            Caption = 'Optional Audit Result';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50095; HISReplicated; Boolean)
        {
            Caption = 'Replicated';
            DataClassification = CustomerContent;
            Editable = true;
        }
        field(50096; HISOpeningDate; Date)
        {
            Caption = 'Opening Date';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50099; "HISCommission Posted (SP2)"; Boolean)
        {
            Caption = 'Commission Posted (SP2)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50100; "HISCommission Posted (SP)"; Boolean)
        {
            Caption = 'Commission Posted (SP)';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(50101; HISPartialFinalInvAgreement; Boolean)
        {
            Caption = 'Partial Final Invoice Agreement';
            DataClassification = CustomerContent;
        }
        // Start HIS Ticket#200186880
        field(50102; "HISApplication Engineer"; Code[20])
        {
            Caption = 'Application Engineer';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
        }
        field(50103; "HISApplication Engineer Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISApplication Engineer")));
            Caption = 'Application Engineer Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50104; "HISCAD Designer"; Code[20])
        {
            Caption = 'CAD Designer';
            DataClassification = CustomerContent;
            TableRelation = Resource."No.";
        }
        field(50105; "HISCAD Designer Name"; Text[100])
        {
            CalcFormula = lookup(Resource.Name where("No." = field("HISCAD Designer")));
            Caption = 'CAD Designer Name';
            Editable = false;
            FieldClass = FlowField;
        }
        // Stop HIS Ticket#200186880
        // Start HIS Ticket#200177341
        field(50150; "HISImplementation type"; Option)
        {
            Caption = 'Implementation Type';
            DataClassification = CustomerContent;
            OptionCaption = ' ,Brownfield,Greenfield';
            OptionMembers = " ",Brownfield,Greenfield;
        }
        // Stop HIS Ticket#200177341
        // Start HIS Ticket#20017981
        field(50151; HISKlatt; Boolean)
        {
            Caption = 'Klatt';
            DataClassification = CustomerContent;
        }

        // Stop HIS Ticket#200179817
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
        field(50530; HISNoOfArchivedSalesQuotes; Integer)
        {
            CalcFormula = count("Sales Header Archive" where("Document Type" = const(Quote),
                                                                 "KVSPSAJob No." = field("No.")));
            Caption = 'No. of archived Sales Quotes';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50531; HISNoOfArchivedSalesOrders; Integer)
        {
            CalcFormula = count("Sales Header Archive" where("Document Type" = const(Order),
                                                                 "KVSPSAJob No." = field("No.")));
            Caption = 'No. of archived Sales Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50532; HISNoOfPurchOrderLines; Integer)
        {
            CalcFormula = count("Purchase Line" where("Document Type" = const(Order),
                                                       "Job No." = field("No.")));
            Caption = 'No. of Purch. Order Lines';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50533; HISNoOfPostedSalesInvLines; Integer)
        {
            CalcFormula = count("Sales Invoice Line" where("Job No." = field("No.")));
            Caption = 'No. of Posted Sales Inv. Lines';
            Editable = false;
            FieldClass = FlowField;
        }
        // Start HIS Ticket#200188890
        field(50534; HISNoOfTransferOrders; Integer)
        {
            CalcFormula = count("Transfer Header" where("Shortcut Dimension 2 Code" = field("No.")));
            Caption = 'No. of Transfer Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50535; HISNoOfTransferOrderArchives; Integer)
        {
            CalcFormula = count(HISTransferOrderArchiveHeader where("Shortcut Dimension 2 Code" = field("No.")));
            Caption = 'No. of Transfer Order Archives';
            Editable = false;
            FieldClass = FlowField;
        }
        // Stop HIS Ticket#200188890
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
            CalcFormula = sum("Purchase Line".HISOutstAmtWithOHLvl1LCY where("Document Type" = const(Order),
                                                                                     "Job No." = field("No.")));
            Caption = 'Purchase Liability with Overhead Level 1 (LCY)';
            Description = 'KVS: Like Field 5026058, but with Overhead Level 1 (New Field in PurchLine)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50612; "HISPurchLiability w OH.L2(LCY)"; Decimal)
        {
            CalcFormula = sum("Purchase Line".HISOutstAmtWithOHLvl2LCY where("Document Type" = const(Order),
                                                                                     "Job No." = field("No.")));
            Caption = 'Purchase Liability with Overhead Level 2 (LCY)';
            Description = 'KVS: Like Field 5026058, but with Overhead  Level 2 (New Field in PurchLine)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50800; "HISOutline Agreement No."; Code[20])
        {
            Caption = 'Outline Agreement No.';
            DataClassification = CustomerContent;
            TableRelation = "HISOutline Agreement";
            trigger OnValidate()
            var
                KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
            begin
                if Rec."HISOutline Agreement No." = xRec."HISOutline Agreement No." then
                    exit;

                // Update PSP Lines (Even not active one)
                KVSPSAJobPSPLine.Reset();
                KVSPSAJobPSPLine.SetRange("Job No.", Rec."No.");
                KVSPSAJobPSPLine.SetRange(HISOutlineAgreementPerformance, true);
                if KVSPSAJobPSPLine.FindSet(true) then
                    repeat
                        KVSPSAJobPSPLine.Validate("HISOutline Agreement No.", Rec."HISOutline Agreement No.");
                        KVSPSAJobPSPLine.Modify(false);
                    until KVSPSAJobPSPLine.Next() = 0;
            end;
        }
    }

    keys
    {
        key(HISKey1; HISLost) { }
        key(HISKey2; HISForecastFinished) { }
        key(HISKey3; "Sell-to Customer No.") { }
    }

    trigger OnInsert()
    var
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.Get();
        Rec."HISJob Posting in Quote" := JobsSetup."KVSPSAJob Posting in Quote";
    end;

    trigger OnAfterInsert()
    var
        JobAutoDimensionMgt: Codeunit HISJobAutoDimensionMgt;
    begin
        if Rec."KVSPSAJob Type" <> '' then
            JobAutoDimensionMgt.ValidateShortCutDimFromMapping(Rec, Rec.FieldNo("KVSPSAJob Type"), Rec."KVSPSAJob Type");
    end;

    trigger OnBeforeRename()
    var
        ExistingAdditionRate, NewAdditionRate : Record HISAdditionRate;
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

    var
        ZeroDateFormula: DateFormula;
        NoSeriesCode: Code[20];
        InternalErrorErr: Label 'Internal Error. Parameter is not valid.';

    procedure GetIndividualFieldCaption2(IndividualFieldNumber: Integer): Text
    var
        IndividualFieldCaptionTxt: Label 'Individual Field %1';
    begin
        if not (IndividualFieldNumber in [1 .. 6]) then
            Error(InternalErrorErr);
        exit(StrSubstNo(IndividualFieldCaptionTxt, IndividualFieldNumber));
    end;

    procedure HISGetNoSeriesForNewJob(): Code[20]
    begin
        exit(NoSeriesCode);
    end;

    procedure HISSetNoSeriesForNewJob(NewValue: Code[20])
    begin
        NoSeriesCode := NewValue;
    end;

    internal procedure AssistEditWithoutWriting(JobVar: Record Job): Boolean
    var
        JobsSetup: Record "Jobs Setup";
        SingleInstanceMgtLoc: Codeunit HISSingleInstanceManagement;
        NoSeries: Codeunit "No. Series";
        SelectedNumberSeries: Boolean;
    begin
        JobsSetup.Get();
        JobsSetup.TestField("Job Nos.");
        SelectedNumberSeries := NoSeries.LookupRelatedNoSeries(JobsSetup."Job Nos.", Rec."No. Series");
        if SelectedNumberSeries then
            SingleInstanceMgtLoc.SetJobNoSeries(Rec."No. Series")
        else
            SingleInstanceMgtLoc.SetJobNoSeries('');
        exit(SelectedNumberSeries);
    end;

    internal procedure CheckUserPermissionJobStatus()
    var
        UserSetup: Record "User Setup";
    begin
        UserSetup.Get(UserId);
        UserSetup.TestField("HISSet Job Status to Completed", true);
    end;

    internal procedure CreateJobShipment(JobPar: Record Job)
    var
        JobsSetup: Record "Jobs Setup";
        CreatedJobShipmentHeader: Record "KVSPSAJob Document Header";
        JobShipmentHeader: Record "KVSPSAJob Document Header";
        JobShipmentLine: Record "KVSPSAJob Document Line";
        ConfirmJobShipmentCreatedQst: Label 'Job Shipment %1 created, do you want to modify the document?';
    begin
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

        Commit();
        if Confirm(ConfirmJobShipmentCreatedQst, true, JobShipmentHeader."No.") then begin
            CreatedJobShipmentHeader := JobShipmentHeader;
            CreatedJobShipmentHeader.SetRecFilter();
            Page.Run(Page::"KVSPSAJob Shipment", JobShipmentHeader)
        end;
    end;

    internal procedure HISShowChangeLogEntries()
    var
        ChangeLogEntry: Record "Change Log Entry";
    begin
        ChangeLogEntry.SetCurrentKey("Table No.", "Primary Key Field 1 Value");
        ChangeLogEntry.Ascending(false);
        ChangeLogEntry.FilterGroup(2);
        ChangeLogEntry.SetRange("Table No.", Database::Job);
        ChangeLogEntry.SetRange("Primary Key Field 1 Value", Rec."No.");
        ChangeLogEntry.FilterGroup(0);
        Page.RunModal(Page::"Change Log Entries", ChangeLogEntry);
    end;

    internal procedure HISStartForecastProcess()
    var
        Job: Record Job;
    begin
        Rec.TestField(HISForecastFinished, false);

        Job := Rec;
        Job.FilterGroup := 2;
        Job.SetRecFilter();
        Job.FilterGroup := 0;

        Page.RunModal(Page::HISJobForecastWizard, Job);
    end;

    local procedure BlockPSP()
    var
        KVSPSAJobPSPHeader: Record KVSPSAJobPSPHeader;
    begin
        KVSPSAJobPSPHeader.Reset();
        KVSPSAJobPSPHeader.SetRange("Job No.", Rec."No.");
        if KVSPSAJobPSPHeader.FindSet() then
            repeat
                KVSPSAJobPSPHeader.Validate(Blocked, true);
                KVSPSAJobPSPHeader.Modify();
            until KVSPSAJobPSPHeader.Next() = 0;
    end;

    local procedure CheckOpenPurchaseOrders()
    var
        PurchaseLineLoc: Record "Purchase Line";
        PurchOrdersExistMsg: Label 'There exists purchase orders which still have to be shipped.';
    begin
        PurchaseLineLoc.Reset();
        PurchaseLineLoc.SetRange("Job No.", "No.");
        PurchaseLineLoc.SetRange("Document Type", PurchaseLineLoc."Document Type"::Order);
        PurchaseLineLoc.SetFilter("Outstanding Quantity", '<>0');
        if not PurchaseLineLoc.IsEmpty then
            Message(PurchOrdersExistMsg);
    end;

    local procedure GetIndividualFieldCaption(FieldNoPar: Integer): Text
    begin
        if not (FieldNoPar in [1 .. 6]) then
            Error(InternalErrorErr);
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
    end;

    local procedure SetSecurity(ProtectionClass: Enum HISProtectionClass; RiskAssessment: Enum HISProjectRiskAssessment): Enum "HISInfoSecurity requirement"
    begin
        case
            ProtectionClass of
            ProtectionClass::normal:
                case RiskAssessment of
                    RiskAssessment::"non-critical":
                        exit(Enum::"HISInfoSecurity requirement"::low);
                    RiskAssessment::critical:
                        exit(Enum::"HISInfoSecurity requirement"::medium);
                    RiskAssessment::"very critical":
                        exit(Enum::"HISInfoSecurity requirement"::"check rating");
                end;
            ProtectionClass::high:
                case RiskAssessment of
                    RiskAssessment::"non-critical":
                        exit(Enum::"HISInfoSecurity requirement"::"check rating");
                    RiskAssessment::critical:
                        exit(Enum::"HISInfoSecurity requirement"::high);
                    RiskAssessment::"very critical":
                        exit(Enum::"HISInfoSecurity requirement"::high);
                end;
            ProtectionClass::"very high":
                case RiskAssessment of
                    RiskAssessment::"non-critical":
                        exit(Enum::"HISInfoSecurity requirement"::"check rating");
                    RiskAssessment::critical:
                        exit(Enum::"HISInfoSecurity requirement"::"very high");
                    RiskAssessment::"very critical":
                        exit(Enum::"HISInfoSecurity requirement"::"very high");
                end;
        end;
    end;

    local procedure UpdatePSPLineWorkStatusOpen(var JobPSPLine: Record KVSPSAJobPSPLine);
    begin
        //JobPSPLine.LockTable(true, true);
        if JobPSPLine.FindSet(true) then
            repeat
                JobPSPLine.Validate("Work Status", JobPSPLine."Work Status"::open);
                JobPSPLine.Modify(true);
            until JobPSPLine.Next() = 0;
    end;
}
