tableextension 50013 HIStableextension50013 extends "Purchase Header"
{
    // #1..212
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-04  stw     51           New Field "Outst. Amt. w. OH (LCY)"
    //                         105          New Qst. on RecreatePurchLines
    //                         153          Do not Allow Status Lost in Job Tablerelation
    //                         239/255/619  New Field HISFinishEntry
    //                         195          New Field added: 90000 "Job No. Filter" Code20
    //                         712          Code changed in Posting Date - OnValidate
    //                         1160         No Deletion of Released Orders
    //                         1523         Keep Price Origin in RecreatePurchLines
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS008  2019-09-29  DAKO                 Finish Entry - OnValidate: Job Validation
    // 002 HIS013  2019-10-07  DAKO                 Set Purchase Order Type and Purchaser Code from Setup
    // 003 HIS038  2019-12-16  DAKO                 GetPurchaserFromUserID only when Purchaser is empty
    // 004 HIS058  2020-02-04  DAKO   100050264     New Fields "Origin E-Mail Date", "Origin E-Mail Subject" --> !!Only 50 long instead 200!!
    // 005 HIS060  2020-02-06  DAKO   100050268     New Field "HISaWF Amount"
    // 006 HIS073  2020-04-29  DAKO   x
    // 007 HIS087  2020-05-27  DAKO   100054960     New Field "Remaining Pmt. Disc. possible"
    // 008 HIS135  2020-10-13  DAKO   KT1298        New Field "Ship-to Job Code"
    // 009 HIS145  2020-10-27  DAKO   100054357     New Fields "HISaWF Status Code", "HISaWF Status Name", "HISaWF Work Package Code", "HISaWF Part Project Leader"
    // 010 HIS146  2020-10-29  DAKO   HIS146        New Field "HISCustomer Reference"
    // 011 HIS166  2020-12-17  DAKO   HIS166        New Field "Audit mandatory", Finish Entry - OnValidate Call Mandatory Audit Check
    // 012 HIS196  2021-02-02  DAKO   200043958     New Field "HISaWF Archive"
    // 013 HIS210  2021-02-24  DAKO   HIS210        Recreate Purch.Lines: Keep Order Info
    // 014 HIS218  2021-03-02  DAKO   200046582     New Function "CheckPostingGroupsForInvoice"
    // 015 HIS220  2021-03-04  DAKO   200044362     Finish Entry - On Validate: Check Min. Order Value
    // 016 HIS375  2022-01-12  DAKO   HIS375        Finish Entry take new Buttons on Puch. Order / Inv in account
    // 017 HIS399  2022-02-23  DAKO   200067400     New Field "Receipt not later than"
    // 018 HIS415  2022-03-25  DAKO   HIS415        Recreate Purch.Lines: Keep Date Info's
    // 019 HIS438  2022-05-04  DAKO   200072313     Recreate Purch.Lines: Keep Price and Vendor Item No.
    // 020 HIS468  2022-08-02  DAKO   200077808     New Field "Company Contact No."
    // 021 HIS470  2022-08-29  DAKO   HIS470        GetPurchaserFromUserID also for Quotes
    // 022 HIS     2023-02-10  DAKO                 No Filter Parameter on Language fpr awf Status Name
    // 023 HIS     2023-02-16  DAKO                 New Field "Bid Deadline", "Vendor Quote No."
    // 024 HIS     2023-12-07  DAKO                 New Field "Calc. Order No."
    fields
    {
        // modify("Job No.")
        // {
        //     TableRelation = Job."No." WHERE (Blocked = FILTER (" " | Times),
        //                                      Status = FILTER (<> Completed & <> Lost));
        //     Description = 'KVS Extend TableRelation';
        // }


        //Unsupported feature: Code Modification on ""Posting Date"(Field 20).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestField("Posting Date");
        TestNoSeriesDate(
          "Posting No.","Posting No. Series",
        #4..8
          "Prepmt. Cr. Memo No.","Prepmt. Cr. Memo No. Series",
          FieldCaption("Prepmt. Cr. Memo No."),FieldCaption("Prepmt. Cr. Memo No. Series"));

        if "Incoming Document Entry No." = 0 then
          Validate("Document Date","Posting Date");

        if ("Document Type" in ["Document Type"::Invoice,"Document Type"::"Credit Memo"]) and
        #16..28

        if PurchLinesExist then
          JobUpdatePurchLines(SkipJobCurrFactorUpdate);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11
        // START KVS001.stw
        // IF "Incoming Document Entry No." = 0 THEN
        GeneralLedgerSetupLoc.Get;
        if (GeneralLedgerSetupLoc."Don't Update Doc. Date Auto." and
            not ("Document Type" in ["Document Type"::Invoice,"Document Type"::"Credit Memo"]) and
            ("Incoming Document Entry No." = 0) and
            ((CurrFieldNo = FieldNo("Posting Date")) or
              ("Document Date" = 0D))) or
            (not GeneralLedgerSetupLoc."Don't Update Doc. Date Auto." and
             ("Incoming Document Entry No." = 0))
        then
        // STOP KVS001.stw
        #13..31
        */
        //end;


        //Unsupported feature: Code Modification on ""Buy-from Contact No."(Field 5052).OnValidate".

        //trigger "(Field 5052)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestStatusOpen;

        if "Buy-from Contact No." <> '' then
        #4..24
          if ContBusinessRelation.FindByRelation(ContBusinessRelation."Link to Table"::Vendor,"Buy-from Vendor No.") then
            if ContBusinessRelation."Contact No." <> Cont."Company No." then
              Error(Text038,Cont."No.",Cont.Name,"Buy-from Vendor No.");
        end;

        UpdateBuyFromVend("Buy-from Contact No.");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..27
          // HIS468.DAKO++
          if Cont.Type = Cont.Type::Company then
            "Company Contact No." := Cont."No."
          else
            "Company Contact No." := Cont."Company No.";
          // HIS468.DAKO--
        #28..30
        */
        //end;


        //Unsupported feature: Code Modification on ""Job No."(Field 5025856).OnValidate".

        //trigger "(Field 5025856)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA019.stw
        // Start psa09.mr
        // IF jobLoc.GET THEN
        #4..11
        // START PSA022.stw + PSA042.stw
        GetVend("Buy-from Vendor No.");
        PurchaseHeaderLoc := Rec;
        Validate("Responsibility Center",UserSetupMgt.GetJobRespCenter(1,JobLoc."Responsibility Center",Vend."Responsibility Center"));
        // STOP PSA022.stw

        if PurchaseHeaderLoc."Responsibility Center" = "Responsibility Center" then begin
        #19..28
        // START PSA024.stw
        CalcFields("Job Description");
        // STOP PSA024.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14
        // HIS.DAKO++
        if "Responsibility Center" <> UserSetupMgt.GetJobRespCenter(1,JobLoc."Responsibility Center",Vend."Responsibility Center") then
        // HIS.DAKO--
          Validate("Responsibility Center",UserSetupMgt.GetJobRespCenter(1,JobLoc."Responsibility Center",Vend."Responsibility Center"));
        #16..31
        */
        //end;
        field(50000; HISFinishEntry; Boolean)
        {
            Caption = 'Finish Entry';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';

            trigger OnValidate()
            var
                PurchaseProcLoc: Codeunit KVSKBAPurchaseSubscribers;
                ReleasePurchaseDocumentLoc: Codeunit "Release Purchase Document";
                MandFieldsLibLoc: Codeunit KVSKBAMandatoryFieldsLib;
            begin
                // START KVS001.stw
                if HISFinishEntry then begin
                    // HIS375.DAKO++
                    HISFinishEntry := false;
                    // HIS375.DAKO--
                    //HISMgt.CheckMandatoryAuditPurchase(Rec);
                    if Status = Status::Released then begin
                        ReleasePurchaseDocumentLoc.Reopen(Rec);
                        EvaluateJobNoPurch(Rec);
                        ReleasePurchaseDocumentLoc.PerformManualCheckAndRelease(Rec);
                    end else begin
                        // ToDo : Check Mandatory Fields
                        // if not MandFieldsLibLoc.CheckMandatoryFieldsPurchDoc(Rec, true) then begin
                        //     //HISFinishEntry := FALSE;              // HIS375.DAKO-
                        //     HISFinishEntry := xRec.HISFinishEntry;  // HIS375.DAKO+
                        //                                             //EXIT;    // Warum Exit?
                        // end;
                        EvaluateJobNoPurch(Rec);
                        PurchSetup.Get();
                        if PurchSetup."HISCheck Min. Order Value" = PurchSetup."HISCheck Min. Order Value"::Finish then
                            HISMgt.CheckMinOrderValue(Rec);
                    end;
                    HISMgt.CheckMandatoryAuditPurchase(Rec);
                    // HIS220.DAKO++
                    HISFinishEntry := true;
                    // HIS220.DAKO--
                end;
                // STOP KVS001.stw
            end;
        }
        field(50005; "HISCalc. Order No."; Code[20])
        {
            CalcFormula = Max("Purchase Line"."Order No." WHERE("Document Type" = FIELD("Document Type"),
                                                                 "Document No." = FIELD("No."),
                                                                 "Order No." = FILTER(<> '')));
            Caption = 'Calc. Order No.';
            Description = 'HIS.DAKO';
            FieldClass = FlowField;
        }
        field(50010; "HISaWF - Project No."; Code[20])
        {
            Caption = 'aWF - Project No.';
            DataClassification = CustomerContent;
            Description = 'HIS006';
            TableRelation = Job;
        }
        field(50011; "HISaWF - Responsibility Center"; Code[10])
        {
            Caption = 'aWF - Responsibility Center';
            DataClassification = CustomerContent;
            Description = 'HIS006';
            TableRelation = "Responsibility Center";
        }
        field(50012; "HISaWF Amount"; Decimal)
        {
            Caption = 'aWF Amount';
            DataClassification = CustomerContent;
            Description = 'HIS060';
            Editable = false;
        }
        field(50013; "HISaWF Status Code"; Integer)
        {
            Caption = 'aWF Status Code';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;

            trigger OnValidate()
            var
                aWFStatus: Record "aWF - Status Level";
                GlobalFunctions: Codeunit "aWF - Global Functions";
                aWFTextTranslationMgt: Codeunit "aWF - Text Translation Mgt.";
                WorkflowStatusLevel: Record "aWF - Status Level";
            begin
                // HIS145.dako++
                if "HISaWF Status Code" = 0 then
                    "HISaWF Status Name" := ''
                else
                    if aWFStatus.Get("HISaWF Status Code") then
                        "HISaWF Status Name" := aWFTextTranslationMgt.GetTextFieldTranslationDescription(DATABASE::"aWF - Status Level", WorkflowStatusLevel.FieldNo(Name), 0, '', "HISaWF Status Code", false, false)
                    else
                        "HISaWF Status Name" := '';

                // HIS145.dako--
            end;
        }
        field(50014; "HISaWF Status Name"; Text[30])
        {
            Caption = 'aWF Status Name';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50015; "HISaWF Work Package Code"; Code[20])
        {
            Caption = 'aWF Work Package Code';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;

            trigger OnValidate()
            var
                PSPLine: Record "KVSPSAJobPSPLine";
            begin
                if ("KVSPSAJob No." <> '') and ("HISaWF Work Package Code" <> '') then begin
                    PSPLine.SetRange("Job No.", "KVSPSAJob No.");
                    PSPLine.SetRange(Type, PSPLine.Type::"Work Package");
                    PSPLine.SetRange("No.", "HISaWF Work Package Code");
                    PSPLine.SetRange(Active, true);
                    if PSPLine.FindFirst then
                        "HISaWF Part Project Leader" := PSPLine."Subproject Manager";
                end;
            end;
        }
        field(50016; "HISaWF Part Project Leader"; Code[20])
        {
            Caption = 'aWF Part Project Leader';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50017; "HISaWF Archive"; Boolean)
        {
            Caption = 'aWF Archive';
            DataClassification = CustomerContent;
            Description = 'HIS196';

            trigger OnValidate()
            var
                ArchiveManagement: Codeunit ArchiveManagement;
            begin
                // HIS196.DAKO++
                if "HISaWF Archive" then begin
                    //ArchiveManagement.SetDisableChecksOnStorePurchDoc;
                    ArchiveManagement.AutoArchivePurchDocument(Rec);
                    "HISaWF Archive" := false;
                end;
                // HIS196.DAKO--
            end;
        }
        field(50060; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = Customer;

            trigger OnValidate()
            var
                rCustomer: Record Customer;
            begin
                if rCustomer.Get("HISShip-to Customer No.") then begin
                    "Ship-to Name" := rCustomer.Name;
                    "Ship-to Name 2" := rCustomer."Name 2";
                    //"Ship-to Name 3" := rCustomer."Name 3";
                    "Ship-to Address" := rCustomer.Address;
                    "Ship-to Address 2" := rCustomer."Address 2";
                    "Ship-to City" := rCustomer.City;
                    "Ship-to Contact" := rCustomer.Contact;
                    "Ship-to Post Code" := rCustomer."Post Code";
                    "Ship-to County" := rCustomer.County;
                    "Ship-to Country/Region Code" := rCustomer."Country/Region Code";

                    "HISShip-to Vendor No." := '';
                    "HISShip-to Vendor Address Code" := '';
                    "HISShip-toCustomerAddress Code" := '';
                end;
            end;
        }
        field(50061; "HISShip-toCustomerAddress Code"; Code[10])
        {
            Caption = 'Ship-to Customer Address Code';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("HISShip-to Customer No."));

            trigger OnValidate()
            var
                rShipToAddress: Record "Ship-to Address";
            begin
                if rShipToAddress.Get("HISShip-to Customer No.", "HISShip-toCustomerAddress Code") then begin
                    "Ship-to Name" := rShipToAddress.Name;
                    "Ship-to Name 2" := rShipToAddress."Name 2";
                    //"Ship-to Name 3" := rShipToAddress."Name 3";
                    "Ship-to Address" := rShipToAddress.Address;
                    "Ship-to Address 2" := rShipToAddress."Address 2";
                    "Ship-to City" := rShipToAddress.City;
                    "Ship-to Contact" := rShipToAddress.Contact;
                    "Ship-to Post Code" := rShipToAddress."Post Code";
                    "Ship-to County" := rShipToAddress.County;
                    "Ship-to Country/Region Code" := rShipToAddress."Country/Region Code";

                    "HISShip-to Vendor No." := '';
                    "HISShip-to Vendor Address Code" := '';
                end;
            end;
        }
        field(50062; "HISShip-to Vendor No."; Code[20])
        {
            Caption = 'Ship-to Vendor No.';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = Vendor;

            trigger OnValidate()
            var
                rVendor: Record Vendor;
            begin
                if rVendor.Get("HISShip-to Vendor No.") then begin
                    "Ship-to Name" := rVendor.Name;
                    "Ship-to Name 2" := rVendor."Name 2";
                    //"Ship-to Name 3" := rVendor."Name 3";
                    "Ship-to Address" := rVendor.Address;
                    "Ship-to Address 2" := rVendor."Address 2";
                    "Ship-to City" := rVendor.City;
                    "Ship-to Contact" := rVendor.Contact;
                    "Ship-to Post Code" := rVendor."Post Code";
                    "Ship-to County" := rVendor.County;
                    "Ship-to Country/Region Code" := rVendor."Country/Region Code";

                    "HISShip-to Customer No." := '';
                    "HISShip-toCustomerAddress Code" := '';
                    "HISShip-to Vendor Address Code" := '';
                end;
            end;
        }
        field(50063; "HISShip-to Vendor Address Code"; Code[10])
        {
            Caption = 'Ship-to Vendor Address Code';
            DataClassification = CustomerContent;
            Description = 'HIS135';
            TableRelation = "Order Address".Code WHERE("Vendor No." = FIELD("HISShip-to Vendor No."));

            trigger OnValidate()
            var
                rVendorOrderAddress: Record "Order Address";
            begin
                if rVendorOrderAddress.Get("HISShip-to Vendor No.", "HISShip-to Vendor Address Code") then begin
                    Rec."Ship-to Name" := rVendorOrderAddress.Name;
                    Rec."Ship-to Name 2" := rVendorOrderAddress."Name 2";
                    Rec."Ship-to Address" := rVendorOrderAddress.Address;
                    Rec."Ship-to Address 2" := rVendorOrderAddress."Address 2";
                    Rec."Ship-to City" := rVendorOrderAddress.City;
                    Rec."Ship-to Contact" := rVendorOrderAddress.Contact;
                    Rec."Ship-to Post Code" := rVendorOrderAddress."Post Code";
                    Rec."Ship-to County" := rVendorOrderAddress.County;
                    Rec."Ship-to Country/Region Code" := rVendorOrderAddress."Country/Region Code";

                    Rec."HISShip-to Customer No." := '';
                    Rec."HISShip-toCustomerAddress Code" := '';
                end;
            end;
        }
        field(50064; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            Description = 'HIS146';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rJob: Record Job;
                rCustRef: Record "HISCustomer Reference";
                fCustRef: Page "HISCustomer References";
            begin
                // HIS126.DAKO++
                rJob.Get("KVSPSAJob No.");
                rCustRef.FilterGroup(2);
                rCustRef.SetRange("Job No.", "KVSPSAJob No.");
                rCustRef.FilterGroup(0);
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode(true);
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal = ACTION::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "HISCustomer Reference" := rCustRef."Customer Reference No.";
                end;
                // HIS126.DAKO--
            end;
        }
        field(50065; "HISReceipt not later than"; Date)
        {
            Caption = 'Receipt not later than';
            DataClassification = CustomerContent;
            Description = 'HIS399';

            trigger OnValidate()
            begin
                // HIS399.DAKO++
                if "HISReceipt not later than" <> xRec."HISReceipt not later than" then
                    UpdatePurchLinesByFieldNo(FieldNo("HISReceipt not later than"), CurrFieldNo <> 0);
                // HIS399.DAKO--
            end;
        }
        field(50077; "HISAudit mandatory"; Boolean)
        {
            Caption = 'Audit mandatory';
            DataClassification = ToBeClassified;
            Description = 'HIS166';
        }
        field(50078; "HISCompany Contact No."; Code[20])
        {
            Caption = 'Company Contact No.';
            DataClassification = CustomerContent;
            Description = 'HIS468';
        }
        field(50079; "HISBid Deadline"; Date)
        {
            Caption = 'Bid Deadline';
            DataClassification = ToBeClassified;
            Description = 'HIS';
        }
        field(50080; "HISVendor Quote No."; Text[30])
        {
            Caption = 'Vendor Quote No.';
            DataClassification = ToBeClassified;
            Description = 'HIS';
        }
        field(50100; "HISOrigin E-Mail Date"; DateTime)
        {
            Caption = 'Origin E-Mail Date';
            DataClassification = ToBeClassified;
            Description = 'HIS058';
        }
        field(50101; "HISOrigin E-Mail Subject"; Text[50])
        {
            Caption = 'Origin E-Mail Subject';
            DataClassification = ToBeClassified;
            Description = 'HIS058';
        }
        field(50105; "HISRemainingPmtDiscPossible"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Remaining Pmt. Disc. Possible';
            DataClassification = ToBeClassified;
            Description = 'HIS087';
        }
        field(50600; "HISOutstAmt w. OH Lvl 1 (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Purchase Line"."HISOutstAmt w. OH Lvl 1 (LCY)" WHERE("Document Type" = FIELD("Document Type"), "Document No." = FIELD("No.")));
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 1';
            Description = 'KVS: With GK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50601; "HISOutstAmt w. OH Lvl 2 (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Purchase Line"."HISOutstAmt w. OH Lvl 2 (LCY)" WHERE("Document Type" = FIELD("Document Type"),
                                                                                     "Document No." = FIELD("No.")));
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 2';
            Description = 'KVS with GK 1 + 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50602; "HISOutst. Amt. (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            CalcFormula = Sum("Purchase Line"."Outstanding Amt. Ex. VAT (LCY)" WHERE("Document Type" = FIELD("Document Type"),
                                                                                      "Document No." = FIELD("No.")));
            Caption = 'Outstanding Amount (LCY) excl. VAT';
            Description = 'KVS without GK';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("Purchase Header"."KVSPSAJob No." WHERE("KVSPSAJob No." = FIELD("KVSPSAJob No.")));
            Caption = 'Job No. Filter';
            Editable = false;
            FieldClass = FlowField;
        }
        field(95000; "HISUnpDocument to archive ECM"; Boolean)
        {
            Caption = 'Unp. Document to archive in ECM';
            DataClassification = CustomerContent;
            Description = 'KVS For ECM - Only for printed Quote/Orders';
        }
        field(95002; HISBarcode; Text[30])
        {
            Caption = 'Bar Code';
            Description = 'Also in Posted inv/crMe';
        }
        field(95003; "HISArchived ECM"; Boolean)
        {
            Caption = 'Archived in ECM';
            Description = 'Only in unposted Document';
            Editable = false;
        }
    }
    // keys
    // {
    //     // key(Key1; "Unp. Document to archive ECM")
    //     // {
    //     // }
    // }


    //Unsupported feature: Code Modification on "OnDelete".

    //trigger OnDelete()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if not UserSetupMgt.CheckRespCenter(1,"Responsibility Center") then
      Error(
        Text023,
        RespCenter.TableCaption,UserSetupMgt.GetPurchasesFilter);

    ArchiveManagement.AutoArchivePurchDocument(Rec);
    PostPurchDelete.DeleteHeader(
      Rec,PurchRcptHeader,PurchInvHeader,PurchCrMemoHeader,
    #9..53
       (PurchCrMemoHeaderPrepmt."No." <> '')
    then
      Message(PostedDocsToPrintCreatedMsg);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5
    // HIS073.DAKO++
    if "Document Type" = "Document Type"::Order then
      if not HISMgt.CheckPurchOrderStatusOnDelete(Rec) then
        Error(C_HISNoDeletionReleasedPurchOrderErr);
    // HIS073.DAKO--

    #6..56
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: _KVSLoc_) (VariableCollection) on "RecreatePurchLines(PROCEDURE 4)".


    //Unsupported feature: Variable Insertion (Variable: SingleInstanceMgtLoc) (VariableCollection) on "RecreatePurchLines(PROCEDURE 4)".


    //Unsupported feature: Variable Insertion (Variable: KeepDescriptionLoc) (VariableCollection) on "RecreatePurchLines(PROCEDURE 4)".


    //Unsupported feature: Variable Insertion (Variable: _HIS_) (VariableCollection) on "RecreatePurchLines(PROCEDURE 4)".


    //Unsupported feature: Variable Insertion (Variable: PurchLineRelTmp) (VariableCollection) on "RecreatePurchLines(PROCEDURE 4)".


    //Unsupported feature: Variable Insertion (Variable: PurchLineRel) (VariableCollection) on "RecreatePurchLines(PROCEDURE 4)".



    //Unsupported feature: Code Modification on "RecreatePurchLines(PROCEDURE 4)".

    //procedure RecreatePurchLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if not PurchLinesExist then
      exit;

    #4..14
      end;

    if Confirmed then begin
      PurchLine.LockTable;
      ItemChargeAssgntPurch.LockTable;
      Modify;
    #21..29
          PurchLine.TestField("Return Qty. Shipped",0);
          PurchLine.CalcFields("Reserved Qty. (Base)");
          PurchLine.TestField("Reserved Qty. (Base)",0);
          PurchLine.TestField("Receipt No.",'');
          PurchLine.TestField("Return Shipment No.",'');
          PurchLine.TestField("Blanket Order No.",'');
          if PurchLine."Drop Shipment" or PurchLine."Special Order" then begin
    #37..51
          end;
          OnRecreatePurchLinesOnBeforeTempPurchLineInsert(TempPurchLine,PurchLine);
          TempPurchLine.Insert;
        until PurchLine.Next = 0;

        TransferItemChargeAssgntPurchToTemp(ItemChargeAssgntPurch,TempItemChargeAssgntPurch);

        // Start KFW11.she
        if not PurchLine.IsEmpty then begin
        // Stop KFW11.she
          PurchLine.DeleteAll(true);
        // Start KFW11.she
        end;
        // Stop KFW11.she


        PurchLine.Init;
        PurchLine."Line No." := 0;
    #70..79
            PurchLine."Adv. Source Type" := TempPurchLine."Adv. Source Type";
            PurchLine."Adv. Source No." := TempPurchLine."Adv. Source No.";
            // stop az16.mz
            OnRecreatePurchLinesOnAfterValidateType(PurchLine,TempPurchLine);
            if TempPurchLine."No." = '' then begin
              PurchLine.Validate(Description,TempPurchLine.Description);
    #86..96
                end;
            end;

            OnRecreatePurchLinesOnBeforeInsertPurchLine(PurchLine,TempPurchLine);
            PurchLine.Insert;
            ExtendedTextAdded := false;

            OnAfterRecreatePurchLine(PurchLine,TempPurchLine);

            if PurchLine.Type = PurchLine.Type::Item then
              RecreatePurchLinesFillItemChargeAssignment(PurchLine,TempPurchLine,TempItemChargeAssgntPurch);

    #109..118
              PurchLine.FindLast;
              ExtendedTextAdded := true;
            end;
        until TempPurchLine.Next = 0;

        RecreateItemChargeAssgntPurch(TempItemChargeAssgntPurch,TempPurchLine,TempInteger);
    #125..144
      end;
    end else
      Error(StrSubstNo(RecreatePurchaseLinesCancelErr,ChangedFieldName));
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..17

      // START KVS001.stw
      KeepDescriptionLoc := not Confirm(C_KVS_ResetDescriptionQst,false);
      // STOP KVS001.stw
      // HIS.DAKO++
      KeepDescription := KeepDescriptionLoc;
      // HIS.DAKO--
    #18..32
          // HIS.DAKO++
          if PurchLine."Document Type" <> PurchLine."Document Type"::Invoice then
          // HIS.DAKO--
            PurchLine.TestField("Receipt No.",'');
    #34..54

          // HIS210.DAKO++
          if PurchLineRel.Get(PurchLine."Document Type",PurchLine."Document No.",PurchLine."Line No.") then begin
            PurchLineRelTmp := PurchLineRel;
            PurchLineRelTmp.Insert;
          end;
          // HIS210.DAKO--
    #55..58
        // START KVS001.stw
        // // Start TKFW11.she
        // IF NOT PurchLine.ISEMPTY THEN BEGIN
        // // Stop TKFW11.she
        //   PurchLine.DELETEALL(TRUE);
        // // Start TKFW11.she
        // END;
        // // Stop TKFW11.she
        if not PurchLine.IsEmpty then begin
          PurchLine.FindSet(false,false);
          repeat
            if PurchLine."Document Type" = PurchLine."Document Type"::Order then
              SingleInstanceMgtLoc.SetSkipDCRecreationPurchLines(true);
            PurchLine.Delete(true);
            if PurchLine."Document Type" = PurchLine."Document Type"::Order then
              SingleInstanceMgtLoc.SetSkipDCRecreationPurchLines(false);
            PurchLineRel.Reset;
            PurchLineRel.SetRange("Document Type",PurchLine."Document Type");
            PurchLineRel.SetRange("Document No.",PurchLine."Document No.");
            PurchLineRel.SetRange("Document Line No.",PurchLine."Line No.");
            PurchLineRel.DeleteAll;
          until PurchLine.Next = 0;
        end;
        // STOP KVS001.stw
    #67..82
            // START KVS001.stw
            PurchLine."Price Origin" := TempPurchLine."Price Origin";
            if PurchLine."Document Type" in [PurchLine."Document Type"::Order,PurchLine."Document Type"::Invoice] then begin
              SingleInstanceMgtLoc.SetSkipDCRecreationPurchLines(true);
            end;
            // STOP KVS001.stw
    #83..99
            // START KVS001.stw
            if KeepDescriptionLoc then begin
              PurchLine.Description := TempPurchLine.Description;
              PurchLine."Description 2" := TempPurchLine."Description 2";
            end;
            // STOP KVS001.stw

    #100..104
            // HIS.DAKO++
            if PurchLineRelTmp.Get(TempPurchLine."Document Type",TempPurchLine."Document No.",TempPurchLine."Line No.") then begin
              PurchLineRel := PurchLineRelTmp;
              PurchLineRel."Document Type" := PurchLine."Document Type";
              PurchLineRel."Document No." := PurchLine."Document No.";
              PurchLineRel."Document Line No." := PurchLine."Line No.";
              PurchLineRel.Insert;
            end;
            // HIS.DAKO--
    #106..121
          // START KVS001.stw
          if PurchLine."Document Type" in [PurchLine."Document Type"::Order,PurchLine."Document Type"::Invoice] then begin
            SingleInstanceMgtLoc.SetSkipDCRecreationPurchLines(false);
          end;
          // STOP KVS001.stw
    #122..147
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: PurchLineRelTmp) (VariableCollection) on "TransferSavedFields(PROCEDURE 72)".


    //Unsupported feature: Variable Insertion (Variable: PurchLineRel) (VariableCollection) on "TransferSavedFields(PROCEDURE 72)".



    //Unsupported feature: Code Modification on "TransferSavedFields(PROCEDURE 72)".

    //procedure TransferSavedFields();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    DestinationPurchaseLine.Validate("Unit of Measure Code",SourcePurchaseLine."Unit of Measure Code");
    DestinationPurchaseLine.Validate("Variant Code",SourcePurchaseLine."Variant Code");
    DestinationPurchaseLine."Prod. Order No." := SourcePurchaseLine."Prod. Order No.";
    #4..27
    DestinationPurchaseLine."Work Center No." := SourcePurchaseLine."Work Center No.";
    DestinationPurchaseLine."Prod. Order Line No." := SourcePurchaseLine."Prod. Order Line No.";
    DestinationPurchaseLine."Overhead Rate" := SourcePurchaseLine."Overhead Rate";

    OnAfterTransferSavedFields(DestinationPurchaseLine,SourcePurchaseLine);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..30
    // HIS210.DAKO++
    if SourcePurchaseLine."VAT Prod. Posting Group" <> DestinationPurchaseLine."VAT Prod. Posting Group" then
      DestinationPurchaseLine.Validate("VAT Prod. Posting Group",SourcePurchaseLine."VAT Prod. Posting Group");
    DestinationPurchaseLine."Order No." := SourcePurchaseLine."Order No.";
    DestinationPurchaseLine."Order Line No." := SourcePurchaseLine."Order Line No.";
    DestinationPurchaseLine."Receipt No." := SourcePurchaseLine."Receipt No.";
    DestinationPurchaseLine."Receipt Line No." := SourcePurchaseLine."Receipt Line No.";
    if PurchLineRelTmp.Get(SourcePurchaseLine."Document Type",SourcePurchaseLine."Document No.",SourcePurchaseLine."Line No.") then begin
      PurchLineRel := PurchLineRelTmp;
      PurchLineRel."Document Type" := DestinationPurchaseLine."Document Type";
      PurchLineRel."Document No." := DestinationPurchaseLine."Document No.";
      PurchLineRel."Document Line No." := DestinationPurchaseLine."Line No.";
      PurchLineRel.Insert;
    end;
    // HIS210.DAKO--
    // HIS415.DAKO++
    DestinationPurchaseLine."Requested Receipt Date" := SourcePurchaseLine."Requested Receipt Date";
    DestinationPurchaseLine."Promised Receipt Date" := SourcePurchaseLine."Promised Receipt Date";
    DestinationPurchaseLine."Expected Receipt Date" := SourcePurchaseLine."Expected Receipt Date";
    DestinationPurchaseLine."Planned Receipt Date" := SourcePurchaseLine."Planned Receipt Date";
    DestinationPurchaseLine."Receipt not later than" := SourcePurchaseLine."Receipt not later than";
    // HIS415.DAKO--
    // HIS438.DAKO++
    if KeepDescription then begin
      DestinationPurchaseLine.Validate("Direct Unit Cost",SourcePurchaseLine."Direct Unit Cost");
      DestinationPurchaseLine."Vendor Item No." := SourcePurchaseLine."Vendor Item No.";
    end;
    // HIS438.DAKO--
    OnAfterTransferSavedFields(DestinationPurchaseLine,SourcePurchaseLine);
    */
    //end;


    //Unsupported feature: Code Modification on "UpdatePurchLinesByFieldNo(PROCEDURE 99)".

    //procedure UpdatePurchLinesByFieldNo();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IsHandled := false;
    OnBeforeUpdatePurchLinesByFieldNo(Rec,ChangedFieldNo,AskQuestion,IsHandled);
    if IsHandled then
    #4..52
          FieldNo("Transaction Specification"):
            PurchLine.Validate("Transaction Specification","Transaction Specification");
          FieldNo("Requested Receipt Date"):
            if PurchLine."No." <> '' then
              PurchLine.Validate("Requested Receipt Date","Requested Receipt Date");
          FieldNo("Prepayment %"):
            if PurchLine."No." <> '' then
              PurchLine.Validate("Prepayment %","Prepayment %");
    #61..74
            if (PurchLine."No." <> '') then
              PurchLine.Validate("Posting Code", "Posting Code");
          // stop kfw07.MS
          else
            OnUpdatePurchLinesByChangedFieldName(Rec,PurchLine,Field.FieldName,ChangedFieldNo);
        end;
        PurchLine.Modify(true);
        PurchLineReserve.VerifyChange(PurchLine,xPurchLine);
      until PurchLine.Next = 0;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..55
            begin // HIS399.Dako++
              if PurchLine."No." <> '' then
                PurchLine.Validate("Requested Receipt Date","Requested Receipt Date");
            // HIS399.DAKO++
              if PurchLine."No." <> '' then
                if "Receipt not later than" = 0D then
                  PurchLine.Validate("Receipt not later than","Receipt not later than");
            end;
            // HIS399.DAKO--
    #58..77
          // HIS399.DAKO++
          FieldNo("Receipt not later than"):
            if PurchLine."No." <> '' then
              PurchLine.Validate("Receipt not later than", "Receipt not later than");
          // HIS.DAKO--
    #78..83
    */
    //end;

    local procedure _HIS_()
    begin
    end;

    local procedure EvaluateJobNoPurch(var prPurchHeader: Record "Purchase Header")
    var
        irPurchLine: Record "Purchase Line";
        HISMgt: Codeunit "HIS Management";
    begin
        HISMgt.SetJobNoPurch(prPurchHeader);  //HIS012.DAKO
    end;

    var
        _KVSLoc_: Boolean;
        GeneralLedgerSetupLoc: Record "General Ledger Setup";

    var
        _KVSV_: Boolean;
        HISMgt: Codeunit "HIS Management";
        C_HISConfTranslat: Label 'Do you want to translate Item Lines?';
        C_HISNoDeletionReleasedPurchOrderErr: Label 'It is not allowed to delete released Purchase Orders.';
        C_KVS_ResetDescriptionQst: Label 'Do you want to reset the descriptions to the default values?';
        KeepDescription: Boolean;
}

