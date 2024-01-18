tableextension 50149 HIStableextension50149 extends "KVSPSAJob Document Line"
{
    // #1..38
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-12  stw     54,932,957   Do not use Unit Cost, always use direct unit cost
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         1049         Insert new field 50003 "Total Gross Weight" (Decimal)
    fields
    {


        //Unsupported feature: Code Modification on ""No."(Field 8).OnValidate".

        //trigger "(Field 8)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestReleased;

        "Variant Code" := '';
        #4..47
              // start psa40.ms
              Validate("Invoicing Unit of Measure Code",ItemLoc."Base Unit of Measure");
              // stop psa40.ms
              "Unit Cost (LCY)" := ItemLoc."Unit Cost";
              // START PSA047.stw
              SalesPriceCalcMgt.FindJobDocumentLinePrice(JobDocumentHeader,Rec,FieldNo("No."));
              // STOP PSA047.stw
        #55..89
          DATABASE::"Work Package","Work Package Code");

        ConnectWithBudgetLine;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..50
              // START KVS001.stw
              // "Unit Cost (LCY)" := ItemLoc."Unit Cost";
              // STOP KVS001.stw
        #52..92
        */
        //end;


        //Unsupported feature: Code Modification on "Quantity(Field 10).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA047.stw
        TestReleased;
        if Type = Type::" " then begin
        #4..23
          if "Cost Factor" <> 0 then
            Validate("Unit Price (LCY)","Unit Cost (LCY)" * "Cost Factor");
        end;
        Validate("Direct Unit Cost (LCY)","Unit Cost (LCY)");

        "Total Cost (LCY)" := Round(Quantity * "Unit Cost (LCY)");
        // STOP PSA047.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..26
        // START KVS001.stw
        // VALIDATE("Direct Unit Cost (LCY)","Unit Cost (LCY)");
        // STOP KVS001.stw
        #28..30
        */
        //end;


        //Unsupported feature: Code Modification on ""Unit Cost (LCY)"(Field 13).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Type = Type::Item then begin
          ItemLoc.Get("No.");
          if ItemLoc."Costing Method" = ItemLoc."Costing Method"::Standard then
        #4..9
          Validate("Unit Price (LCY)","Unit Cost (LCY)" * "Cost Factor");
        CalcProfitPct;

        Validate("Direct Unit Cost (LCY)","Unit Cost (LCY)");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12
        // START KVS001.stw
        // VALIDATE("Direct Unit Cost (LCY)","Unit Cost (LCY)");
        // STOP KVS001.stw
        */
        //end;


        //Unsupported feature: Code Modification on ""Unit of Measure Code"(Field 18).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA047.stw
        GetJobDocumentHeader;
        // STOP PSA047.stw
        #4..26
              GetGLSetup;
              "Qty. per Unit of Measure" :=
                UnitOfMeasureMgt.GetQtyPerUnitOfMeasure(ItemLoc,"Unit of Measure Code");
              "Unit Cost (LCY)" :=
                Round(
                  ItemLoc."Unit Cost" * "Qty. per Unit of Measure",
                  GLSetup."Unit-Amount Rounding Precision");
              //  START PSA047.stw
              PurchPriceCalcMgt.FindJobDocumentLinePrice(JobDocumentHeader,Rec,FieldNo("Unit of Measure Code"));
              SalesPriceCalcMgt.FindJobDocumentLinePrice(JobDocumentHeader,Rec,FieldNo("Unit of Measure Code"));
        #37..63
            "Qty. per Unit of Measure" := 1;
        end;
        Validate(Quantity);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..29
              // START KVS001.stw
              // "Unit Cost (LCY)" :=
              //  ROUND(
              //    ItemLoc."Unit Cost" * "Qty. per Unit of Measure",
              //    GLSetup."Unit-Amount Rounding Precision");
              // STOP KVS001.stw
        #34..66
        */
        //end;
        field(50003; "HISTotal Gross Weight"; Decimal)
        {
            Caption = 'Total gross weight';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAJob Document Line"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}

