tableextension 50014 HIStableextension50014 extends "Purchase Line"
{
    // #1..302
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-05  stw     51           New Field "Outst. Amt. w. OH (LCY)"
    //                         96           New Field Outst. Amt. W. OH Lvl 2 (LCY)
    //                         112          Job Specific Addition Rates (some fields non editable)
    //                         153          Extend Job No. Tablerelation,
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         682          New Field "Actual Quantity"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS012  2019-10-04  DAKO                 New Field 50001 "Order Line Relationship" (FlowField - Integer)
    //                                              New Field 50002 "Invoice Line Relationship (FlowField - Integer)
    // 002 HIS026  2019-11-14  DAKO    946          Field Job Purchase w. Inventory editable TRUE - Deactivated
    // 003 HIS146  2020-10-29  DAKO    HIS146       New Field "HISCustomer Reference"
    // 004 HIS180  2021-01-18  DAKO    200042731    BudgetLine Starting date as Expected rcpt. Date
    // 005 HIS216  2021-02-26  DAKO    200046442    Fieldlength of "Vendor Item No." and "IC Reference No." = 30
    // 006 HIS226  2021-03-09  DAKO    HIS226       New FlowField "Purch. Account"
    // 007 HIS259  2021-05-17  DAKO    200044608    New Fields "Causer of Demand", "Causer of Demand Name"
    // 008 HIS317  2021-09-02  DAKO    200053195    New Fields "Guarantee Statement No.", "Guarantee Statement Status"
    // 009 HIS375  2022-01-12  DAKO    HIS375       TestStatusOpen - test Finish Entry, too
    // 010 HIS399  2022-02-23  DAKO   200067400     New Field "Receipt not later than"
    // 011 HIS     2023-05-24  DAKO                 Keep Job Info when No. changes of Type G/L Acc
    fields
    {

        //Unsupported feature: Property Modification (MinValue) on ""Line Discount %"(Field 27)".

        modify("Unit Price (LCY)")
        {
            Description = 'KVS Editable No';

            //Unsupported feature: Property Insertion (Editable) on ""Unit Price (LCY)"(Field 31)".

        }
        // ToDo : Job Status enum
        // modify("Job No.")
        // {
        //     TableRelation = Job."No." WHERE(Blocked = FILTER(" " | Times),
        //                                      Status = FILTER(<> Completed & <> Lost));
        //     Description = 'KVS Extend Table Relation';
        // }
        modify("Indirect Cost %")
        {
            Description = 'KVS Editable No';

            //Unsupported feature: Property Insertion (Editable) on ""Indirect Cost %"(Field 54)".

        }

        //Unsupported feature: Property Modification (Data type) on ""Vendor Item No."(Field 70)".



        //Unsupported feature: Code Modification on ""No."(Field 6).OnValidate".

        //trigger "(Field 6)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GetPurchSetup;

        "No." := FindOrCreateRecordByNo("No.");
        #4..67
        // stop az12.mz

        // start psa45.mr + psa117.mr //to be checked xRec and Rec
        if xRec."No." = Rec."No." then begin
          "Job No." := TempPurchLine."Job No.";
          "Work Package Code" := TempPurchLine."Work Package Code";
          //"Invoicing Type" := TempPurchLine."Invoicing Type";
        #75..205
          UpdateJobPrices;
          UpdateDimensionsFromJobTask;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..70
        // HIS.DAKO++
        //IF xRec."No." = Rec."No." THEN BEGIN
        if (xRec."No." = Rec."No.") or (Rec.Type = Rec.Type::"G/L Account")  then begin
        // HIS.DAKO--
        #72..208
        */
        //end;


        //Unsupported feature: Code Modification on ""Requested Receipt Date"(Field 5790).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // Start KFW30.MS
        CalculateCurrFieldNo(currFieldNoLoc);
        // Stop KFW30.MS
        #4..15
            FieldCaption("Requested Receipt Date"),
            FieldCaption("Promised Receipt Date"));

        if "Requested Receipt Date" <> 0D then
          Validate("Order Date",
            CalendarMgmt.CalcDateBOC2(AdjustDateFormula("Lead Time Calculation"),"Requested Receipt Date",
              CalChange."Source Type"::Vendor,"Buy-from Vendor No.",'',
              CalChange."Source Type"::Location,"Location Code",'',true))
        else
          if "Requested Receipt Date" <> xRec."Requested Receipt Date" then
            GetUpdateBasicDates;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..18
        if "Requested Receipt Date" <> 0D then begin
        #20..22
              CalChange."Source Type"::Location,"Location Code",'',true));
          // HIS399.DAKO++
          Validate("Receipt not later than","Requested Receipt Date");
          // HIS399.DAKO--
        end else
          if "Requested Receipt Date" <> xRec."Requested Receipt Date" then
            GetUpdateBasicDates;
        */
        //end;


        //Unsupported feature: Code Modification on ""Planned Receipt Date"(Field 5794).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // Start KFW30.MS
        CalculateCurrFieldNo(currFieldNoLoc);
        // Stop KFW30.MS

        TestStatusOpen;
        if "Promised Receipt Date" <> 0D then begin
          if "Planned Receipt Date" <> 0D then
            "Expected Receipt Date" :=
        #9..28
          // CheckDateConflict.PurchLineCheck(Rec,CurrFieldNo <> 0);
          CheckDateConflict.PurchLineCheck(Rec,currFieldNoLoc <> 0);
          // Stop KFW30.MS
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
        // HIS.DAKO++
        if CurrFieldNo <> 5791 then
        // HIS.DAKO--
          TestStatusOpen;
        #6..31
        */
        //end;


        //Unsupported feature: Code Modification on ""Budget Line No."(Field 5025864).OnValidate".

        //trigger "(Field 5025864)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // start psa31.ms
        if "Budget Line No." <> 0 then begin
          if not FindPSPAndBudgetLine.TestConnectedBudget(
        #4..10
            ErrorText)
          then
            Error(ErrorText);
        // start psa58.mr
          if (Type = Type::Resource) and
             ("Work Type Code" <> PSAJobBudgLine."Work Type Code")
        #17..52
            PurchLineJobSplitLine.Modify;
          until PurchLineJobSplitLine.Next = 0;
        // stop psa81.ms
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..13
           // HIS180.DAKO++
           Validate("Expected Receipt Date",PSAJobBudgLine."Starting Date");
           // HIS180.DAKO--
        #14..55
        */
        //end;
        field(50000; "HISActual Quantity"; Decimal)
        {
            Caption = 'Actual Quantity';
            DataClassification = CustomerContent;
            DecimalPlaces = 0 : 5;
            Description = 'KVS001.stw';

            trigger OnValidate()
            var
                Text039: label 'cannot be more than %1.';
            begin
                // START KVS001.stw
                if "HISActual Quantity" > xRec."HISActual Quantity" then begin
                    Error('%1 ' + StrSubstNo(Text039, xRec."HISActual Quantity"), FieldCaption("HISActual Quantity"));
                end;
                // STOP KVS001.stw
            end;
        }
        field(50001; "HISOrder Line Relationship"; Integer)
        {
            CalcFormula = Count("CDC Purchase Line Relationship" WHERE("Related Document Type" = FIELD("Document Type"),
                                                                        "Related Document No." = FIELD("Document No."),
                                                                        "Related Line No." = FIELD("Line No.")));
            Caption = 'Related Document Lines';
            Description = 'HIS012.DAKO';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "CDC Purchase Line Relationship" WHERE("Related Document Type" = FIELD("Document Type"),
                                                                    "Related Document No." = FIELD("Document No."),
                                                                    "Related Line No." = FIELD("Line No."));
        }
        field(50002; "HISInvoice Line Relationship"; Integer)
        {
            CalcFormula = Count("CDC Purchase Line Relationship" WHERE("Document Type" = FIELD("Document Type"),
                                                                        "Document No." = FIELD("Document No."),
                                                                        "Document Line No." = FIELD("Line No.")));
            Caption = 'Related Document Lines';
            Description = 'HIS012.DAKO';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "CDC Purchase Line Relationship" WHERE("Document Type" = FIELD("Document Type"),
                                                                    "Document No." = FIELD("Document No."),
                                                                    "Document Line No." = FIELD("Line No."));
        }
        field(50005; "HISPurch. Account"; Code[20])
        {
            CalcFormula = Lookup("General Posting Setup"."Purch. Account" WHERE("Gen. Bus. Posting Group" = FIELD("Gen. Bus. Posting Group"),
                                                                                 "Gen. Prod. Posting Group" = FIELD("Gen. Prod. Posting Group")));
            Caption = 'Purch. Account';
            Description = 'HIS226.DAKO';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50006; "HISNo. 2"; Code[20])
        {
            Caption = 'No. 2';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = Item."No. 2";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            var
                rItem: Record Item;
            begin
                if "HISNo. 2" <> '' then begin
                    rItem.SetRange("No. 2", "HISNo. 2");
                    if rItem.FindFirst then
                        Validate("No.", rItem."No.");
                end;
            end;
        }
        field(50020; "HISGuarantee Statement No."; Code[20])
        {
            Caption = 'Guarantee Statement No.';
            DataClassification = ToBeClassified;
            Description = 'HIS317.DAKO';
            TableRelation = "HISGuarantee Statement"."No." WHERE(Type = CONST(Vendor),
                                                               "Cust. Vend. No." = FIELD("Buy-from Vendor No."),
                                                               "Job No." = FIELD("Job No."),
                                                               "Order No." = FIELD("Document No."));
        }
        field(50021; "HISGuarantee Statement Status"; Option)
        {
            CalcFormula = Lookup("HISGuarantee Statement".Status WHERE("No." = FIELD("HISGuarantee Statement No.")));
            Caption = 'Guarantee Statement Status';
            Description = 'HIS317.DAKO';
            Editable = false;
            FieldClass = FlowField;
            OptionCaption = ' ,not yet applied,requested,in the house (charged),Sent via courier,at the customer (charged),reclaimed,returned (discharged)';
            OptionMembers = " ","not yet applied",requested,"in the house (charged)","Sent via courier","at the customer (charged)",reclaimed,"returned (discharged)";
        }
        field(50030; "HISCauser of Demand"; Code[50])
        {
            Caption = 'Causer of Demand Code';
            DataClassification = EndUserIdentifiableInformation;
            Description = 'HIS259.DAKO';
            TableRelation = "User Setup";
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
                rJob.Get("Job No.");
                rCustRef.FilterGroup(2);
                rCustRef.SetRange("Job No.", "Job No.");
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
        }
        field(50600; "HISOutstAmt w. OH Lvl 1 (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 1';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(50601; "HISOutstAmt w. OH Lvl 2 (LCY)"; Decimal)
        {
            AutoFormatType = 1;
            Caption = 'Outstanding Amount (LCY) excl. VAT With Overhead Level 2';
            DataClassification = CustomerContent;
            Editable = false;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("Purchase Line"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }


    //Unsupported feature: Code Modification on "UpdateUnitCost(PROCEDURE 5)".

    //procedure UpdateUnitCost();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    IsHandled := false;
    OnBeforeUpdateUnitCost(Rec,xRec,CurrFieldNo,IsHandled);
    if IsHandled then
    #4..65
    PurchaseSubscribers.CalcJobCorr(Rec);
    // stop psa125.dm
    // stop psa60.mr
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..68

    // START KVS001.stw
    InitOutstandingAmount;
    // STOP KVS001.stw
    */
    //end;


    //Unsupported feature: Code Modification on "UpdateUOMQtyPerStockQty(PROCEDURE 9)".

    //procedure UpdateUOMQtyPerStockQty();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetItem(Item);
    "Unit Cost (LCY)" := Item."Unit Cost" * "Qty. per Unit of Measure";
    "Unit Price (LCY)" := Item."Unit Price" * "Qty. per Unit of Measure";
    #4..9
    else
      "Unit Cost" := "Unit Cost (LCY)";
    UpdateDirectUnitCost(FieldNo("Unit of Measure Code"));
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..12

    // START KVS001.stw
    InitOutstandingAmount;
    // STOP KVS001.stw
    */
    //end;


    //Unsupported feature: Code Modification on "ValidateShortcutDimCode(PROCEDURE 29)".

    //procedure ValidateShortcutDimCode();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
    VerifyItemLineDim;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
    VerifyItemLineDim;
    // HIS.DAKO++
    DimMgt.ValidateJobNoToPurchLine(Rec,FieldNumber,ShortcutDimCode);
    // HIS.DAKO--
    */
    //end;


    //Unsupported feature: Code Modification on "TestStatusOpen(PROCEDURE 37)".

    //procedure TestStatusOpen();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if StatusCheckSuspended then
      exit;

    GetPurchHeader;
    OnBeforeTestStatusOpen(Rec,PurchHeader);

    if not "System-Created Entry" then
      if HasTypeToFillMandatoryFields then
        PurchHeader.TestField(Status,PurchHeader.Status::Open);

    // start KFW28.MS
    case Type of
      Type::"G/L Account":
    #14..27
    // stop KFW28.MS

    OnAfterTestStatusOpen(Rec,PurchHeader);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5
    #7..9
    #11..30
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: PurchInvLedEntry) (VariableCollection) on "ShowPurchInvLederEntries(PROCEDURE 5025850)".



    //Unsupported feature: Code Modification on "ShowPurchInvLederEntries(PROCEDURE 5025850)".

    //procedure ShowPurchInvLederEntries();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if (Type <> Type::Resource) or
       ("Job No." = '')
    then
    #4..9
    PurchInvLedForm.DefPurchLine(Rec);
    PurchInvLedForm.SetTableView(PurchInvLedLoc);
    PurchInvLedForm.LookupMode(true);
    PurchInvLedForm.RunModal;

    CalcFields("Purch. Inv. Led. Entries");
    if "Purch. Inv. Led. Entries" then
    #17..19
      "Corr. Job Amount (LCY)" := 0;
      "Corr. Job Manual" := false;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..12
    // HIS.DAKO++
    //PurchInvLedForm.RUNMODAL;
    if PurchInvLedForm.RunModal = ACTION::LookupOK then begin
      if "Work Package Code" = '' then begin
        PurchInvLedEntry.SetRange("Purch. Doc. Type","Document Type");
        PurchInvLedEntry.SetRange("Purch. Doc. No.","Document No.");
        PurchInvLedEntry.SetRange("Purch. Doc. Line No.","Line No.");
        PurchInvLedEntry.SetRange("Job No.","Job No.");

        if PurchInvLedEntry.FindFirst then begin
          Validate("Work Package Code",PurchInvLedEntry."Work Package Code");
          if Quantity = 0 then begin
            PurchInvLedEntry.CalcSums("Quantity (Base)");
            Validate("Quantity (Base)",(PurchInvLedEntry."Quantity (Base)" * (-1)));
          end;
          Modify;
        end;
      end;
    end;
    // HIS.DAKO--
    #14..22
    */
    //end;


    //Unsupported feature: Code Modification on "SetGetTempJobJnlLine(PROCEDURE 5025855)".

    //procedure SetGetTempJobJnlLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // start kvsxxx.mz
    if SetPar then
      TempJobJnlLine := TempJobJnlLineVar
    else
      TempJobJnlLineVar := TempJobJnlLine;

    // stop kvsxxx.mz
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5
    // stop kvsxxx.mz
    */
    //end;
}

