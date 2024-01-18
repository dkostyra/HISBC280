tableextension 50044 HIStableextension50044 extends "Job Journal Line"
{
    // #1..75
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-08  stw     195          New Field 90000 "Job No. Filter" Code20
    //                         1306         Skip Blocked-Checks for Addition update
    //                         54           Find Direct Unit Cost Only and Calculate Unit Cost
    //                         Tel          Anzeige des Namen des gebuchten Objekts
    // 
    // 
    // HIS.DAKO  2023-03-20  Get Gen. Prod Posting Group from Work Package
    fields
    {


        //Unsupported feature: Code Modification on ""Work Package Code"(Field 5025880).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // start psa51.mr
        TestCorrection;
        // stop psa51.mr
        #4..7
           (WorkPackage.Get("Work Package Code"))
        then
          if "No." <> '' then
            Validate("Work Type Code",WorkPackage."Work Type Code")
          else
            "Work Type Code" := WorkPackage."Work Type Code";
        // stop psa30.mr
        // start psa16.mr + PSA134.stw
        CreateDim(
        #17..21
        // start psa41.ms
        ConnectWithBudgetLine;
        // stop psa41.ms
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
            // HIS.DAKO++
            begin
              // HIS.DAKO--
              Validate("Work Type Code",WorkPackage."Work Type Code");
              // HIS.DAKO++
              if WorkPackage."Gen. Prod. Posting Group" <> '' then
                Validate("Gen. Prod. Posting Group",WorkPackage."Gen. Prod. Posting Group");
            end
            // HIS.DAKO--
          else
            // HIS.DAKO++
            begin
              if WorkPackage."Gen. Prod. Posting Group" <> '' then
                Validate("Gen. Prod. Posting Group",WorkPackage."Gen. Prod. Posting Group");
            // HIS.DAKO--
              "Work Type Code" := WorkPackage."Work Type Code";
            // HIS.DAKO++
            end;
            // HIS.DAKO--
        #14..24
        */
        //end;
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup ("Job Journal Line"."Job No." WHERE ("Job No." = FIELD ("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    //Unsupported feature: Variable Insertion (Variable: OldGenPrdPosGrp) (VariableCollection) on "CopyFromResource(PROCEDURE 27)".



    //Unsupported feature: Code Modification on "CopyFromResource(PROCEDURE 27)".

    //procedure CopyFromResource();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    Resource.Get("No.");
    Resource.CheckResourcePrivacyBlocked(false);
    Resource.TestField(Blocked,false);
    Description := Resource.Name;
    "Description 2" := Resource."Name 2";
    "Resource Group No." := Resource."Resource Group No.";
    "Gen. Prod. Posting Group" := Resource."Gen. Prod. Posting Group";
    Validate("Unit of Measure Code",Resource."Base Unit of Measure");

    // start psa101.mr
    #11..34
    // stop psa115.mr

    OnAfterAssignResourceValues(Rec,Resource);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    Resource.Get("No.");
    Resource.CheckResourcePrivacyBlocked(false);
    // START KVS001.stw
    if not SingleInstanceMgt.GetSkipJobChecksForAdditionCalculation then begin
    // STOP KVS001.stw
      Resource.TestField(Blocked,false);
    // START KVS001.stw
    end;
    // STOP KVS001.stw
    #4..6
    // HIS.DAKO++
    OldGenPrdPosGrp := "Gen. Prod. Posting Group";
    // HIS.DAKO--
    "Gen. Prod. Posting Group" := Resource."Gen. Prod. Posting Group";
    // HIS.DAKO++
    if OldGenPrdPosGrp <> '' then
      if WorkPackage.Get("Work Package Code") then
        if WorkPackage."Gen. Prod. Posting Group" = OldGenPrdPosGrp then
          "Gen. Prod. Posting Group" := OldGenPrdPosGrp;
    // HIS.DAKO--

    #8..37
    */
    //end;


    //Unsupported feature: Code Modification on "CopyFromItem(PROCEDURE 30)".

    //procedure CopyFromItem();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GetItem;
    Item.TestField(Blocked,false);
    Description := Item.Description;
    "Description 2" := Item."Description 2";
    GetJob;
    #6..9
    Validate("Unit of Measure Code",Item."Base Unit of Measure");

    OnAfterAssignItemValues(Rec,Item);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    GetItem;
    // START KVS001.stw
    if not SingleInstanceMgt.GetSkipJobChecksForAdditionCalculation then begin
    // STOP KVS001.stw
      Item.TestField(Blocked,false);
    // START KVS001.stw
    end;
    // STOP KVS001.stw
    #3..12
    */
    //end;


    //Unsupported feature: Code Modification on "UpdateUnitCost(PROCEDURE 36)".

    //procedure UpdateUnitCost();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if (Type = Type::Item) and Item.Get("No.") then begin
      if Item."Costing Method" = Item."Costing Method"::Standard then begin
        if not DontCheckStandardCost then begin
          // Prevent manual change of unit cost on items with standard cost
          if (("Unit Cost" <> xRec."Unit Cost") or ("Unit Cost (LCY)" <> xRec."Unit Cost (LCY)")) and
             (("No." = xRec."No.") and ("Location Code" = xRec."Location Code") and
              ("Variant Code" = xRec."Variant Code") and ("Unit of Measure Code" = xRec."Unit of Measure Code"))
          then
            Error(
              Text000,
              FieldCaption("Unit Cost"),Item.FieldCaption("Costing Method"),Item."Costing Method");
        end;
        if RetrieveCostPrice then begin
          if GetSKU then
            "Unit Cost (LCY)" := Round(SKU."Unit Cost" * "Qty. per Unit of Measure",UnitAmountRoundingPrecision)
          else
            "Unit Cost (LCY)" := Round(Item."Unit Cost" * "Qty. per Unit of Measure",UnitAmountRoundingPrecision);
          "Unit Cost" := Round(
              CurrExchRate.ExchangeAmtLCYToFCY(
                "Posting Date","Currency Code",
                "Unit Cost (LCY)","Currency Factor"),
              UnitAmountRoundingPrecisionFCY);
        end else begin
          if "Unit Cost" <> xRec."Unit Cost" then
            "Unit Cost (LCY)" := Round(
                CurrExchRate.ExchangeAmtFCYToLCY(
                  "Posting Date","Currency Code",
                  "Unit Cost","Currency Factor"),
                UnitAmountRoundingPrecision)
          else
            "Unit Cost" := Round(
                CurrExchRate.ExchangeAmtLCYToFCY(
                  "Posting Date","Currency Code",
                  "Unit Cost (LCY)","Currency Factor"),
                UnitAmountRoundingPrecisionFCY);
        end;
      end else begin
        if RetrieveCostPrice then begin
          if GetSKU then
            RetrievedCost := SKU."Unit Cost" * "Qty. per Unit of Measure"
          else
            RetrievedCost := Item."Unit Cost" * "Qty. per Unit of Measure";
          "Unit Cost" := Round(
              CurrExchRate.ExchangeAmtLCYToFCY(
                "Posting Date","Currency Code",
                RetrievedCost,"Currency Factor"),
              UnitAmountRoundingPrecisionFCY);
          "Unit Cost (LCY)" := Round(RetrievedCost,UnitAmountRoundingPrecision);
        end else
          "Unit Cost (LCY)" := Round(
              CurrExchRate.ExchangeAmtFCYToLCY(
                "Posting Date","Currency Code",
                "Unit Cost","Currency Factor"),
              UnitAmountRoundingPrecision);
      end;
    end else
      if (Type = Type::Resource) and Res.Get("No.") then begin
        if RetrieveCostPrice then begin
          ResCost.Init;
          // start psa76.mr
          ResCost.Type := ResCost.Type::Resource;
          // stop psa76.mr
          ResCost.Code := "No.";
          ResCost."Work Type Code" := "Work Type Code";
          // start psa115.mr
          if "Efficiency Date" <> 0D then begin
            ResCost."Starting Date" := "Efficiency Date"
          end else begin
            ResCost."Starting Date" := "Posting Date";
          end;
          // stop psa115.mr
          CODEUNIT.Run(CODEUNIT::"Resource-Find Cost",ResCost);
          OnAfterResourceFindCost(Rec,ResCost);
          "Direct Unit Cost (LCY)" := Round(ResCost."Direct Unit Cost" * "Qty. per Unit of Measure",UnitAmountRoundingPrecision);
          RetrievedCost := ResCost."Unit Cost" * "Qty. per Unit of Measure";
          "Unit Cost" := Round(
              CurrExchRate.ExchangeAmtLCYToFCY(
                "Posting Date","Currency Code",
                RetrievedCost,"Currency Factor"),
              UnitAmountRoundingPrecisionFCY);
          "Unit Cost (LCY)" := Round(RetrievedCost,UnitAmountRoundingPrecision);
        end else
          "Unit Cost (LCY)" := Round(
              CurrExchRate.ExchangeAmtFCYToLCY(
                "Posting Date","Currency Code",
                "Unit Cost","Currency Factor"),
              UnitAmountRoundingPrecision);
      end else
        "Unit Cost (LCY)" := Round(
            CurrExchRate.ExchangeAmtFCYToLCY(
              "Posting Date","Currency Code",
              "Unit Cost","Currency Factor"),
            UnitAmountRoundingPrecision);

    OnAfterUpdateUnitCost(Rec,UnitAmountRoundingPrecision,CurrFieldNo);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..12
        // START KVS001.stw
        // IF RetrieveCostPrice THEN BEGIN
        //  IF GetSKU THEN
        //    "Unit Cost (LCY)" := ROUND(SKU."Unit Cost" * "Qty. per Unit of Measure",UnitAmountRoundingPrecision)
        //  ELSE
        //    "Unit Cost (LCY)" := ROUND(Item."Unit Cost" * "Qty. per Unit of Measure",UnitAmountRoundingPrecision);
        //  "Unit Cost" := ROUND(
        //      CurrExchRate.ExchangeAmtLCYToFCY(
        //        "Posting Date","Currency Code",
        //        "Unit Cost (LCY)","Currency Factor"),
        //      UnitAmountRoundingPrecisionFCY);
        // END ELSE BEGIN
        //  IF "Unit Cost" <> xRec."Unit Cost" THEN
        //    "Unit Cost (LCY)" := ROUND(
        //        CurrExchRate.ExchangeAmtFCYToLCY(
        //          "Posting Date","Currency Code",
        //          "Unit Cost","Currency Factor"),
        //        UnitAmountRoundingPrecision)
        //  ELSE
        //    "Unit Cost" := ROUND(
        //        CurrExchRate.ExchangeAmtLCYToFCY(
        //          "Posting Date","Currency Code",
        //          "Unit Cost (LCY)","Currency Factor"),
        //        UnitAmountRoundingPrecisionFCY);
        // END;
        // STOP KVS001.stw
      end else begin
        // START KVS001.stw
        // IF RetrieveCostPrice THEN BEGIN
        //  IF GetSKU THEN
        //    RetrievedCost := SKU."Unit Cost" * "Qty. per Unit of Measure"
        //  ELSE
        //    RetrievedCost := Item."Unit Cost" * "Qty. per Unit of Measure";
        //  "Unit Cost" := ROUND(
        //      CurrExchRate.ExchangeAmtLCYToFCY(
        //        "Posting Date","Currency Code",
        //        RetrievedCost,"Currency Factor"),
        //      UnitAmountRoundingPrecisionFCY);
        //  "Unit Cost (LCY)" := ROUND(RetrievedCost,UnitAmountRoundingPrecision);
        // END ELSE
        //  "Unit Cost (LCY)" := ROUND(
        //      CurrExchRate.ExchangeAmtFCYToLCY(
        //        "Posting Date","Currency Code",
        //        "Unit Cost","Currency Factor"),
        //      UnitAmountRoundingPrecision);
        // STOP KVS001.stw
    #55..95
    */
    //end;

    local procedure _KVSF_()
    begin
    end;

    procedure GetObjectName(): Text
    var
        GLAccountLoc: Record "G/L Account";
        ItemLoc: Record Item;
        ResourceLoc: Record Resource;
    begin
        // START KVS001.stw
        if "No." = '' then begin
            exit;
        end;
        case Type of
            Type::"G/L Account":
                begin
                    if GLAccountLoc.Get("No.") then begin
                        exit(GLAccountLoc.Name);
                    end;
                end;
            Type::Resource:
                begin
                    if ResourceLoc.Get("No.") then begin
                        exit(ResourceLoc.Name);
                    end;
                end;
            Type::Item:
                begin
                    if ItemLoc.Get("No.") then begin
                        exit(ItemLoc.Description);
                    end;
                end;
        end;
        // STOP KVS001.stw
    end;

    var
        _KVSV_: Boolean;
        SingleInstanceMgt: Codeunit "Single Instance Mgt";
}

