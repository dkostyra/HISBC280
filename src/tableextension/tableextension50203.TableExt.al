tableextension 50203 HIStableextension50203 extends "KVSPSA Job Budget Line"
{
    // #1..128
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     50           New Function CalcStockLiability
    //                         51           New Field Effort Type Code, New Key "Actual Total Price (LCY)"
    //                         54           New Fields For Addition
    //                         55           No Automatic Creation of Sales Budget
    //                         61           SplitLineByAmount - New Function
    //                         96           New Field 50615 Commitment w. OH (LCY)
    //                         102          Setup "Posting in Quote per Job"
    //                         112          Job Specific Addition Rates
    //                         153          Extend Status with Lost
    //                                      Skip Added Tables
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         957          Indirect Cost % for Calculation
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-10-13  DAKO    KT1296       New Field "HISCustomer Reference"
    // 002 HIS135  2020-10-16  DAKO    HIS135       New Fields
    //                                               - Ship-to Vendor No.
    //                                               - Ship-to Vendor Address
    //                                               - Ship-to Customer No.
    //                                               - Ship-to Customer Address
    //                                              New Key Job No.,Job Budget Name,Version No.,Transfer to Purchase,Purchase By Vendor,Ship-to Vendor No.,Ship-to Vendor Address,Ship-to Customer No.,Ship-to Customer Address
    // 003 HIS146  2020-10-28  DAKO    HIS146       New Field "Ship-to Job Address" also added to Key of 002
    //                                              On New Record Validate Ship-to Job Address = TRUE
    // 004 HIS150  2020-11-13  DAKO    HIS150       New Field "Vendor Item No. (FlowField)
    // 005 HIS171  2021-01-12  DAKO    HIS171       "Vendor Item No" changed to normal Field, transfer from Item to Budget Line on Validate Item
    // 006 HIS217  2021-03-02  DAKO    200043639    New Field "Expected Rcpt. Date"
    // 007 HIS259  2021-05-17  DAKO    200044608    New Fields "Causer of Demand", "Causer of Demand Name"
    // 008 HIS301  2021-08-31  DAKO    200053730    New Fields "EPlan Import", "Budget Calculation"
    // 009 HIS     2023-09-06  DAKO                 New Field "Supplement Number"
    // 010 HIS     2023-12-12  DAKO                 New Field "Purch. Order No."
    fields
    {

        //Unsupported feature: Property Modification (CalcFormula) on ""Usage Qty. (Base)"(Field 35)".



        //Unsupported feature: Code Modification on ""No."(Field 6).OnValidate".

        //trigger "(Field 6)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA191.stw
        if (CurrFieldNo = FieldNo("No.")) and (xRec."No." <> '') then begin
          ChangeTypeNoLoc.SetNewTypeNo(Type,"No.");  //new type and new No.
        #4..105
              Description := ItemLoc.Description;
              "Description 2" := ItemLoc."Description 2";
              "Work Type Code" := PSPLine."Work Type Code";

              ItemLoc.TestField("Purch. Unit of Measure");
              ItemLoc.TestField("Sales Unit of Measure");
              Validate("Unit of Measure Code",ItemLoc."Purch. Unit of Measure");
              Validate("Invoicing Unit of Measure Code",ItemLoc."Sales Unit of Measure");

              "Purchase By Vendor" := ItemLoc."Vendor No.";
              FindUnitCost(FieldNo("No."));
              SalesPriceCalcMgt.PSAFindJobBudgetLineDisc(Rec);
              FindUnitPrice(FieldNo("No."));
              GetDefaultFactor;
        #120..175
        // Start psa197.dde
        CheckWorkPackage;
        // Stop psa197.dde
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..108
              // HIS171.DAKO++
              "Vendor Item No." := ItemLoc."Vendor Item No.";
              // HIS171.DAKO--
        #110..116
              // START KVS001.stw
              UpdUnitCost;
              // STOP KVS001.stw
        #117..178
        */
        //end;


        //Unsupported feature: Code Modification on "Requisition(Field 71).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Requisition and (Type <> Type::Item) then
          Error(C_PSA006);
        // START PSA191.stw
        GetJob;
        // STOP PSA191.stw
        if (Job.Status = Job.Status::Completed) and Requisition then
          Error(C_PSA028);
        // STOP PSA191stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5

        // START KVS001.stw
        // IF (Job.Status = Job.Status::Completed) AND Requisition THEN
        if (Job.Status in [Job.Status::Completed,Job.Status::Lost]) and Requisition then
        // STOP KVS001.stw
          Error(C_PSA028);
        // STOP PSA191stw
        */
        //end;


        //Unsupported feature: Code Modification on ""Invoicing Qty. %"(Field 180).OnValidate".

        //trigger  %"(Field 180)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not (Type in [Type::Resource,Type::"Group (Resource)"]) then
          Error(C_PSA041,FieldCaption("Invoicing Qty. %"));
        if "Invoicing Type" <> "Invoicing Type"::"on Cost" then
          Error(C_PSA040,FieldCaption("Invoicing Qty. %"),FieldCaption("Invoicing Type"));

        //IF "Invoicing Qty. %" = 0 THEN BEGIN
        if "Invoicing Qty. %" <> xRec."Invoicing Qty. %" then begin
          // START PSA191.stw
          DeleteBudgetEntries(true);

          if "Invoicing Qty. %" > 0 then begin
            CreateSalesBudgetEntries;
          end;
          // STOP PSA191.stw
        end;

        //ChangeDeductionInLedgerEntries;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
        // START KVS001.stw
        // IF "Invoicing Qty. %" <> xRec."Invoicing Qty. %" THEN BEGIN
        //  // START PSA191.stw
        //  DeleteBudgetEntries(TRUE);
        //
        //  IF "Invoicing Qty. %" > 0 THEN BEGIN
        //    CreateSalesBudgetEntries;
        //  END;
        //  // STOP PSA191.stw
        // END;
        // STOP KVS001.stw

        //ChangeDeductionInLedgerEntries;
        */
        //end;
        field(50000; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = ToBeClassified;
            Description = 'HIS126.DAKO';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rJob: Record Job;
                rCustRef: Record "HISCustomer Reference";
                fCustRef: Page "HISCustomer References";
            begin
                // HIS126.DAKO++
                rJob.Get("Job No.");
                FilterGroup(2);
                rCustRef.SetRange("Job No.", rJob."No.");
                FilterGroup(0);
                rCustRef.SetRange(Treated, false);
                fCustRef.LookupMode := true;
                fCustRef.SetTableView(rCustRef);
                if fCustRef.RunModal = ACTION::LookupOK then begin
                    fCustRef.GetRecord(rCustRef);
                    "HISCustomer Reference" := rCustRef."Customer Reference No.";
                end;
                // HIS126.DAKO--
            end;
        }
        field(50001; "HISShip-to Vendor No."; Code[20])
        {
            Caption = 'Ship-to Vendor No.';
            DataClassification = ToBeClassified;
            Description = 'HIS135.DAKO';
            TableRelation = Vendor."No.";

            trigger OnValidate()
            begin
                // HIS135.dako++
                "HISShip-to Job Address" := false;
                "HISShip-to Customer No." := '';
                "HISShip-to Customer Address" := '';
                if "HISShip-to Vendor No." = '' then
                    "HISShip-to Vendor Address" := '';
                // HIS135.dako--
            end;
        }
        field(50002; "HISShip-to Vendor Address"; Code[10])
        {
            Caption = 'Ship-to Vendor Address';
            DataClassification = ToBeClassified;
            Description = 'HIS135.DAKO';
            TableRelation = "Order Address".Code WHERE("Vendor No." = FIELD("HISShip-to Vendor No."));
        }
        field(50003; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = ToBeClassified;
            Description = 'HIS135.DAKO';
            TableRelation = Customer."No.";

            trigger OnValidate()
            begin
                // HIS135.dako++
                "HISShip-to Job Address" := false;
                "HISShip-to Vendor No." := '';
                "HISShip-to Vendor Address" := '';
                if "HISShip-to Customer No." = '' then
                    "HISShip-to Customer Address" := '';
                // HIS135.dako--
            end;
        }
        field(50004; "HISShip-to Customer Address"; Code[10])
        {
            Caption = 'Ship-to Customer Address';
            DataClassification = ToBeClassified;
            Description = 'HIS135.DAKO';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("HISShip-to Customer No."));

            trigger OnValidate()
            begin
                "HISShip-to Job Address" := false;
            end;
        }
        field(50005; "HISShip-to Job Address"; Boolean)
        {
            Caption = 'Ship-to Job Address';
            DataClassification = ToBeClassified;
            Description = 'HIS146.DAKO';

            trigger OnValidate()
            var
                lrJob: Record Job;
            begin
                if "HISShip-to Job Address" then begin
                    lrJob.Get("Job No.");
                    "HISShip-to Customer No." := lrJob."Sell-to Customer No.";
                    if lrJob."Ship-to Code" <> '' then
                        "HISShip-to Customer Address" := lrJob."Ship-to Code"
                    else
                        "HISShip-to Customer Address" := '';
                    "HISShip-to Vendor No." := '';
                    "HISShip-to Vendor Address" := '';
                end else begin
                    "HISShip-to Customer No." := '';
                    "HISShip-to Customer Address" := '';
                end;
            end;
        }
        field(50010; "HISVendor Item No."; Text[30])
        {
            Caption = 'Vendor Item No.';
            DataClassification = ToBeClassified;
            Description = 'HIS150.DAKO';
        }
        field(50011; "HISPurchase By Vendor Name"; Text[100])
        {
            CalcFormula = Lookup(Vendor.Name WHERE("No." = FIELD("Purchase By Vendor")));
            Caption = 'Purchase By Vendor';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50020; "HISExpected Rcpt. Date"; Date)
        {
            Caption = 'Excpected Rcpt. Date';
            DataClassification = ToBeClassified;
            Description = 'HIS217.DAKO';
        }
        field(50021; "HISPromised Delivery Date"; Date)
        {
            CalcFormula = Max("Purchase Line"."Promised Receipt Date" WHERE("Job No." = FIELD("Job No."),
                                                                             "KVSPSATo-Do No." = FIELD("To-Do No.")));
            Caption = 'Promised Del. Date (latest)';
            Description = 'HIS288.DAKO';
            FieldClass = FlowField;
        }
        field(50022; "HISDate Shipped"; Date)
        {
            CalcFormula = Max("Purch. Rcpt. Line"."Posting Date" WHERE("Job No." = FIELD("Job No."),
                                                                        "KVSPSATo-Do No." = FIELD("To-Do No.")));
            Caption = 'Date Shipped';
            Description = 'HIS288.DAKO';
            FieldClass = FlowField;
        }
        field(50030; "HISCauser of Demand"; Code[50])
        {
            Caption = 'Causer of Demand Code';
            DataClassification = EndUserIdentifiableInformation;
            Description = 'HIS259.DAKO';
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(50031; "HISCauser of Demand Name"; Text[80])
        {
            CalcFormula = Lookup(User."Full Name" WHERE("User Name" = FIELD("HISCauser of Demand")));
            Caption = 'Causer of Demand Name';
            Description = 'HIS259.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50032; "HISPurch. Order No."; Code[20])
        {
            CalcFormula = Lookup("Purchase Line"."Document No." WHERE("Document Type" = CONST(Order),
                                                                       Type = CONST(Item),
                                                                       "No." = FIELD("No."),
                                                                       "Location Code" = FIELD("Location Code"),
                                                                       "Variant Code" = FIELD("Variant Code")));
            Caption = 'Purch. Order No.';
            Description = 'HIS.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50040; "HISEPlan Import"; Boolean)
        {
            Caption = 'EPlan Import';
            Description = 'HIS301.DAKO';
        }
        field(50050; "HISBudget Calculation"; Boolean)
        {
            Caption = 'Budget Calculation';
            DataClassification = CustomerContent;
            Description = 'HIS301.DAKO';
        }
        field(50051; "HISSupplement Number"; Code[20])
        {
            Caption = 'Supplement Number';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
            TableRelation = "HISSupplement Number".Code;
        }
        field(50100; "HISCalc. Unit Cost"; Decimal)
        {
            BlankZero = true;
            Caption = 'Calc. Unit Cost';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';

            trigger OnValidate()
            begin
                "HISCalc. Cost Amount" := "HISCalc. Unit Cost" * "HISCalc. Quantity";
            end;
        }
        field(50101; "HISCalc. Quantity"; Decimal)
        {
            BlankZero = true;
            Caption = 'Calc. Quantity';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';

            trigger OnValidate()
            begin
                "HISCalc. Cost Amount" := "HISCalc. Unit Cost" * "HISCalc. Quantity";
            end;
        }
        field(50102; "HISCalc. Cost Amount"; Decimal)
        {
            BlankZero = true;
            Caption = 'Calc. Cost Amount';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            Editable = false;
        }
        field(50500; "HISBudgetOverheadLevel 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISOverhead Level 1 (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                     "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                     "Version No." = FIELD("Version No."),
                                                                                     "PSP Line No." = FIELD("PSP Line No."),
                                                                                     "Line No." = FIELD("Line No."),
                                                                                     "Sales Budget" = CONST(false)));
            Caption = 'Budget Overhead Level 1 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50501; "HISBudgetOverheadLevel 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISOverhead Level 2 (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                     "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                     "Version No." = FIELD("Version No."),
                                                                                     "PSP Line No." = FIELD("PSP Line No."),
                                                                                     "Line No." = FIELD("Line No."),
                                                                                     "Sales Budget" = CONST(false)));
            Caption = 'Budget Overhead Level 2 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50502; "HISBudget Administr. Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISAdministrationOverhead(LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                            "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                            "Version No." = FIELD("Version No."),
                                                                                            "PSP Line No." = FIELD("PSP Line No."),
                                                                                            "Line No." = FIELD("Line No."),
                                                                                            "Sales Budget" = CONST(false)));
            Caption = 'Budget Administration Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50503; "HISBudget Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISSales Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                   "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                   "Version No." = FIELD("Version No."),
                                                                                   "PSP Line No." = FIELD("PSP Line No."),
                                                                                   "Line No." = FIELD("Line No."),
                                                                                   "Sales Budget" = CONST(false)));
            Caption = 'Budget Sales Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50504; "HISBudget Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISRisk Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                  "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                  "Version No." = FIELD("Version No."),
                                                                                  "PSP Line No." = FIELD("PSP Line No."),
                                                                                  "Line No." = FIELD("Line No."),
                                                                                  "Sales Budget" = CONST(false)));
            Caption = 'Budget Risk Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50505; "HISBudgetInterestOverhead(LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISInterest Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                      "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                      "Version No." = FIELD("Version No."),
                                                                                      "PSP Line No." = FIELD("PSP Line No."),
                                                                                      "Line No." = FIELD("Line No."),
                                                                                      "Sales Budget" = CONST(false)));
            Caption = 'Budget Interest Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50509; "HISBudgetTotalCost w Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("KVSPSA Job Budget Entry"."HISTotalCostwithOverhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                             "Job Budget Name" = FIELD("Job Budget Name"),
                                                                                             "Version No." = FIELD("Version No."),
                                                                                             "PSP Line No." = FIELD("PSP Line No."),
                                                                                             "Line No." = FIELD("Line No."),
                                                                                             "Sales Budget" = CONST(false)));
            Caption = 'Budget Total Cost including Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50510; "HISUsg. Overhead Level 1 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Job Ledger Entry"."HISOverhead Level 1 (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                 "Entry Type" = CONST(Usage),
                                                                                 "Posting Date" = FIELD("Date Filter"),
                                                                                 "KVSPSAWork Package Code" = FIELD("Work Package Code"),
                                                                                 "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                 "KVSPSATask Code" = FIELD("Task Code"),
                                                                                 "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                 "KVSPSABudget Line No." = FIELD("Line No."),
                                                                                 "Gen. Prod. Posting Group" = FILTER(<> 'AUSLOESE')));
            Caption = 'Usage Overhead Level 1 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50511; "HISUsg. Overhead Level 2 (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Job Ledger Entry"."HISOverhead Level 2 (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                 "Entry Type" = CONST(Usage),
                                                                                 "Posting Date" = FIELD("Date Filter"),
                                                                                 "KVSPSAWork Package Code" = FIELD("Work Package Code"),
                                                                                 "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                 "KVSPSATask Code" = FIELD("Task Code"),
                                                                                 "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                 "KVSPSABudget Line No." = FIELD("Line No."),
                                                                                 "Gen. Prod. Posting Group" = FILTER(<> 'AUSLOESE')));
            Caption = 'Usage Overhead Level 2 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50512; "HISUsgAdministration Oh (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Job Ledger Entry"."HISAdministrationOverhead(LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                        "Entry Type" = CONST(Usage),
                                                                                        "Posting Date" = FIELD("Date Filter"),
                                                                                        "KVSPSAWork Package Code" = FIELD("Work Package Code"),
                                                                                        "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                        "KVSPSATask Code" = FIELD("Task Code"),
                                                                                        "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                        "KVSPSABudget Line No." = FIELD("Line No."),
                                                                                        "Gen. Prod. Posting Group" = FILTER(<> 'AUSLOESE')));
            Caption = 'Usage Administration Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50513; "HISUsg. Sales Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Job Ledger Entry"."HISSales Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                               "Entry Type" = CONST(Usage),
                                                                               "Posting Date" = FIELD("Date Filter"),
                                                                               "KVSPSAWork Package Code" = FIELD("Work Package Code"),
                                                                               "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                               "KVSPSATask Code" = FIELD("Task Code"),
                                                                               "KVSPSAStep Code" = FIELD("Step Code"),
                                                                               "KVSPSABudget Line No." = FIELD("Line No."),
                                                                               "Gen. Prod. Posting Group" = FILTER(<> 'AUSLOESE')));
            Caption = 'Usage Sales Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50514; "HISUsg. Risk Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Job Ledger Entry"."HISRisk Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                              "Entry Type" = CONST(Usage),
                                                                              "Posting Date" = FIELD("Date Filter"),
                                                                              "KVSPSAWork Package Code" = FIELD("Work Package Code"),
                                                                              "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                              "KVSPSATask Code" = FIELD("Task Code"),
                                                                              "KVSPSAStep Code" = FIELD("Step Code"),
                                                                              "KVSPSABudget Line No." = FIELD("Line No."),
                                                                              "Gen. Prod. Posting Group" = FILTER(<> 'AUSLOESE')));
            Caption = 'Usage Risk Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50515; "HISUsgInterest Overhead (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Job Ledger Entry"."HISInterest Overhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                  "Entry Type" = CONST(Usage),
                                                                                  "Posting Date" = FIELD("Date Filter"),
                                                                                  "KVSPSAWork Package Code" = FIELD("Work Package Code"),
                                                                                  "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                  "KVSPSATask Code" = FIELD("Task Code"),
                                                                                  "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                  "KVSPSABudget Line No." = FIELD("Line No."),
                                                                                  "Gen. Prod. Posting Group" = FILTER(<> 'AUSLOESE')));
            Caption = 'Usage Interest Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50519; "HISUsgTotalCost with Oh. (LCY)"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            BlankZero = true;
            CalcFormula = Sum("Job Ledger Entry"."HISTotalCostwithOverhead (LCY)" WHERE("Job No." = FIELD("Job No."),
                                                                                         "Entry Type" = CONST(Usage),
                                                                                         "Posting Date" = FIELD("Date Filter"),
                                                                                         "KVSPSAWork Package Code" = FIELD("Work Package Code"),
                                                                                         "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                         "KVSPSATask Code" = FIELD("Task Code"),
                                                                                         "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                         "KVSPSABudget Line No." = FIELD("Line No."),
                                                                                         "Gen. Prod. Posting Group" = FILTER(<> 'AUSLOESE')));
            Caption = 'Usage Total Cost including Overhead (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "HISEffort Type";
        }
        field(50615; "HISCommitment w OH Lvl 1 (LCY)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("Purchase Line"."HISOutstAmt w. OH Lvl 1 (LCY)" WHERE("Document Type" = CONST(Order),
                                                                                     "Job No." = FIELD("Job No."),
                                                                                     "KVSPSAWork Package Code" = FIELD("Work Package Code"),
                                                                                     "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                     "KVSPSATask Code" = FIELD("Task Code"),
                                                                                     "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                     "KVSPSABudget Line No." = FIELD("Line No.")));
            Caption = 'Commitment with Overhead Level 1 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50616; "HISCommitment w OH Lvl 2 (LCY)"; Decimal)
        {
            BlankZero = true;
            CalcFormula = Sum("Purchase Line"."HISOutstAmt w. OH Lvl 2 (LCY)" WHERE("Document Type" = CONST(Order),
                                                                                     "Job No." = FIELD("Job No."),
                                                                                     "KVSPSAWork Package Code" = FIELD("Work Package Code"),
                                                                                     "KVSPSAPhase Code" = FIELD("Phase Code"),
                                                                                     "KVSPSATask Code" = FIELD("Task Code"),
                                                                                     "KVSPSAStep Code" = FIELD("Step Code"),
                                                                                     "KVSPSABudget Line No." = FIELD("Line No.")));
            Caption = 'Commitment with Overhead Level 2 (LCY)';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSA Job Budget Line"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
    // keys
    // {
    //     key(Key1; "Job No.", "Job Budget Name", "Version No.", "Transfer to Purchase", "Purchase By Vendor", "HISShip-to Job Address", "HISShip-to Vendor No.", "HISShip-to Vendor Address", "HISShip-to Customer No.", "HISShip-to Customer Address")
    //     {
    //     }
    //     key(Key2; "Job No.", "HISEffort Type Code", Active)
    //     {
    //     }
    // }


    //Unsupported feature: Code Modification on "UpdateJobTeam(PROCEDURE 5025933)".

    //procedure UpdateJobTeam();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // START PSA191.stw
    if JobTeamSetupLoc.Get("Job No.","No.") then begin
      exit;
    #4..7
    JobTeamSetupLoc.Validate("Resource No.","No.");
    JobTeamSetupLoc.Insert(true);
    // STOP PSA191.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    // START KVS001.stw
    if SkipAddedTablesCorrect then begin
      exit;
    end;
    // STOP KVS001.stw
    #1..10
    */
    //end;


    //Unsupported feature: Code Modification on "UpdUnitCost(PROCEDURE 5025886)".

    //procedure UpdUnitCost();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // start psa82.ms
    if (Type = Type::Item) and ("No." <> '') then begin
      ItemLoc.Get("No.");
      if ItemLoc."Costing Method" = ItemLoc."Costing Method"::Standard then begin
        if SKULoc.Get("Location Code","No.") then
          Validate("Unit Cost (LCY)",SKULoc."Unit Cost" * "Qty. per Unit of Measure")
        else
          Validate("Unit Cost (LCY)",ItemLoc."Unit Cost" * "Qty. per Unit of Measure");
        exit;
      end;
    end;
    Validate("Unit Cost (LCY)","Direct Unit Cost (LCY)");
    // stop psa82.ms
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
      // START KVS001
      Validate("Unit Cost (LCY)",
        AdditionMgt.CalculateUnitCostFromDirectCostWithAddition(
          "Direct Unit Cost (LCY)",ItemLoc."Indirect Cost %","Job No.",ExtPSAJobBudgetLine.GetGenProdPostingGrp(Rec),"Starting Date"));
      exit;
      // STOP KVS001
    #4..11
    // START KVS001.stw
    // Case Item is handled earlier
    // VALIDATE("Unit Cost (LCY)", "Direct Unit Cost (LCY)");
    Validate("Unit Cost (LCY)",
      AdditionMgt.CalculateUnitCostFromDirectCostWithAddition(
        "Direct Unit Cost (LCY)",0,"Job No.",ExtPSAJobBudgetLine.GetGenProdPostingGrp(Rec),"Starting Date"));
    // STOP KVS001.stw
    // stop psa82.ms
    */
    //end;


    //Unsupported feature: Code Modification on "UpdateItemPurchQTYPrice(PROCEDURE 5025889)".

    //procedure UpdateItemPurchQTYPrice();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // start psa116.mr
    //IF (Type = Type::Item) THEN BEGIN
    if (Type = Type::Item) or (Type = Type::Resource) then begin
    // stop psa116.mr
      FindUnitCost(FieldNo(Quantity));
      Modify;
      if "Unit Cost (LCY)" <> xRec."Unit Cost (LCY)" then
        UpdateJobBudgetEntry;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5
      // START KVS001.stw
      UpdUnitCost;
      // STOP KVS001.stw
    #6..9
    */
    //end;

    local procedure _KVSF_()
    begin
    end;

    procedure SetSkipAddedTablesCorrect(SkipAddedTablesCorrectPar: Boolean)
    begin
        // START KVS001.stw
        SkipAddedTablesCorrect := SkipAddedTablesCorrectPar;
        // STOP KVS001.stw
    end;

    var
        _KVSV_: Boolean;
        AdditionMgt: Codeunit "HISAddition Mgt.";
        ExtPSAJobBudgetLine: Codeunit "HISExt. PSA Job Budget Line";
        SkipAddedTablesCorrect: Boolean;
}

