table 67420 "HISAdvance Planning Entry"
{
    // ----------------------------------------------
    // Kumavision AG : Modul Advance (Anzahlungen)
    // ----------------------------------------------
    // No. Date     Sign   Description
    // ----------------------------------------------
    // 00  02.04.03 AZ.mf  created
    // 01  11.04.03 AZ.mr  Dimensions
    // 02  16.04.03 AZ.mr  German Caption
    // 03  28.04.03 az.mr  JobNo has to be "Source No." in case of "Source Type" = Job
    //                     GetAmount: Get of the PurchLine: bugfixing
    //                     Fieldname changed: "Percent of Amount"
    // 04  12.05.03 az.mr  Refer to Purchase: Editable=No
    // 05  26.03.07 az.mr  TabRelation in field SourceNo changed for Jobs
    // 06  12.07.07 az.mz  job new base of plan under 5.00
    //                     Currency Code / Paymentterms from Customer
    // 07  14.08.07 az.mz  Change Option of field Source Type Job -> Purchase, Sales -> Job, Purchase -> Sales
    //                     key Source Type,Source No.,Date of Invoice expand with field Planing Type
    // 08  28.01.08 az.mz  new field 35 Prices Including VAT (editable=No)
    //                     field 10 change name into AdvAmount (instead of NetAmount)
    //                     New function ChangePriceInclVAT
    // 09  16.04.08 az.mr  english Captions in some fields
    // 10  07.04.09 az.mz  Currency Code not from Cust.
    // 11  21.11.12 az.mr  BugFix in CreateDim: SalesHeaderLoc was on T37
    // 12  2015-01-15  mz   639          OnDelete: Delete Adavance Invoice Line,
    // 13  2017-02-26  stw               Description extended to 50
    // 014 2017-10-17  stw  QA           OnValidate Of DimensionSetID
    // 015 2018-08-16  mz   28           OnValidate field Source Account No: Init of field
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION project (PSA)
    // ---------------------------------------------------------------
    // Advance Planning Entry
    // ---------------------------------------------------------------
    // Dev  Name
    // ---------------------------------------------------------------
    // dde  Daniel Detzel
    // mr   Michael Romano
    // ms
    // mz   Monika Ziegelin
    // sfr
    // stw  Stephan Weidmann
    // psc  Patrick Schwarzfischer
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 01  2005-07-15  mr                New Fields
    //                                   5025880 Work Package Code
    //                                   5025881 Phase Code
    //                                   5025882 Task Code
    //                                   5025883 Step Code
    // 02  2006-10-12  mr                Calculate JobBudget as Base
    // 03  2007-09-10  ms   3044         New fields:
    //                                   5025890: "Source Work Package Code"
    //                                   5025891-93: "Source Phase Code", "Source Task Code", "Source Step Code"
    //                                   5025894: "Source Subtype"
    //                                   New function CheckSourceSubtype (called in OnModifyrec)
    //                                   Function GetBaseAmount:
    //                                     In case of "Source Type" = Job and "Source subtype"="PSP-Line" the Base is only the PSP-Line,not the Job
    //                                   New key's:
    //                                     - Source Type,Source No.,Work Package Code,Phase Code,Task Code,Step Code,Planing Type,Date of Invoice
    //                                     - Source Type,Source No.,Source Subtype,Source Work Package Code,Source Phase Code,
    //                                         + Source Task Code,Source Step Code
    // 04  2008-01-16  08    ms                new Function "CalcWarningText" to get a warning if the record is no able to invoice
    // 05  2009-01-26  mr                Error Messages corrected
    // 06  2009-02-16  mz                Base Amount for Job only if Planningtype = Advance
    // 07  2009-08-28  mr   3225         GetDim of PSPLine
    // 08  2009-09-24  mr                Job Invoice Currency code
    // 09  2009-09-29  sfr  3246         Change Lookup on field "Advance Invoice No.".
    // 10  2009-10-23  mr                Base Amount for JobPSPLine with PlanningType <> advance (06 deactivated)
    //                                   wrong Amounts by "Closing Invoice" for PSPLines
    // 11  2009-11-23  mr   3249         Job.InvoiceCurrency
    // 12  2010-01-27  mr   3264         function CalcWarningText: BudgetIntegration
    // 13  2010-04-15  stw               Bugfix: Caption of Work Package Code corrected.
    // 14  2011-01-26  mz                Bugfix: Base in FCY instead of LCY
    // 15  2011-02-04  mr                No more Testing on Inv.Integration, because every kind of it will be used in InvSuggestion
    // 16  2011-06-06  mr   3360         new field "Milestone Passed"
    //                                   new Invoicing Option::Milestone
    //                                   new field "Source Invoicing Type"
    // 017 2012-07-10  stw  49           Dimensionsmanagement of NAV2013 with DimensionSet
    // 018 2013-08-13  mr   218          PSP-Line Dim by TimeStamp
    // 019 2015-01-15  mz   639          CalcWarningText: Expand for Sales with jobs
    // 020 2015-03-27  mr   748          Change CalcOfBaseAmount
    //                                   Change Message in Function CheckPlanningSum
    // 021 2015-06-22  stw  795          New Functions GetActivitySingleLine, GetSourceActivitySingleLine
    // 022 2015-10-15  stw  QA           Captions Dim 2 fixed
    // 023 2016-02-04  dde  1077         increase field length from Code10 to Code20 for fields 5025880 "Work Package Code" and 5025890 "Source Work Package Code"
    // 024 2016-02-25  stw  QA           Variables, IDs, ...
    // 025 2017-01-26  mz   mail         Get Payment Term code for Purchase from Vendor instead of Cust....
    // 026 2017-07-19  stw  1579         Add Multiple Bugfixes (Decimalplaces, FormatTypes), New Field Is Milestone,
    //                                   New Functions SetSkipMessage, CheckPostedAdvInv, GetCurrency
    // 027 2017-10-17  stw  QA           OnValidate Of DimensionSetID
    // 028 2018-04-04  mr                PSA Upgrade to AZ
    // 029 2018-05-30  psc  1895         Integration for HOAI:
    //                                   Fields added: 5026320 "HOAI Adv. Payment", 5026321 "Posted Closure Inv. No.", 5026322 "Canceled", 5026323 "Correction for Entry No."
    //                                   Key added: Correction for Entry No.
    //                                   Function added: IsCorrectedBy
    // 030 2018-08-17  mz                Perpare code for deactivate auto. Calculation of Adv.Amount to 100 %
    // 031 2018-09-26  stw  2079         Add Publishers to CreateDim
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-11  stw     195          New Field 90000 "Job No. Filter" Code20, Code for HIS005
    // 001 2022-11-09  mfe     HOER46-38    Assign/Remove project-contracts to all Entrys with same "Job No."
    // 002 2023-02-17  hhx24   HOER46-38    Trigger OnInsert, OnModify and OnDelete and change project-contracts to "Job No."
    // 003 2023-10-06  stw     HOER99-1763  New Function FromAdvancePlanningEntryToAdvancePlanningEntry
    // 004 2023-12-08  kha     HOER46-38    Avoid duplkicate field entries in Contract
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-09-17  DAKO    HIS126       New Field "G/L Account No.", "Posting Date" (FlowField), "Condition", "Customer Reference No."
    // 002 HIS126  2020-09-23  DAKO    HIS126       New Option "Sales Invoice" in Field "Planing Type"
    // 003 HIS126  2020-10-01  DAKO    HIS126_2     Field Condition renamed to Description 2
    // 004 HIS126  2020-10-22  DAKO    HIS126_2     New Fields "Milestone Date", "Milestone UserID"
    // 005 HIS146  2020-10-29  DAKO    HIS146       Open Posted Sales Invoices for Sales Invoices
    // 006 HIS146  2020-11-05  DAKO    HIS146       New Field "Remaining Amount"
    // 007 HIS317  2021-09-01  DAKO    200053195    New Fields "Guarantee Statement No.", "Guarantee Statement Status"
    // 008 HIS448  2022-07-13  DAKO    HIS200073651 New Field "Advance Credit Memo No."
    // 009 HIS     2022-10-27  DAKO                 Option Guaratee Statement Status Corrected
    // 010 HIS     2022-12-05  DAKO                 Get Description from Work Package Code
    // 011 HIS     2023-05-26  DAKO                 Skip Testfiled on Adv Inv. No. when Milestone passed is changed
    // 012 HIS     2023-10-18  DAKO                 New Fields "Purch. Inv. Posting Date", "Purchase Remaining Amount"

    Caption = 'Advance Planning Entry';
    DrillDownPageID = "Sales Advance Planning Entries";
    LookupPageID = "Sales Advance Planning Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            Editable = false;
        }
        field(2; "Source Type"; Option)
        {
            Caption = 'Source Type';
            Editable = false;
            OptionCaption = 'Sales,Job,Purchase';
            OptionMembers = Sales,Job,Purchase;
        }
        field(3; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
            TableRelation = IF ("Source Type" = CONST (Sales)) "Sales Header"."No." WHERE ("Document Type" = CONST (Order))
            ELSE
            IF ("Source Type" = CONST (Job)) Job
            ELSE
            IF ("Source Type" = CONST (Purchase)) "Purchase Header"."No." WHERE ("Document Type" = CONST (Order));
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                if "Source No." <> xRec."Source No." then
                    CreateDim;

                // start az08.mz
                GetSourceNoInfo;
                // stop az08.mz
            end;
        }
        field(4; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
            TableRelation = IF ("Source Type" = CONST (Sales)) "Sales Line"."Line No." WHERE ("Document Type" = CONST (Order),
                                                                                           "Document No." = FIELD ("Source No."))
            ELSE
            IF ("Source Type" = CONST (Purchase)) "Purchase Line"."Line No." WHERE ("Document Type" = CONST (Order),
                                                                                                                                                                     "Document No." = FIELD ("Source No."));

            trigger OnValidate()
            begin
                if "Source Line No." <> xRec."Source Line No." then
                    CreateDim;
            end;
        }
        field(5; "Source Account No."; Code[20])
        {
            Caption = 'Source Account No.';
            Editable = false;
            TableRelation = IF ("Source Type" = CONST (Sales)) Customer
            ELSE
            IF ("Source Type" = CONST (Job)) Customer
            ELSE
            IF ("Source Type" = CONST (Purchase)) Vendor;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                JobLoc: Record Job;
            begin
                // HIS.DAKO++
                JobsSetup.Get;
                case "Source Type" of
                    "Source Type"::Sales,
                    "Source Type"::Job:
                        begin
                            if Cust.Get("Source Account No.") then begin
                                "Cumulative Advance" := Cust."Cumulative Advance";
                                "Payment Terms Code" := Cust."Payment Terms Code";
                                "Currency Code" := Cust."Currency Code";
                            end else
                                "Cumulative Advance" := false;

                            if JobLoc.Get("Source No.") then begin
                                "Currency Code" := JobLoc."Invoice Currency Code";
                                if JobsSetup."Adv. Payment Term from Job" then
                                    "Payment Terms Code" := JobLoc."Payment Terms Code";
                            end;
                        end;
                    "Source Type"::Purchase:
                        begin
                            if Vendor.Get("Source Account No.") then begin
                                "Cumulative Advance" := Vendor."Cumulative Advance";
                                "Payment Terms Code" := Vendor."Payment Terms Code";
                                "Currency Code" := Vendor."Currency Code";
                            end else
                                "Cumulative Advance" := false;
                            if JobLoc.Get("Source No.") then begin
                                "Currency Code" := JobLoc."Invoice Currency Code";
                                if JobsSetup."Adv. Payment Term from Job" then
                                    "Payment Terms Code" := JobLoc."Payment Terms Code";
                            end;
                        end;
                end;

                // HIS.DAKO--
                // HIS.DAKO++/--
                // start az015.mz
                // IF "Source Account No." <> xRec."Source Account No." THEN BEGIN
                // stop az015.mz
                //  CASE "Source Type" OF
                //    "Source Type"::Sales,
                //    "Source Type"::Job:
                //      BEGIN
                //        IF Cust.GET("Source Account No.") THEN
                //          "Cumulative Advance" := Cust."Cumulative Advance"
                //        ELSE
                //          "Cumulative Advance" := FALSE;
                //        // start az06.mz + az10.mz
                //        IF JobLoc.GET("Source No.") THEN
                //          "Currency Code" := JobLoc."Invoice Currency Code"
                //        ELSE
                //          "Currency Code" := Cust."Currency Code";
                //        "Payment Terms Code" := Cust."Payment Terms Code";
                //         stop az06.mz + az10.mz
                //      END;
                //    "Source Type"::Purchase:
                //      BEGIN
                //        IF Vendor.GET("Source Account No.") THEN
                //          "Cumulative Advance" := Vendor."Cumulative Advance"
                //        ELSE
                //          "Cumulative Advance" := FALSE;
                //        // start az06.mz + az025.mz
                //        // "Payment Terms Code" := Cust."Payment Terms Code";
                //        "Payment Terms Code" := Vendor."Payment Terms Code";
                //        // stop az06.mz + az025.mz
                //      END;
                //  END;
                //// start az015.mz
                //// END;
                //// stop az015.mz
                // HIS.DAKO--/--
            end;
        }
        field(6; "Date of Invoice"; Date)
        {
            Caption = 'Date of Invoice';
            Description = 'PSA NotBlank Yes';
            NotBlank = true;
        }
        field(10; "Adv. Amount"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Adv. Amount';
            Description = 'PSA AutoformatType/AutoformatExpr';

            trigger OnValidate()
            var
                BaseAmountLoc: Decimal;
            begin
                GetBaseAmount(BaseAmountLoc);
                // START PSA026.stw
                if BaseAmountLoc <> 0 then begin
                    // "Percent of Amount" := ROUND(((100 * "Adv.Amount") / BaseAmountLoc),0.01);
                    "Percent of Amount" := Round(((100 * "Adv. Amount") / BaseAmountLoc), 0.00001);
                end;
                // STOP PSA026.stw
                if "Planing Type" = "Planing Type"::Advance then
                    CheckPlanningSum;
                // start az08.mz
                GetSourceNoInfo;
                // stop az08.mz
            end;
        }
        field(11; "Payment Terms Code"; Code[10])
        {
            Caption = 'Payment Terms Code';
            TableRelation = "Payment Terms";
        }
        field(12; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(13; "Refer to Sales"; Boolean)
        {
            CalcFormula = Exist ("Sales Line" WHERE ("Entry No. Planning Entry" = FIELD ("Entry No.")));
            Caption = 'Refer to Sales';
            Editable = false;
            FieldClass = FlowField;
        }
        field(14; "Advance Invoice No."; Code[20])
        {
            Caption = '(Advance) Invoice No.';
            Description = 'PSA Caption changed';
            Editable = false;
            TableRelation = IF ("Source Type" = CONST (Sales)) "Sales Invoice Header"
            ELSE
            IF ("Source Type" = CONST (Job)) "Sales Invoice Header"
            ELSE
            IF ("Source Type" = CONST (Purchase)) "Purch. Inv. Header";
            ValidateTableRelation = false;

            trigger OnLookup()
            begin
                // start PSA09.SFR + PSA024.stw
                ShowPostedDocument;
                // Stop PSA09.SFR + PSA024.stw
            end;
        }
        field(15; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job WHERE (Status = CONST (Open));

            trigger OnValidate()
            begin
                if "Source Type" = "Source Type"::Job then
                    TestField("Job No.", "Source No.");
            end;
        }
        field(16; "Shortcut Dimension 1 Code"; Code[20])
        {
            CaptionClass = '1,2,1';
            Caption = 'Shortcut Dimension 1 Code';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No." = CONST (1));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1, "Shortcut Dimension 1 Code");
            end;
        }
        field(17; "Shortcut Dimension 2 Code"; Code[20])
        {
            CaptionClass = '1,2,2';
            Caption = 'Shortcut Dimension 2 Code';
            TableRelation = "Dimension Value".Code WHERE ("Global Dimension No." = CONST (2));

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2, "Shortcut Dimension 2 Code");
            end;
        }
        field(18; "Planing Type"; Option)
        {
            Caption = 'Planing Type';
            Description = 'HIS Extended Options!';
            OptionCaption = ',Advance,Closing Invoice,Sales Invoice';
            OptionMembers = ,Advance,"Closing Invoice","Sales Invoice";
        }
        field(19; "Currency Code"; Code[10])
        {
            Caption = 'Currency Code';
            Editable = false;
            TableRelation = Currency;
        }
        field(20; "Percent of Amount"; Decimal)
        {
            Caption = 'Percent of Amount';
            DecimalPlaces = 2 : 5;
            Description = 'PSA: Decimal Places';

            trigger OnValidate()
            var
                BaseAmountLoc: Decimal;
            begin
                GetBaseAmount(BaseAmountLoc);
                // START PSA026.stw
                GetCurrency;
                if BaseAmountLoc <> 0 then begin
                    // "Adv.Amount" := ROUND(((BaseAmountLoc * "Percent of Amount") / 100),0.00001);
                    "Adv. Amount" := Round(((BaseAmountLoc * "Percent of Amount") / 100), Currency."Amount Rounding Precision");
                end;
                // STOP PSA026.stw
                if "Planing Type" = "Planing Type"::Advance then
                    CheckPlanningSum;
                // start az08.mz
                GetSourceNoInfo;
                // stop az08.mz
            end;
        }
        field(21; "Refer to Purchase"; Boolean)
        {
            CalcFormula = Exist ("Purchase Line" WHERE ("Entry No. Planning Entry" = FIELD ("Entry No.")));
            Caption = 'Refer to Purchase';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Cumulative Advance"; Boolean)
        {
            Caption = 'Cumulative Advance';
        }
        field(23; "Dimension Set ID"; Integer)
        {
            Caption = 'Dimension Set ID';
            Editable = false;
            TableRelation = "Dimension Set Entry";

            trigger OnLookup()
            begin
                ShowDimensions;
            end;

            trigger OnValidate()
            begin
                // START AZ014.stw
                DimMgt.UpdateGlobalDimFromDimSetID("Dimension Set ID", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
                // STOP AZ014.stw
            end;
        }
        field(35; "Prices Including VAT"; Boolean)
        {
            Caption = 'Prices Including VAT';
            Editable = false;
        }
        field(50000; "G/L Account No."; Code[20])
        {
            Caption = 'G/L Account No.';
            DataClassification = ToBeClassified;
            Description = 'HIS126.DAKO';
            TableRelation = "G/L Account" WHERE ("Direct Posting" = CONST (true));

            trigger OnValidate()
            begin
                // HIS126.DAKO++
                if ("G/L Account No." <> '') and
                   ("Planing Type" = "Planing Type"::Advance)
                then begin
                    Error(C_HIS_GLAccNotForPlanningTypeAdvanceErr);
                end;
                // HIS126.DAKO--
            end;
        }
        field(50001; "Posting Date"; Date)
        {
            CalcFormula = Lookup ("Sales Invoice Header"."Posting Date" WHERE ("No." = FIELD ("Advance Invoice No.")));
            Caption = 'Sales Inv. Posting Date';
            Description = 'HIS126.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50002; "Description 2"; Text[50])
        {
            Caption = 'Description 2';
            DataClassification = ToBeClassified;
            Description = 'HIS126.DAKO';
        }
        field(50003; "Customer Reference No."; Code[30])
        {
            Caption = 'Customer Reference No.';
            DataClassification = ToBeClassified;
            Description = 'HIS126.DAKO';
            TableRelation = IF ("Source Type" = CONST (Job)) "Customer Reference"."Customer Reference No." WHERE ("Job No." = FIELD ("Source No."),
                                                                                                               Treated = CONST (false));
            ValidateTableRelation = false;

            trigger OnLookup()
            var
                rJob: Record Job;
                rCustRef: Record "Customer Reference";
                fCustRef: Page "Customer References";
            begin
                // HIS126.DAKO++
                rJob.Get("Job No.");
                //rCustRef.FILTERGROUP(2);
                rCustRef.SetRange("Job No.", "Job No.");
                //rCustRef.FILTERGROUP(0);
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode(true);

                fCustRef.SetRecord(rCustRef);
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal = ACTION::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "Customer Reference No." := rCustRef."Customer Reference No.";
                end;
                // HIS126.DAKO--
            end;

            trigger OnValidate()
            begin
                // Start KVS001.mfe
                //UpdateECMDocsOnJobValidate();
                // Stop KVS001.mfe
            end;
        }
        field(50004; "Remaining Amount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Cust. Ledg. Entry"."Net Amount (LCY)" WHERE ("Document Type" = CONST (Invoice),
                                                                                     "Document No." = FIELD ("Advance Invoice No."),
                                                                                     "Adv. Source No." = FIELD ("Source No.")));
            Caption = 'Remaining Amunt (net) Sales';
            Description = 'HIS146.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50005; "Advance Credit Memo No."; Code[20])
        {
            Caption = 'Advance Credit Memo No.';
            Description = 'HIS.DAKO';
            Editable = false;
            TableRelation = "Sales Cr.Memo Header";
        }
        field(50006; "Purch. Inv. Posting Date"; Date)
        {
            CalcFormula = Lookup ("Purch. Inv. Header"."Posting Date" WHERE ("No." = FIELD ("Advance Invoice No.")));
            Caption = 'Purch. Inv. Posting Date';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50007; "Purchase Remaining Amount"; Decimal)
        {
            CalcFormula = Sum ("Detailed Vendor Ledg. Entry"."Net Amount (LCY)" WHERE ("Document Type" = CONST (Invoice),
                                                                                      "Document No." = FIELD ("Advance Invoice No."),
                                                                                      "Adv. Source No." = FIELD ("Source No.")));
            Caption = 'Remaining Amunt (net) Purch.';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50010; "Milestone Date"; Date)
        {
            Caption = 'Mailestone Date';
            DataClassification = ToBeClassified;
            Description = 'HIS126.DAKO';
        }
        field(50011; "Milestone UserID"; Code[50])
        {
            Caption = 'Milestone User ID';
            DataClassification = EndUserIdentifiableInformation;
            Description = 'HIS126.DAKO';
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(50020; "Guarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
            DataClassification = ToBeClassified;
            Description = 'HIS317.DAKO';
            TableRelation = IF ("Source Type" = CONST (Sales)) "Guarantee Statement" WHERE (Type = CONST (Customer),
                                                                                         "Cust. Vend. No." = FIELD ("Source Account No."),
                                                                                         "Job No." = FIELD ("Job No."))
            ELSE
            IF ("Source Type" = CONST (Purchase)) "Guarantee Statement" WHERE (Type = CONST (Vendor),
                                                                                                                                                              "Cust. Vend. No." = FIELD ("Source Account No."),
                                                                                                                                                              "Job No." = FIELD ("Job No."))
            ELSE
            IF ("Source Type" = CONST (Job)) "Guarantee Statement" WHERE (Type = CONST (Customer),
                                                                                                                                                                                                                              "Cust. Vend. No." = FIELD ("Source Account No."),
                                                                                                                                                                                                                              "Job No." = FIELD ("Job No."));
        }
        field(50021; "Guarantee Statement Status"; Option)
        {
            CalcFormula = Lookup ("Guarantee Statement".Status WHERE ("No." = FIELD ("Guarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Description = 'HIS317.DAKO';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,not yet applied,requested,in the house (charged),Sent via courier,at the customer (charged),reclaimed,returned (discharged),expired';
            OptionMembers = " ","not yet applied",requested,"in the house (charged)","Sent via courier","at the customer (charged)",reclaimed,"returned (discharged)",expired;
        }
        field(90000; "Job No. Filter"; Code[20])
        {
            CalcFormula = Lookup ("Advance Planning Entry"."Job No." WHERE ("Job No." = FIELD ("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5025880; "Work Package Code"; Code[20])
        {
            Caption = 'Work Package Code';
            Editable = false;
            TableRelation = "Work Package";
        }
        field(5025881; "Phase Code"; Code[10])
        {
            Caption = 'Phase Code';
            Editable = false;
            TableRelation = Phase;
        }
        field(5025882; "Task Code"; Code[10])
        {
            Caption = 'Task Code';
            Editable = false;
            TableRelation = Task;
        }
        field(5025883; "Step Code"; Code[10])
        {
            Caption = 'Step Code';
            Editable = false;
            TableRelation = Step.Code WHERE ("Job No." = FIELD ("Job No."));
        }
        field(5025890; "Source Work Package Code"; Code[20])
        {
            Caption = 'Source Work Package Code';
            Editable = false;
            TableRelation = "Work Package";

            trigger OnValidate()
            var
                PSPLine: Record "PSA Job PSP Line";
            begin
            end;
        }
        field(5025891; "Source Phase Code"; Code[10])
        {
            Caption = 'Source Phase Code';
            Editable = false;
            TableRelation = Phase;
        }
        field(5025892; "Source Task Code"; Code[10])
        {
            Caption = 'Source Task Code';
            Editable = false;
            TableRelation = Task;
        }
        field(5025893; "Source Step Code"; Code[10])
        {
            Caption = 'Source Step Code';
            Editable = false;
            TableRelation = Step.Code WHERE ("Job No." = FIELD ("Job No."));
        }
        field(5025894; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            Editable = false;
            OptionCaption = ' ,PSP-Line';
            OptionMembers = " ","PSP-Line";

            trigger OnValidate()
            begin
                // start psa03.ms
                if "Source Subtype" <> "Source Subtype"::"PSP-Line" then begin
                    "Source Work Package Code" := '';
                    "Source Phase Code" := '';
                    "Source Task Code" := '';
                    "Source Step Code" := '';
                end;
                // stop psa03.ms
            end;
        }
        field(5025895; "Milestone Passed"; Boolean)
        {
            Caption = 'Milestone Passed';

            trigger OnValidate()
            begin
                // HIS126.DAKO++
                "Milestone Date" := Today;
                "Milestone UserID" := UserId;
                // HIS126.DAKO--
            end;
        }
        field(5025896; "Source Invoicing Type"; Option)
        {
            CalcFormula = Lookup ("PSA Job PSP Line"."Invoicing Type" WHERE (Active = CONST (true),
                                                                            "Job No." = FIELD ("Job No."),
                                                                            Type = CONST ("Work Package"),
                                                                            "No." = FIELD ("Source Work Package Code"),
                                                                            "Phase Code" = FIELD ("Source Phase Code"),
                                                                            "Task Code" = FIELD ("Source Task Code"),
                                                                            "Step Code" = FIELD ("Source Step Code")));
            Caption = 'Source Invoicing Type';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,on Cost,Fixed Price,without Calc.,Milestone';
            OptionMembers = " ","on Cost","Fixed Price","without Calc.",Milestone;
        }
        field(5025897; "Is Milestone"; Boolean)
        {
            CalcFormula = Lookup ("PSA Job PSP Line".Milestone WHERE ("Job No." = FIELD ("Job No."),
                                                                     Active = CONST (true),
                                                                     Type = CONST ("Work Package"),
                                                                     "No." = FIELD ("Source Work Package Code"),
                                                                     "Phase Code" = FIELD ("Source Phase Code"),
                                                                     "Task Code" = FIELD ("Source Task Code"),
                                                                     "Step Code" = FIELD ("Source Step Code")));
            Caption = 'Source PSP Line Is Milestone';
            Description = 'PSA026.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5025898; "In Invoice Suggestion"; Boolean)
        {
            CalcFormula = Exist ("Invoice Suggestion Line" WHERE ("Job Ledger Entry No." = FIELD ("Entry No."),
                                                                 "Invoice Source" = CONST ("Advanced Plan")));
            Caption = 'In Invoice Suggestion';
            Description = 'PSA026.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5026320; "HOAI Adv. Payment"; Boolean)
        {
            Caption = 'HOAI Adv. Payment';
            Description = 'PSA029.psc';
        }
        field(5026321; "Posted Closure Inv. No."; Code[20])
        {
            Caption = 'Posted Closure Inv. No.';
            Description = 'PSA029.psc';
            Editable = false;
            TableRelation = IF ("Source Type" = CONST (Sales)) "Sales Invoice Header"
            ELSE
            IF ("Source Type" = CONST (Job)) "Sales Invoice Header"
            ELSE
            IF ("Source Type" = CONST (Purchase)) "Purch. Inv. Header";
            ValidateTableRelation = false;
        }
        field(5026322; Canceled; Boolean)
        {
            CalcFormula = Exist ("HOAI - Adv. Payment Mapping" WHERE ("Adv. Planning Entry No." = FIELD ("Entry No."),
                                                                     "Invoicing Status" = CONST (Canceled)));
            Caption = 'Canceled';
            Description = 'PSA029.psc';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5026323; "Correction for Entry No."; Integer)
        {
            Caption = 'Correction for Entry No.';
            Description = 'PSA029.psc';
            Editable = false;
            TableRelation = "Advance Planning Entry";
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
            SumIndexFields = "Adv. Amount";
        }
        key(Key2; "Source Type", "Source No.", "Source Line No.", "Planing Type")
        {
            SumIndexFields = "Adv. Amount";
        }
        key(Key3; "Source Type", "Source Account No.")
        {
            SumIndexFields = "Adv. Amount";
        }
        key(Key4; "Source Type", "Source No.", "Date of Invoice", "Planing Type")
        {
            SumIndexFields = "Adv. Amount";
        }
        key(Key5; "Source Type", "Source No.", "Work Package Code", "Phase Code", "Task Code", "Step Code", "Planing Type", "Date of Invoice")
        {
        }
        key(Key6; "Source Type", "Source No.", "Source Subtype", "Source Work Package Code", "Source Phase Code", "Source Task Code", "Source Step Code")
        {
        }
        key(Key7; "Correction for Entry No.")
        {
        }
    }

    fieldgroups
    {
        fieldgroup(DropDown; "Entry No.", "Date of Invoice", "Adv. Amount", "Payment Terms Code", Description, "Job No.", "Currency Code")
        {
        }
    }

    trigger OnDelete()
    var
        SalesLineLoc: Record "Sales Line";
        PurchLineLoc: Record "Purchase Line";
    begin
        // START PSA026.stw
        CheckPostedAdvInv;
        // STOP PSA026.stw
        // start az12.mz
        CalcFields("Refer to Sales", "Refer to Purchase");
        if "Refer to Sales" and ("Entry No." <> 0) then begin
            SalesLineLoc.Reset;
            SalesLineLoc.SetCurrentKey("Entry No. Planning Entry");
            SalesLineLoc.SetRange("Entry No. Planning Entry", "Entry No.");
            SalesLineLoc.SetRange(Advance, true);
            SalesLineLoc.DeleteAll(true);
        end;
        if "Refer to Purchase" and ("Entry No." <> 0) then begin
            PurchLineLoc.Reset;
            PurchLineLoc.SetCurrentKey("Entry No. Planning Entry");
            PurchLineLoc.SetRange("Entry No. Planning Entry", "Entry No.");
            PurchLineLoc.SetRange(Advance, true);
            PurchLineLoc.DeleteAll(true);
        end;
        // stop az12.mz

        // Start KVS002.mfe
        UpdateECMDocsOnDelete("Job No.", "Entry No.", "Customer Reference No.");
        // Start KVS001.mfe
        //  EcmRemoveJobNoFromDocs("Job No.", "Entry No.");
        // Stop KVS001.mfe
        // Stop KVS002.mfe
    end;

    trigger OnInsert()
    begin
        CreateDim;
        // Start KVS002.mfe
        UpdateECMDocsOnInsert("Job No.", "Entry No.", "Customer Reference No.");
        // Stop KVS002.mfe
    end;

    trigger OnModify()
    begin
        // HIS011.DAKO++
        if xRec."Milestone Passed" = "Milestone Passed" then
            // HIS.DAKO--
            // START PSA026.stw
            TestField("Advance Invoice No.", ''); // Was funktioniert jetzt nicht mehr?
        // STOP PSA026.stw
        // start psa03.ms
        CheckSourceSubtype;
        // stop psa03.ms

        // Start KVS002.mfe
        if ("Customer Reference No." = '') and (xRec."Customer Reference No." <> '') then begin
            UpdateECMDocsOnDelete("Job No.", "Entry No.", xRec."Customer Reference No.");
        end else begin
            if xRec."Customer Reference No." <> "Customer Reference No." then begin
                UpdateECMDocsOnModify("Job No.", "Entry No.", "Customer Reference No.");
                if xRec."Customer Reference No." <> '' then begin
                    UpdateECMDocsOnModify("Job No.", "Entry No.", xRec."Customer Reference No.");
                end;
            end;
        end;
        // Stop KVS002.mfe
    end;

    var
        Cust: Record Customer;
        Vendor: Record Vendor;
        SalesSetup: Record "Sales & Receivables Setup";
        PurchSetup: Record "Purchases & Payables Setup";
        AdvanceManagement: Codeunit "Management Advance";
        DimMgt: Codeunit DimensionManagement;
        C_AZ_PlanningSumPSPToBigMsg: Label 'The Advance Planning Amount %1 is bigger then the Order Amount of the included PSP-Lines  %2.';
        C_AZ_PlanningSumToBigMsg: Label 'The Advance Planning Amount %1 is bigger then the Order Amount %2.';
        Text002: Label 'You can''t change the field %1 at cumulative Adv.';
        Text003: Label 'The existing Values in Adv.Plan Entries have not changed. Please change manually.';
        C_PSA_JobInvalidTxt: Label 'Invalid Job No.';
        C_PSA_JobNoActiveBudgetTxt: Label 'There is active budget for job %1';
        C_PSA_NoValidPSPLineTxt: Label 'There is PSP-Line for job %1 with the date in this %2.';
        C_PSA_PSPLineStatusTxt: Label 'The chosen invoicing PSP-Line has not the status Order.';
        C_PSA_PSPLineInvTypeTxt: Label 'The chosen invoicing PSP-Line has an invalid %1.';
        C_PSA_PleaseEnterWPTxt: Label 'Please choose a Work Package for the %1 %2.';
        _PSA_: Boolean;
        Currency: Record Currency;
        AdvancePaymentPlanMgt: Codeunit "(Advance) Payment Plan Mgt.";
        C_PSA_ErrorDeletePostedLineErr: Label 'This Planning entry has already been invoiced and perhaps also closing invoiced. You cannot delete this line unless everything is canceled.';
        C_PSA_LastLineInvoicedTxt: Label '%1 %2 has been found as last line, but is already invoiced. Please check %3 of the planning lines of this job/pspline.';
        SkipMessage: Boolean;
        AutoUpdatePlanAmt: Boolean;
        C_HIS_GLAccNotForPlanningTypeAdvanceErr: Label 'You can''t use G/L Account No. for Planing Type Advance Invoice.';
        JobsSetup: Record "Jobs Setup";

    [Scope('Internal')]
    procedure GetBaseAmount(var ActBaseAmount: Decimal)
    var
        SalesHeaderLoc: Record "Sales Header";
        SalesLineLoc: Record "Sales Line";
        JobLoc: Record Job;
        PurchaseHeaderLoc: Record "Purchase Header";
        PurchaseLineLoc: Record "Purchase Line";
    begin
        ActBaseAmount := 0;

        // START PSA026.stw
        CalcFields("Is Milestone");
        if "Is Milestone" then begin
            ActBaseAmount := AdvancePaymentPlanMgt.CalcBaseAmountAdvP(Rec);
            exit;
        end;
        // STOP PSA026.stw

        case "Source Type" of
            "Source Type"::Job:
                begin
                    // start kvs001.mz
                    if JobLoc.Get("Source No.") then begin
                        //start psa028.mr
                        //  AdvanceManagement.CalcJobAmount(JobLoc,ActBaseAmount,ActBaseAmount);
                        //END;
                        //stop psa028.mr
                        // stop kvs001.mz

                        // start psa11.mr
                        JobLoc.CalcFields("Active Job Budget Name", "Active Version No.");
                        JobLoc.SetFilter("PSP Job-Version Filter", JobLoc."Active Version No.");
                        JobLoc.SetFilter("PSP Job-Budgetfilter", JobLoc."Active Job Budget Name");
                        if "Source Subtype" = "Source Subtype"::"PSP-Line" then begin
                            TestField("Source Work Package Code");
                            JobLoc.SetRange("Work Package Filter", "Source Work Package Code");
                            JobLoc.SetRange("Phase Filter", "Source Phase Code");
                            JobLoc.SetRange("Task Filter", "Source Task Code");
                            JobLoc.SetRange("Step Filter", "Source Step Code");
                        end;
                        "Currency Code" := JobLoc."Invoice Currency Code";
                        // start psa014.mz + psa020.mr
                        JobLoc.SetFilter("Ignore Inv. Plan Filter", '%1', false);
                        JobLoc.CalcFields("Budgeted Price PSP (ICY)");
                        ActBaseAmount := JobLoc."Budgeted Price PSP (ICY)";
                        // stop psa014.mz + psa020.mr
                        // stop psa11.mr
                    end;
                end;
            "Source Type"::Sales:
                begin
                    if "Source Line No." = 0 then begin
                        if SalesHeaderLoc.Get(SalesHeaderLoc."Document Type"::Order, "Source No.") then begin
                            AdvanceManagement.CalcSalesAmount(SalesHeaderLoc, SalesHeaderLoc.Amount, SalesHeaderLoc."Amount Including VAT");
                            // SalesHead.CALCFIELDS(Amount);
                            ActBaseAmount := SalesHeaderLoc.Amount;
                        end;
                    end else begin
                        if SalesLineLoc.Get(SalesLineLoc."Document Type"::Order, "Source No.", "Source Line No.") then begin
                            ActBaseAmount := SalesLineLoc."Line Amount";
                        end;
                    end;
                end;
            "Source Type"::Purchase:
                begin
                    if "Source Line No." = 0 then begin
                        if PurchaseHeaderLoc.Get(PurchaseHeaderLoc."Document Type"::Order, "Source No.") then begin
                            AdvanceManagement.CalcPurchaseAmount(PurchaseHeaderLoc, PurchaseHeaderLoc.Amount, PurchaseHeaderLoc."Amount Including VAT");
                            //PurchHead.CALCFIELDS(Amount);
                            ActBaseAmount := PurchaseHeaderLoc.Amount;
                        end;
                    end else begin
                        if PurchaseLineLoc.Get(PurchaseLineLoc."Document Type"::Order, "Source No.", "Source Line No.") then begin
                            ActBaseAmount := PurchaseLineLoc."Line Amount";
                        end;
                    end;
                end;
        end;
    end;

    [Scope('Internal')]
    procedure CreateDim()
    var
        TableID: array[10] of Integer;
        No: array[10] of Code[20];
        PurchHeaderLoc: Record "Purchase Header";
        PurchLineLoc: Record "Purchase Line";
        SalesHeaderLoc: Record "Sales Header";
        SaleslineLoc: Record "Sales Line";
    begin
        "Dimension Set ID" := 0;

        "Shortcut Dimension 1 Code" := '';
        "Shortcut Dimension 2 Code" := '';
        case "Source Type" of
            "Source Type"::Purchase:
                begin
                    TestField("Source No.");
                    if "Source Line No." = 0 then begin
                        PurchHeaderLoc.Get(PurchHeaderLoc."Document Type"::Order, "Source No.");
                        "Dimension Set ID" := PurchHeaderLoc."Dimension Set ID";
                        "Shortcut Dimension 1 Code" := PurchHeaderLoc."Shortcut Dimension 1 Code";
                        "Shortcut Dimension 2 Code" := PurchHeaderLoc."Shortcut Dimension 2 Code";
                    end else begin
                        PurchLineLoc.Get(PurchLineLoc."Document Type"::Order, "Source No.", "Source Line No.");
                        "Dimension Set ID" := PurchLineLoc."Dimension Set ID";
                        "Shortcut Dimension 1 Code" := PurchLineLoc."Shortcut Dimension 1 Code";
                        "Shortcut Dimension 2 Code" := PurchLineLoc."Shortcut Dimension 2 Code";
                    end;
                end;
            "Source Type"::Sales:
                begin
                    TestField("Source No.");
                    if "Source Line No." = 0 then begin
                        SalesHeaderLoc.Get(SalesHeaderLoc."Document Type"::Order, "Source No.");
                        "Dimension Set ID" := SalesHeaderLoc."Dimension Set ID";
                        "Shortcut Dimension 1 Code" := SalesHeaderLoc."Shortcut Dimension 1 Code";
                        "Shortcut Dimension 2 Code" := SalesHeaderLoc."Shortcut Dimension 2 Code";
                    end else begin
                        SaleslineLoc.Get(SaleslineLoc."Document Type"::Order, "Source No.", "Source Line No.");
                        "Dimension Set ID" := SaleslineLoc."Dimension Set ID";
                        "Shortcut Dimension 1 Code" := SaleslineLoc."Shortcut Dimension 1 Code";
                        "Shortcut Dimension 2 Code" := SaleslineLoc."Shortcut Dimension 2 Code";
                    end;
                end;
            "Source Type"::Job:
                begin
                    // START PSA030.stw
                    TableID[1] := DATABASE::Job;
                    No[1] := "Source No.";
                    TableID[2] := DATABASE::"Work Package";
                    No[2] := "Work Package Code";

                    OnAfterCreateDimTableIDs(Rec, CurrFieldNo, TableID, No);

                    "Shortcut Dimension 1 Code" := '';
                    "Shortcut Dimension 2 Code" := '';
                    "Dimension Set ID" :=
                      DimMgt.GetDefaultDimID(
                        TableID, No, '', "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", 0, 0);

                    OnAfterCreatedDimensionSet(Rec, CurrFieldNo);
                    // STOP PSA030.stw
                end;
        end;
    end;

    [Scope('Internal')]
    procedure ValidateShortcutDimCode(FieldNumberPar: Integer; var ShortcutDimCodeVar: Code[20])
    begin
        DimMgt.ValidateShortcutDimValues(FieldNumberPar, ShortcutDimCodeVar, "Dimension Set ID");
    end;

    [Scope('Internal')]
    procedure CheckPlanningSum()
    var
        AdvancePlanningEntryLoc: Record "Advance Planning Entry";
        PlanningSumLoc: Decimal;
        ActBaseAmountLoc: Decimal;
        ActRecInsertedLoc: Boolean;
    begin
        // START PSA026.stw
        if SkipMessage then begin
            exit;
        end;
        // STOP PSA026.stw
        // start psa030.mz // auto. Rückrechnung der Beträge kann hierüber deaktiviert werden
        // AutoUpdatePlanAmt := FALSE;
        AutoUpdatePlanAmt := true;
        // stop psa030.mz

        // START PSA026.stw
        // AdvancePlanningEntryLoc.SETCURRENTKEY("Source Type","Source No.","Source Line No.","Planing Type");
        AdvancePlanningEntryLoc.SetCurrentKey("Source Type", "Source No.", "Source Line No.", "Planing Type", "Date of Invoice");
        // STOP PSA026.stw
        AdvancePlanningEntryLoc.SetRange("Source Type", "Source Type");
        AdvancePlanningEntryLoc.SetRange("Source No.", "Source No.");
        AdvancePlanningEntryLoc.SetRange("Planing Type", "Planing Type"::Advance);
        // HIS447.DAKO++
        AdvancePlanningEntryLoc.SetRange("Advance Credit Memo No.", '');
        // HIS447.DAKO--
        //start psa028.mr
        if ("Source Type" = "Source Type"::Job) and
           ("Source Subtype" = "Source Subtype"::"PSP-Line")
        then begin
            AdvancePlanningEntryLoc.SetRange("Source Work Package Code", "Source Work Package Code");
            AdvancePlanningEntryLoc.SetRange("Source Phase Code", "Source Phase Code");
            AdvancePlanningEntryLoc.SetRange("Source Task Code", "Source Task Code");
            AdvancePlanningEntryLoc.SetRange("Source Step Code", "Source Step Code");
        end;
        //stop psa028.mr
        PlanningSumLoc := 0;
        ActRecInsertedLoc := false;

        if AdvancePlanningEntryLoc.FindSet(false, false) then begin
            repeat
                if AdvancePlanningEntryLoc."Entry No." = "Entry No." then begin
                    PlanningSumLoc := PlanningSumLoc + "Adv. Amount";
                    ActRecInsertedLoc := true;
                end else
                    PlanningSumLoc := PlanningSumLoc + AdvancePlanningEntryLoc."Adv. Amount";
            until AdvancePlanningEntryLoc.Next = 0;
        end;

        if not ActRecInsertedLoc then
            PlanningSumLoc := PlanningSumLoc + "Adv. Amount";

        if AdvancePlanningEntryLoc.FindFirst then begin
            AdvancePlanningEntryLoc."Source Line No." := 0;
            AdvancePlanningEntryLoc.GetBaseAmount(ActBaseAmountLoc);
            // START PSA026.stw
            AdvancePlanningEntryLoc.FindLast;
            if AdvancePlanningEntryLoc."Entry No." = "Entry No." then begin
                // STOP PSA026.stw
                if (ActBaseAmountLoc < PlanningSumLoc) and
                   GuiAllowed and
                   (CurrFieldNo <> 0)
                then begin
                    // start psa020.mr + PSA024.stw
                    if "Source Type" = "Source Type"::Job then begin
                        Message(C_AZ_PlanningSumPSPToBigMsg, PlanningSumLoc, ActBaseAmountLoc);
                    end else begin
                        Message(C_AZ_PlanningSumToBigMsg, PlanningSumLoc, ActBaseAmountLoc);
                    end;
                    // stop psa020.mr + PSA024.stw
                end;
                // START PSA026.stw
            end else begin
                if AdvancePlanningEntryLoc."Advance Invoice No." <> '' then begin
                    Message(C_PSA_LastLineInvoicedTxt, TableCaption, AdvancePlanningEntryLoc."Entry No.", FieldCaption("Date of Invoice"));
                end else begin
                    // start psa030.mz
                    if AutoUpdatePlanAmt then begin
                        // stop psa030.mz
                        // Difference to last line
                        AdvancePlanningEntryLoc.Validate("Adv. Amount", AdvancePlanningEntryLoc."Adv. Amount" + ActBaseAmountLoc - PlanningSumLoc);
                        AdvancePlanningEntryLoc.Modify(true);
                        // start psa030.mz
                    end;
                    // stop psa030.mz
                end;
            end;
            // STOP PSA026.stw
        end;
    end;

    [Scope('Internal')]
    procedure ChangePriceInclVAT(SourceTypePar: Option Sales,Job,Purchase; SourceNoPar: Code[20]; NewPriceInclVATPar: Boolean)
    var
        AdvPlanEntryLoc: Record "Advance Planning Entry";
    begin
        // start az08.mz
        if SourceTypePar = SourceTypePar::Job then
            exit;
        AdvPlanEntryLoc.LockTable;
        AdvPlanEntryLoc.Reset;
        AdvPlanEntryLoc.SetCurrentKey("Source Type", "Source No.");
        AdvPlanEntryLoc.SetRange("Source No.", SourceNoPar);
        AdvPlanEntryLoc.SetRange("Source Type", SourceTypePar);
        if AdvPlanEntryLoc.FindSet then
            repeat
                AdvPlanEntryLoc.CalcFields("Refer to Sales", "Refer to Purchase");
                if AdvPlanEntryLoc."Refer to Sales" or AdvPlanEntryLoc."Refer to Purchase" or
                   (AdvPlanEntryLoc."Advance Invoice No." <> '')
                then begin
                    if AdvPlanEntryLoc."Cumulative Advance" and (AdvPlanEntryLoc."Prices Including VAT" <> NewPriceInclVATPar) then
                        Error(StrSubstNo(Text002, AdvPlanEntryLoc.FieldCaption("Prices Including VAT")));
                end else begin
                    AdvPlanEntryLoc."Prices Including VAT" := NewPriceInclVATPar;
                    if AdvPlanEntryLoc."Percent of Amount" <> 0 then
                        AdvPlanEntryLoc.Validate("Percent of Amount")
                    else
                        if AdvPlanEntryLoc."Adv. Amount" <> 0 then
                            Message(Text003);
                    AdvPlanEntryLoc.Modify;
                end;
            until AdvPlanEntryLoc.Next = 0;
        // stop az08.mz
    end;

    [Scope('Internal')]
    procedure GetSourceNoInfo()
    var
        SalesHeaderLoc: Record "Sales Header";
        JobLoc: Record Job;
        PurchaseHeaderLoc: Record "Purchase Header";
    begin
        // start az08.mz
        case "Source Type" of
            "Source Type"::Job:
                begin
                    if JobLoc.Get("Source No.") then begin
                        // start az10.mz
                        "Currency Code" := JobLoc."Invoice Currency Code";
                        // stop az10.mz
                    end;
                end;
            "Source Type"::Sales:
                begin
                    if SalesHeaderLoc.Get(SalesHeaderLoc."Document Type"::Order, "Source No.") then begin
                        "Prices Including VAT" := SalesHeaderLoc."Prices Including VAT";
                        // start az10.mz
                        "Currency Code" := SalesHeaderLoc."Currency Code";
                        // stop az10.mz
                    end;
                end;
            "Source Type"::Purchase:
                begin
                    if PurchaseHeaderLoc.Get(PurchaseHeaderLoc."Document Type"::Order, "Source No.") then begin
                        "Prices Including VAT" := PurchaseHeaderLoc."Prices Including VAT";
                        // start az10.mz
                        "Currency Code" := PurchaseHeaderLoc."Currency Code";
                        // stop az10.mz
                    end;
                end;
        end;
        // stop az08.mz
    end;

    [Scope('Internal')]
    procedure ShowDimensions()
    begin
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet2(
            "Dimension Set ID", StrSubstNo('%1 %2', TableCaption, "Entry No."),
            "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code");
    end;

    local procedure _PSAF_()
    begin
    end;

    [Scope('Internal')]
    procedure CalcWarningText(var WarningTextVar: Text[250]): Boolean
    var
        jobLoc: Record Job;
        PSPLineLoc: Record "PSA Job PSP Line";
        salesHeaderLoc: Record "Sales Header";
        purchHeaderLoc: Record "Purchase Header";
    begin
        // start psa04.ms
        WarningTextVar := '';
        // start psa019.mz
        if ("Source Type" = "Source Type"::Sales) and
           (salesHeaderLoc.Get(salesHeaderLoc."Document Type"::Order, "Source No."))
        then begin
            SalesSetup.Get;
            if SalesSetup."Job Posting on Prepayment" and
               (salesHeaderLoc."Job No." <> '')
            then begin
                if "Work Package Code" = '' then begin
                    WarningTextVar := StrSubstNo(C_PSA_PleaseEnterWPTxt, Format("Source Type"), "Source No.");
                    exit(true);
                end;
            end;
        end;
        if ("Source Type" = "Source Type"::Purchase) and
           (purchHeaderLoc.Get(purchHeaderLoc."Document Type"::Order, "Source No."))
        then begin
            PurchSetup.Get;
            if PurchSetup."Job Posting on Prepayment" and
               (purchHeaderLoc."Job No." <> '')
            then begin
                if "Work Package Code" = '' then begin
                    WarningTextVar := StrSubstNo(C_PSA_PleaseEnterWPTxt, Format("Source Type"), "Source No.");
                    exit(true);
                end;
            end;
        end;
        // stop psa019.mz

        if "Source Type" <> "Source Type"::Job then begin // checking only for jobs
            exit(false);
        end;

        if not jobLoc.Get("Source No.") then begin
            WarningTextVar := C_PSA_JobInvalidTxt;
            exit(true);
        end;

        jobLoc.CalcFields("Active Job Budget Name", "Active Version No.");
        if jobLoc."Active Job Budget Name" = '' then begin
            WarningTextVar := StrSubstNo(C_PSA_JobNoActiveBudgetTxt, jobLoc."No.");
            exit(true);
        end;

        if "Work Package Code" = '' then begin
            WarningTextVar := StrSubstNo(C_PSA_NoValidPSPLineTxt, jobLoc."No.", TableCaption);
            exit(true);
        end;

        PSPLineLoc.Reset;
        PSPLineLoc.SetCurrentKey(
          "Job No.", "Job Budget Name", "Version No.", Type, "No.", "Phase Code", "Task Code", "Step Code");
        PSPLineLoc.SetRange("Job No.", jobLoc."No.");
        PSPLineLoc.SetRange("Job Budget Name", jobLoc."Active Job Budget Name");
        PSPLineLoc.SetRange("Version No.", jobLoc."Active Version No.");
        PSPLineLoc.SetRange(Type, PSPLineLoc.Type::"Work Package");
        PSPLineLoc.SetRange("No.", "Work Package Code");
        PSPLineLoc.SetRange("Phase Code", "Phase Code");
        PSPLineLoc.SetRange("Task Code", "Task Code");
        PSPLineLoc.SetRange("Step Code", "Step Code");
        if not PSPLineLoc.FindFirst then begin
            WarningTextVar := StrSubstNo(C_PSA_NoValidPSPLineTxt, "Job No.", TableCaption);
            exit(true);
        end;

        if PSPLineLoc.Status <> PSPLineLoc.Status::Order then begin
            WarningTextVar := C_PSA_PSPLineStatusTxt;
            exit(true);
        end;

        if not (PSPLineLoc."Invoicing Type" in
             [PSPLineLoc."Invoicing Type"::"on Cost",
              PSPLineLoc."Invoicing Type"::"Fixed Price",
              // Start psa16.mr
              PSPLineLoc."Invoicing Type"::Milestone])
        then begin
            // Stop psa16.mr
            WarningTextVar := StrSubstNo(C_PSA_PSPLineInvTypeTxt, PSPLineLoc.FieldCaption("Invoicing Type"));
            exit(true);
        end;
        exit(false);
        // stop psa04.ms
    end;

    local procedure CheckSourceSubtype()
    var
        JobLoc: Record Job;
    begin
        // start psa03.ms + az06.mz
        // IF ("Source Type" = "Source Type"::Job) AND ("Source No." <> '') THEN BEGIN
        if ("Source Type" = "Source Type"::Job) and
           ("Source No." <> '') and
           ("Planing Type" = "Planing Type"::Advance)
        then begin
            // stop az06.mz
            JobLoc.Get("Source No.");
            JobLoc.TestField("Adv./Paym. Planing Level", "Source Subtype");
            if "Source Subtype" = "Source Subtype"::"PSP-Line" then
                TestField("Source Work Package Code");
        end;
        // stop psa03.ms
    end;

    [Scope('Internal')]
    procedure GetActivitySingleLine()
    var
        _PSALoc_: Boolean;
        AdvPlanLoc: Record "Advance Planning Entry";
        GetActivityLoc: Codeunit "Get Activity Management";
    begin
        // START PSA021.stw
        if AdvPlanLoc.Get("Entry No.") then;
        AdvPlanLoc.TransferFields(Rec);
        GetActivityLoc.GetActForAdvancePlanEntry(AdvPlanLoc);
        AdvPlanLoc.CreateDim;
        TransferFields(AdvPlanLoc);
        // STOP PSA021.stw
    end;

    [Scope('Internal')]
    procedure GetSourceActivitySingleLine()
    var
        _PSALoc_: Boolean;
        GetActivityLoc: Codeunit "Get Activity Management";
    begin
        // START PSA021.stw
        GetActivityLoc.GetActForAdvancePlanEntrySource(Rec);
        CreateDim;
        // STOP PSA021.stw
    end;

    local procedure ShowPostedDocument()
    var
        SalesInvHeaderLoc: Record "Sales Invoice Header";
        SalesInvHeaderAdvFormLoc: Page "Posted Advance Sales Invoices";
        PurchInvHeaderLoc: Record "Purch. Inv. Header";
        PurchInvHeaderAdvFormLoc: Page "Posted Adv. Purchase Invoices";
        PostedSalesInvoicesLoc: Page "Posted Sales Invoices";
    begin
        // START PSA024.stw
        TestField("Advance Invoice No.");
        case "Source Type" of
            "Source Type"::Sales, "Source Type"::Job:
                begin
                    // START PSA026.stw
                    // START KVS001.stw
                    // IF ("Planing Type" = "Planing Type"::"Closing Invoice") THEN BEGIN
                    if "Planing Type" in ["Planing Type"::"Closing Invoice", "Planing Type"::"Sales Invoice"] then begin
                        // STOP KVS001.stw
                        Clear(PostedSalesInvoicesLoc);
                        PostedSalesInvoicesLoc.LookupMode(true);
                        if "Advance Invoice No." <> '' then begin
                            if SalesInvHeaderLoc.Get("Advance Invoice No.") then begin
                                PostedSalesInvoicesLoc.SetRecord(SalesInvHeaderLoc);
                            end;
                        end;
                        PostedSalesInvoicesLoc.RunModal;
                    end else begin
                        // STOP PSA026.stw
                        Clear(SalesInvHeaderAdvFormLoc);
                        SalesInvHeaderAdvFormLoc.LookupMode(true);
                        if "Advance Invoice No." <> '' then begin
                            if SalesInvHeaderLoc.Get("Advance Invoice No.") then begin
                                SalesInvHeaderAdvFormLoc.SetRecord(SalesInvHeaderLoc);
                            end;
                        end;
                        SalesInvHeaderAdvFormLoc.RunModal;
                        // START PSA026.stw
                    end;
                    // STOP PSA026.stw
                end;
            "Source Type"::Purchase:
                begin
                    Clear(PurchInvHeaderAdvFormLoc);
                    PurchInvHeaderAdvFormLoc.LookupMode(true);
                    if "Advance Invoice No." <> '' then begin
                        if PurchInvHeaderLoc.Get("Advance Invoice No.") then begin
                            PurchInvHeaderAdvFormLoc.SetRecord(PurchInvHeaderLoc);
                        end;
                    end;
                    PurchInvHeaderAdvFormLoc.RunModal;
                end;
        end;
        // STOP PSA024.stw
    end;

    [Scope('Internal')]
    procedure SetSkipMessage(SkipMessagePar: Boolean)
    begin
        // START PSA026.stw
        SkipMessage := SkipMessagePar;
        // STOP PSA026.stw
    end;

    local procedure CheckPostedAdvInv()
    var
        CustLedgEntryLoc: Record "Cust. Ledger Entry";
    begin
        // START PSA026.stw
        if ("Advance Invoice No." = '') or
           ("Planing Type" <> "Planing Type"::Advance)
        then begin
            exit;
        end;

        CustLedgEntryLoc.Reset;
        CustLedgEntryLoc.SetCurrentKey("Document No.");
        CustLedgEntryLoc.SetRange("Document No.", "Advance Invoice No.");
        CustLedgEntryLoc.SetRange("Document Type", CustLedgEntryLoc."Document Type"::Invoice);
        CustLedgEntryLoc.SetAutoCalcFields(Amount, "Amount Closing", "Amount Credit");
        if CustLedgEntryLoc.FindFirst then begin
            if (CustLedgEntryLoc.Amount + CustLedgEntryLoc."Amount Credit" <> 0) or
               (CustLedgEntryLoc."Amount Closing" <> 0)
            then begin
                Error(C_PSA_ErrorDeletePostedLineErr);
            end;
        end;
        // STOP PSA026.stw
    end;

    local procedure GetCurrency()
    begin
        // START PSA026.stw
        if "Currency Code" = '' then begin
            Currency.InitRoundingPrecision;
        end else begin
            Currency.Get("Currency Code");
            Currency.TestField("Amount Rounding Precision");
        end;
        // STOP PSA026.stw
    end;

    [Scope('Internal')]
    procedure CheckPaymentPlanTotal(MessageTypePar: Option OnlyDiff,Confirm,Verbose)
    begin
        // START PSA026.stw
        TestField("Job No.");
        AdvancePaymentPlanMgt.CheckJobSalesTotalInPaymentPlan("Job No.", MessageTypePar);
        // STOP PSA026.stw
    end;

    [Scope('Internal')]
    procedure CheckPaymentPlanTotalMultiple(var AdvancePlanningEntryVar: Record "Advance Planning Entry")
    begin
        // START PSA026.stw
        with AdvancePlanningEntryVar do begin
            FindSet(false, false);
            repeat
                TestField("Job No.");
                AdvancePaymentPlanMgt.CheckJobSalesTotalInPaymentPlan("Job No.", 0); // Only Differences
            until Next = 0;
        end;
        // STOP PSA026.stw
    end;

    [Scope('Internal')]
    procedure IsCorrectedBy(): Integer
    var
        CorrectingAdvPayEntryLoc: Record "Advance Planning Entry";
    begin
        // Start PSA029.psc
        CorrectingAdvPayEntryLoc.SetCurrentKey("Correction for Entry No.");
        CorrectingAdvPayEntryLoc.SetRange("Correction for Entry No.", "Entry No.");
        if CorrectingAdvPayEntryLoc.FindFirst then
            exit(CorrectingAdvPayEntryLoc."Entry No.");
        exit(0);
        // Stop PSA029.psc
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateDimTableIDs(var AdvancePlanningEntryVar: Record "Advance Planning Entry"; FieldNoPar: Integer; var TableIDVar: array[10] of Integer; var NoVar: array[10] of Code[20])
    begin
        // PSA030.stw: New Event: Only used with Type Job...
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreatedDimensionSet(var AdvancePlanningEntryVar: Record "Advance Planning Entry"; CurrfieldNoPar: Integer)
    begin
        // PSA030.stw: New Event: Only used with Type Job...
    end;

    local procedure _ECM_()
    begin
    end;

    local procedure EcmAddJobNoToDocs(JobNoPar: Code[20]; EntrytNrPar: Integer): Boolean
    var
        ECMBridgeLoc: Codeunit ECMBridge;
        [RunOnClient]
        QueryLoc: DotNet Query;
        ParameterBuilderLoc: DotNet ParameterBuilder;
        [RunOnClient]
        ECMFieldList: DotNet Array;
        [RunOnClient]
        ECMField: DotNet Field;
        ParamaterLoc: Text;
        EntryNoText: Text[30];
        ParameterLoc2: Text;
        ParameterUpdLoc: Text;
        ParameterNewLoc: Text;
        arrayCurrVorgangsNrLoc: array[1000] of Text;
        QueryCategoryLoc: Text;
        HitCountLoc: Integer;
        jLoc: Integer;
        kLoc: Integer;
        countMaxLoc: Integer;
        AnzPlanLfdNrFouncLoc: Boolean;
        UpdateOkLoc: Boolean;
        ERROR001: Label 'More then one document found.';
        ERROR002: Label 'Error while updating the document.';
        ERROR003: Label 'No connection to ECMBridge';
        ERROR004: Label 'Missing parameter while calling function EcmAddGuaranteeNoToDocs';
    begin
        // Start KVS001.mfe
        ECMBridgeLoc.InitECMBridge;
        QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
        ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;

        EntryNoText := Format(EntrytNrPar);
        ParameterBuilderLoc.Category := 'PSA/Verkauf/Vertrag';
        ParameterBuilderLoc.AddField('Projektnummer', "Job No.", true, true, 60000, false, 'String');
        ParamaterLoc := ParameterBuilderLoc.GetParameterString;

        QueryLoc.SetFieldValues(ParamaterLoc);
        HitCountLoc := QueryLoc.Search;
        if HitCountLoc > 0 then begin
            repeat
                QueryCategoryLoc := QueryLoc.GetValue('$Category');
                if QueryCategoryLoc = 'PSA/Verkauf/Vertrag' then begin
                    ParameterLoc2 := QueryLoc.GetIndexValues;
                    ParameterBuilderLoc.Clear;
                    countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
                    //Read field list from parameterstring 'ParameterLoc2'
                    kLoc := 0;
                    AnzPlanLfdNrFouncLoc := false;
                    //Get all fields by name from parameter 'Projektnummer' and build the current array of process numbers
                    foreach ECMField in ParameterBuilderLoc.Fields do begin
                        if ECMField.Name = 'AnzahlPlanLfdNr' then begin
                            kLoc += 1;
                            arrayCurrVorgangsNrLoc[kLoc] := Format(ECMField.Value);
                            if arrayCurrVorgangsNrLoc[kLoc] = EntryNoText then
                                AnzPlanLfdNrFouncLoc := true;
                        end;
                    end;
                    // AnzPlanLfdNr already exists, then do not add multiple times
                    if AnzPlanLfdNrFouncLoc = false then begin

                        // Add AnzPlanLfdNr in value table 'arrayCurrVorgangsNrLoc'
                        kLoc += 1;
                        SetValuetoArray(arrayCurrVorgangsNrLoc, kLoc, EntryNoText);

                        //Building a new parameter string with all fields in the array of AnzahlPlanLfdNrText
                        ParameterBuilderLoc.Clear;
                        for jLoc := 1 to kLoc do begin
                            ParameterBuilderLoc.AddField('AnzahlPlanLfdNr', arrayCurrVorgangsNrLoc[jLoc], true, true, 0, false, 'String');
                        end;
                        //Get the new parameter string from the paramBuilder
                        ParameterUpdLoc := ParameterBuilderLoc.GetParameterString;
                        //Merge the new parameter string to the parameter string from the found document.
                        //  Existing fields and field values were ignored.
                        ParameterNewLoc := ParameterBuilderLoc.Update(ParameterLoc2, ParameterUpdLoc, true);

                        //Set the expanded field list and update the document
                        if QueryLoc.SetIndexValues(ParameterNewLoc) then begin
                            UpdateOkLoc := QueryLoc.Update;
                            if not UpdateOkLoc then begin
                                Error(ERROR002);
                                exit(false);
                            end;
                        end;
                    end;
                end;
            until QueryLoc.Next = false;

        end;
        // Stop KVS001.mfe
    end;

    local procedure EcmRemoveJobNoFromDocs(JobNoPar: Code[20]; EntrytNrPar: Integer): Boolean
    var
        ERROR001: Label 'More then one document found.';
        ERROR002: Label 'Error while updating the document.';
        ERROR003: Label 'No connection to ECMBridge';
        ERROR004: Label 'Missing parameter while calling function EcmAddGuaranteeNoToDocs';
        ECMBridgeLoc: Codeunit ECMBridge;
        [RunOnClient]
        QueryLoc: DotNet Query;
        ParameterBuilderLoc: DotNet ParameterBuilder;
        ParameterBuilderNewLoc: DotNet ParameterBuilder;
        [RunOnClient]
        ECMFieldList: DotNet Array;
        [RunOnClient]
        ECMField: DotNet Field;
        MyFieldValueLoc: Variant;
        ParamaterLoc: Text;
        EntryNoText: Text[30];
        ParameterLoc2: Text;
        ParameterNewLoc: Text;
        QueryCategoryLoc: Text;
        MyFieldNameLoc: Text;
        MyFieldTypeLoc: Text;
        kLoc: Integer;
        countMaxLoc: Integer;
        SequenceNoLoc: Integer;
        HitCountLoc: Integer;
        AnzPlanLfdNrFouncLoc: Boolean;
        UpdateOkLoc: Boolean;
    begin
        // Start KVS001.mfe
        ECMBridgeLoc.InitECMBridge;
        QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
        ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;

        EntryNoText := Format(EntrytNrPar);
        ParameterBuilderLoc.Category := 'PSA/Verkauf/Vertrag';
        ParameterBuilderLoc.AddField('Projektnummer', JobNoPar, true, true, 60000, false, 'String');
        ParamaterLoc := ParameterBuilderLoc.GetParameterString;

        QueryLoc.SetFieldValues(ParamaterLoc);
        HitCountLoc := QueryLoc.Search;
        if HitCountLoc > 0 then begin
            repeat
                QueryCategoryLoc := QueryLoc.GetValue('$Category');
                if QueryCategoryLoc = 'PSA/Verkauf/Vertrag' then begin
                    ParameterLoc2 := QueryLoc.GetIndexValues;
                    ParameterBuilderLoc.Clear;
                    countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
                    //Read field list from parameterstring 'ParameterLoc2'
                    kLoc := 0;
                    AnzPlanLfdNrFouncLoc := false;
                    //Get all fields by name from parameter 'AnzahlPlanLfdNr' and build the current array of process numbers
                    ParameterBuilderNewLoc := ParameterBuilderNewLoc.ParameterBuilder;
                    foreach ECMField in ParameterBuilderLoc.Fields do begin
                        MyFieldValueLoc := ECMField.Value;
                        MyFieldNameLoc := Format(ECMField.Name);
                        MyFieldTypeLoc := Format(ECMField.DataType);
                        if MyFieldNameLoc <> 'AnzahlPlanLfdNr' then begin
                            if Format(MyFieldValueLoc) = EntryNoText then begin
                                AnzPlanLfdNrFouncLoc := true;
                            end else begin
                                SequenceNoLoc := 10000 + kLoc;
                                ParameterBuilderNewLoc.AddField(MyFieldNameLoc, MyFieldValueLoc, true, true, SequenceNoLoc, false, MyFieldTypeLoc);
                                kLoc += 1;
                            end;
                        end else begin
                            SequenceNoLoc := 10000 + kLoc;
                            ParameterBuilderNewLoc.AddField(MyFieldNameLoc, MyFieldValueLoc, true, true, SequenceNoLoc, false, MyFieldTypeLoc);
                            kLoc += 1;
                        end;
                    end;
                    // AnzPlanLfdNr already exists, then update without AnzPlanLfdNr
                    if AnzPlanLfdNrFouncLoc then begin
                        ParameterNewLoc := ParameterBuilderNewLoc.GetParameterString;
                        //        MESSAGE(ParameterNewLoc);
                        //Set the new field list and update the document
                        if QueryLoc.SetIndexValues(ParameterNewLoc) then begin
                            UpdateOkLoc := QueryLoc.Update;
                            if not UpdateOkLoc then begin
                                Error(ERROR002);
                                exit(false);
                            end;
                        end;
                    end;
                end;
            until QueryLoc.Next = false;

        end;
        // Stop KVS001.mfe
    end;

    local procedure SetValuetoArray(var ReturnValueVar: array[1000] of Text; var iVar: Integer; NewValuePar: Text)
    var
        jLoc: Integer;
        ValueExistsLoc: Boolean;
    begin
        // Start KVS001.mfe
        // Filled Returnvaluearray from function GetAlternativeValue
        if NewValuePar = '' then begin
            exit;
        end;
        ValueExistsLoc := false;
        for jLoc := 1 to iVar do begin
            if ReturnValueVar[jLoc] = NewValuePar then begin
                ValueExistsLoc := true;
            end;
        end;
        if ValueExistsLoc = false then begin
            iVar += 1;
            ReturnValueVar[iVar] := NewValuePar;
        end;
        // Stop KVS001.mfe
    end;

    local procedure UpdateECMDocsOnJobValidate()
    begin
        // Start KVS001.mfe
        if (xRec."Customer Reference No." = '') and ("Customer Reference No." <> '') then
            EcmAddJobNoToDocs("Job No.", "Entry No.");
        if (xRec."Customer Reference No." <> '') and ("Customer Reference No." = '') then
            EcmRemoveJobNoFromDocs(xRec."Job No.", "Entry No.");
        if xRec."Customer Reference No." <> "Customer Reference No." then begin
            EcmRemoveJobNoFromDocs(xRec."Job No.", "Entry No.");
            EcmAddJobNoToDocs("Job No.", "Entry No.");
        end;
        // Stop KVS001.mfe
    end;

    local procedure UpdateECMDocsOnInsert(JobNoPar: Code[20]; EntrytNrPar: Integer; CustomerReferenceNoPar: Code[30]): Boolean
    var
        ECMBridgeLoc: Codeunit ECMBridge;
        [RunOnClient]
        QueryLoc: DotNet Query;
        ParameterBuilderLoc: DotNet ParameterBuilder;
        [RunOnClient]
        ECMFieldList: DotNet Array;
        [RunOnClient]
        ECMField: DotNet Field;
        ParamaterLoc: Text;
        EntryNoText: Text[30];
        ParameterLoc2: Text;
        ParameterUpdLoc: Text;
        ParameterNewLoc: Text;
        arrayCurrVorgangsNrLoc: array[1000] of Text;
        QueryCategoryLoc: Text;
        HitCountLoc: Integer;
        jLoc: Integer;
        kLoc: Integer;
        countMaxLoc: Integer;
        AnzPlanLfdNrFouncLoc: Boolean;
        UpdateOkLoc: Boolean;
        AdvancePlanningEntryLoc: Record "Advance Planning Entry";
        iLoc: Integer;
        EntyNoArrayLoc: array[1000] of Text;
        ParameterBuilderNewLoc: DotNet ParameterBuilder;
        MyFieldValueLoc: Variant;
        MyFieldNameLoc: Text;
        MyFieldTypeLoc: Text;
        SequenceNoLoc: Integer;
        ERROR001: Label 'More then one document found.';
        ERROR002: Label 'Error while updating the document.';
        ERROR003: Label 'No connection to ECMBridge';
        ERROR004: Label 'Missing parameter while calling function EcmAddGuaranteeNoToDocs';
    begin
        // Start KVS001.mfe
        ECMBridgeLoc.InitECMBridge;
        QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
        ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;
        ParameterBuilderNewLoc := ParameterBuilderNewLoc.ParameterBuilder;

        AdvancePlanningEntryLoc.Reset;
        AdvancePlanningEntryLoc.SetRange("Job No.", JobNoPar);
        AdvancePlanningEntryLoc.SetRange("Customer Reference No.", CustomerReferenceNoPar);
        if AdvancePlanningEntryLoc.FindFirst then begin
            iLoc := 0;
            repeat
                SetValuetoArray(EntyNoArrayLoc, iLoc, Format(AdvancePlanningEntryLoc."Entry No."));
            until (AdvancePlanningEntryLoc.Next = 0) or (iLoc >= 1000);
            SetValuetoArray(EntyNoArrayLoc, iLoc, Format("Entry No."));
        end else begin
            exit(true);
        end;

        ParameterBuilderLoc.Category := 'PSA/Verkauf/Vertrag';
        ParameterBuilderLoc.AddField('Projektnummer', JobNoPar, true, true, 10000, false, 'String');
        ParameterBuilderLoc.AddField('ExBelegNr', CustomerReferenceNoPar, true, true, 10100, false, 'String');
        ParamaterLoc := ParameterBuilderLoc.GetParameterString;

        QueryLoc.SetFieldValues(ParamaterLoc);
        HitCountLoc := QueryLoc.Search;
        if HitCountLoc > 0 then begin
            repeat
                QueryCategoryLoc := QueryLoc.GetValue('$Category');
                if QueryCategoryLoc = 'PSA/Verkauf/Vertrag' then begin
                    ParameterLoc2 := QueryLoc.GetIndexValues;
                    ParameterBuilderLoc.Clear;
                    countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
                    //Read field list from parameterstring 'ParameterLoc2'
                    kLoc := 0;
                    AnzPlanLfdNrFouncLoc := false;
                    foreach ECMField in ParameterBuilderLoc.Fields do begin
                        if ECMField.Name <> 'AnzahlPlanLfdNr' then begin
                            MyFieldValueLoc := ECMField.Value;
                            MyFieldNameLoc := Format(ECMField.Name);
                            MyFieldTypeLoc := Format(ECMField.DataType);
                            SequenceNoLoc := 10000 + kLoc;
                            ParameterBuilderNewLoc.AddField(MyFieldNameLoc, MyFieldValueLoc, true, true, SequenceNoLoc, false, MyFieldTypeLoc);
                            kLoc += 1;
                        end;
                    end;
                    // Add current EntryNos from array EntyNoArrayLoc
                    for jLoc := 1 to iLoc do begin
                        SequenceNoLoc := 10000 + kLoc;
                        ParameterBuilderNewLoc.AddField('AnzahlPlanLfdNr', EntyNoArrayLoc[jLoc], true, true, SequenceNoLoc, false, 'String');
                        kLoc += 1;
                    end;
                    //Get the new parameter string from the paramBuilder
                    ParameterNewLoc := ParameterBuilderNewLoc.GetParameterString;
                    //Set the expanded field list and update the document
                    if QueryLoc.SetIndexValues(ParameterNewLoc) then begin
                        UpdateOkLoc := QueryLoc.Update;
                        if not UpdateOkLoc then begin
                            Error(ERROR002);
                            exit(false);
                        end;
                    end;
                end;
            until QueryLoc.Next = false;

        end;
        // Stop KVS001.mfe
    end;

    local procedure UpdateECMDocsOnModify(JobNoPar: Code[20]; EntrytNrPar: Integer; CustomerReferenceNoPar: Code[30]): Boolean
    var
        ECMBridgeLoc: Codeunit ECMBridge;
        [RunOnClient]
        QueryLoc: DotNet Query;
        ParameterBuilderLoc: DotNet ParameterBuilder;
        [RunOnClient]
        ECMFieldList: DotNet Array;
        [RunOnClient]
        ECMField: DotNet Field;
        ParamaterLoc: Text;
        EntryNoText: Text[30];
        ParameterLoc2: Text;
        ParameterUpdLoc: Text;
        ParameterNewLoc: Text;
        arrayCurrVorgangsNrLoc: array[1000] of Text;
        QueryCategoryLoc: Text;
        HitCountLoc: Integer;
        jLoc: Integer;
        kLoc: Integer;
        countMaxLoc: Integer;
        AnzPlanLfdNrFouncLoc: Boolean;
        UpdateOkLoc: Boolean;
        AdvancePlanningEntryLoc: Record "Advance Planning Entry";
        iLoc: Integer;
        EntyNoArrayLoc: array[1000] of Text;
        ParameterBuilderNewLoc: DotNet ParameterBuilder;
        MyFieldValueLoc: Variant;
        MyFieldNameLoc: Text;
        MyFieldTypeLoc: Text;
        SequenceNoLoc: Integer;
        ERROR001: Label 'More then one document found.';
        ERROR002: Label 'Error while updating the document.';
        ERROR003: Label 'No connection to ECMBridge';
        ERROR004: Label 'Missing parameter while calling function EcmAddGuaranteeNoToDocs';
    begin
        // Start KVS001.mfe
        ECMBridgeLoc.InitECMBridge;
        QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
        ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;
        ParameterBuilderNewLoc := ParameterBuilderNewLoc.ParameterBuilder;

        AdvancePlanningEntryLoc.Reset;
        AdvancePlanningEntryLoc.SetRange("Job No.", JobNoPar);
        AdvancePlanningEntryLoc.SetRange("Customer Reference No.", CustomerReferenceNoPar);
        if AdvancePlanningEntryLoc.FindFirst then begin
            iLoc := 0;
            repeat
                SetValuetoArray(EntyNoArrayLoc, iLoc, Format(AdvancePlanningEntryLoc."Entry No."));
            until (AdvancePlanningEntryLoc.Next = 0) or (iLoc >= 1000);
            SetValuetoArray(EntyNoArrayLoc, iLoc, Format("Entry No."));
        end else begin
            exit(true);
        end;

        ParameterBuilderLoc.Category := 'PSA/Verkauf/Vertrag';
        ParameterBuilderLoc.AddField('Projektnummer', JobNoPar, true, true, 10000, false, 'String');
        ParameterBuilderLoc.AddField('ExBelegNr', CustomerReferenceNoPar, true, true, 10100, false, 'String');
        ParamaterLoc := ParameterBuilderLoc.GetParameterString;

        QueryLoc.SetFieldValues(ParamaterLoc);
        HitCountLoc := QueryLoc.Search;
        if HitCountLoc > 0 then begin
            repeat
                QueryCategoryLoc := QueryLoc.GetValue('$Category');
                if QueryCategoryLoc = 'PSA/Verkauf/Vertrag' then begin
                    ParameterLoc2 := QueryLoc.GetIndexValues;
                    ParameterBuilderLoc.Clear;
                    countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
                    //Read field list from parameterstring 'ParameterLoc2'
                    kLoc := 0;
                    AnzPlanLfdNrFouncLoc := false;
                    foreach ECMField in ParameterBuilderLoc.Fields do begin
                        if ECMField.Name <> 'AnzahlPlanLfdNr' then begin
                            MyFieldValueLoc := ECMField.Value;
                            MyFieldNameLoc := Format(ECMField.Name);
                            MyFieldTypeLoc := Format(ECMField.DataType);
                            SequenceNoLoc := 10000 + kLoc;
                            ParameterBuilderNewLoc.AddField(MyFieldNameLoc, MyFieldValueLoc, true, true, SequenceNoLoc, false, MyFieldTypeLoc);
                            kLoc += 1;
                        end;
                    end;
                    // Add current EntryNos from array EntyNoArrayLoc
                    for jLoc := 1 to iLoc do begin
                        SequenceNoLoc := 10000 + kLoc;
                        ParameterBuilderNewLoc.AddField('AnzahlPlanLfdNr', EntyNoArrayLoc[jLoc], true, true, SequenceNoLoc, false, 'String');
                        kLoc += 1;
                    end;
                    //Get the new parameter string from the paramBuilder
                    ParameterNewLoc := ParameterBuilderNewLoc.GetParameterString;
                    //Set the expanded field list and update the document
                    if QueryLoc.SetIndexValues(ParameterNewLoc) then begin
                        UpdateOkLoc := QueryLoc.Update;
                        if not UpdateOkLoc then begin
                            Error(ERROR002);
                            exit(false);
                        end;
                    end;
                end;
            until QueryLoc.Next = false;

        end;
        // Stop KVS001.mfe
    end;

    local procedure UpdateECMDocsOnDelete(JobNoPar: Code[20]; EntrytNrPar: Integer; CustomerReferenceNoPar: Code[30]): Boolean
    var
        ECMBridgeLoc: Codeunit ECMBridge;
        [RunOnClient]
        QueryLoc: DotNet Query;
        ParameterBuilderLoc: DotNet ParameterBuilder;
        [RunOnClient]
        ECMFieldList: DotNet Array;
        [RunOnClient]
        ECMField: DotNet Field;
        ParamaterLoc: Text;
        EntryNoText: Text[30];
        ParameterLoc2: Text;
        ParameterUpdLoc: Text;
        ParameterNewLoc: Text;
        arrayCurrVorgangsNrLoc: array[1000] of Text;
        QueryCategoryLoc: Text;
        HitCountLoc: Integer;
        jLoc: Integer;
        kLoc: Integer;
        countMaxLoc: Integer;
        AnzPlanLfdNrFouncLoc: Boolean;
        UpdateOkLoc: Boolean;
        AdvancePlanningEntryLoc: Record "Advance Planning Entry";
        iLoc: Integer;
        EntyNoArrayLoc: array[1000] of Text;
        ParameterBuilderNewLoc: DotNet ParameterBuilder;
        MyFieldValueLoc: Variant;
        MyFieldNameLoc: Text;
        MyFieldTypeLoc: Text;
        SequenceNoLoc: Integer;
        ERROR001: Label 'More then one document found.';
        ERROR002: Label 'Error while updating the document.';
        ERROR003: Label 'No connection to ECMBridge';
        ERROR004: Label 'Missing parameter while calling function EcmAddGuaranteeNoToDocs';
        MyFieldNamePrevLoc: Text;
        MyFieldValuePrevLoc: Variant;
    begin
        // Start KVS001.mfe
        ECMBridgeLoc.InitECMBridge;
        QueryLoc := QueryLoc.Query(ECMBridgeLoc.GetClientSession);
        ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;
        ParameterBuilderNewLoc := ParameterBuilderNewLoc.ParameterBuilder;

        AdvancePlanningEntryLoc.Reset;
        AdvancePlanningEntryLoc.SetRange("Job No.", JobNoPar);
        AdvancePlanningEntryLoc.SetRange("Customer Reference No.", CustomerReferenceNoPar);
        if AdvancePlanningEntryLoc.FindFirst then begin
            iLoc := 0;
            repeat
                if AdvancePlanningEntryLoc."Entry No." <> EntrytNrPar then begin
                    SetValuetoArray(EntyNoArrayLoc, iLoc, Format(AdvancePlanningEntryLoc."Entry No."));
                end;
            until (AdvancePlanningEntryLoc.Next = 0) or (iLoc >= 1000);
        end else begin
            exit(true);
        end;

        ParameterBuilderLoc.Category := 'PSA/Verkauf/Vertrag';
        ParameterBuilderLoc.AddField('Projektnummer', JobNoPar, true, true, 10000, false, 'String');
        //ParameterBuilderLoc.AddField('ExBelegNr', CustomerReferenceNoPar, TRUE, TRUE, 10100, FALSE, 'String');
        ParameterBuilderLoc.AddField('AnzahlPlanLfdNr', EntrytNrPar, true, true, 10200, false, 'String');
        ParamaterLoc := ParameterBuilderLoc.GetParameterString;

        QueryLoc.SetFieldValues(ParamaterLoc);
        HitCountLoc := QueryLoc.Search;
        if HitCountLoc > 0 then begin
            repeat
                QueryCategoryLoc := QueryLoc.GetValue('$Category');
                if QueryCategoryLoc = 'PSA/Verkauf/Vertrag' then begin
                    ParameterLoc2 := QueryLoc.GetIndexValues;
                    //start kvs004.kha
                    //ParameterBuilderLoc.Clear;
                    ParameterBuilderLoc := ParameterBuilderLoc.ParameterBuilder;
                    ParameterBuilderNewLoc := ParameterBuilderNewLoc.ParameterBuilder;
                    //stop kvs004.kha
                    countMaxLoc := ParameterBuilderLoc.ParseParameterString(ParameterLoc2);
                    //Read field list from parameterstring 'ParameterLoc2'
                    kLoc := 0;
                    AnzPlanLfdNrFouncLoc := false;
                    foreach ECMField in ParameterBuilderLoc.Fields do begin
                        if ECMField.Name <> 'AnzahlPlanLfdNr' then begin
                            MyFieldValueLoc := ECMField.Value;
                            MyFieldNameLoc := Format(ECMField.Name);
                            MyFieldTypeLoc := Format(ECMField.DataType);
                            //start kvs004.kha
                            if (MyFieldNameLoc <> MyFieldNamePrevLoc) or (Format(MyFieldValueLoc) <> Format(MyFieldValuePrevLoc)) then begin
                                SequenceNoLoc := 10000 + kLoc;
                                ParameterBuilderNewLoc.AddField(MyFieldNameLoc, MyFieldValueLoc, true, true, SequenceNoLoc, false, MyFieldTypeLoc);
                                kLoc += 1;
                            end;
                            //stop kvs004.kha
                        end;
                    end;
                    // Add current EntryNos from array EntyNoArrayLoc
                    for jLoc := 1 to iLoc do begin
                        SequenceNoLoc := 10000 + kLoc;
                        ParameterBuilderNewLoc.AddField('AnzahlPlanLfdNr', EntyNoArrayLoc[jLoc], true, true, SequenceNoLoc, false, 'String');
                        kLoc += 1;
                    end;
                    //Get the new parameter string from the paramBuilder
                    ParameterNewLoc := ParameterBuilderNewLoc.GetParameterString;
                    //Set the expanded field list and update the document
                    if QueryLoc.SetIndexValues(ParameterNewLoc) then begin
                        UpdateOkLoc := QueryLoc.Update;
                        if not UpdateOkLoc then begin
                            Error(ERROR002);
                            exit(false);
                        end;
                    end;
                end;
            until QueryLoc.Next = false;

        end;
        // Stop KVS001.mfe
    end;

    local procedure _KVSF_()
    begin
    end;

    [Scope('Internal')]
    procedure FromAdvancePlanningEntryToAdvancePlanningEntry(FromAdvancePlanningEntry: Record "Advance Planning Entry"; WithValidation: Boolean)
    begin
        // START KVS003.stw
        if WithValidation then begin
            Validate("Job No.", FromAdvancePlanningEntry."Job No.");
            Validate("Work Package Code", FromAdvancePlanningEntry."Work Package Code");
            Validate("Phase Code", FromAdvancePlanningEntry."Phase Code");
            Validate("Task Code", FromAdvancePlanningEntry."Task Code");
            Validate("Step Code", FromAdvancePlanningEntry."Step Code");
        end else begin
            "Job No." := FromAdvancePlanningEntry."Job No.";
            "Work Package Code" := FromAdvancePlanningEntry."Work Package Code";
            "Phase Code" := FromAdvancePlanningEntry."Phase Code";
            "Task Code" := FromAdvancePlanningEntry."Task Code";
            "Step Code" := FromAdvancePlanningEntry."Step Code";
        end;
        // STOP KVS003.stw
    end;
}

