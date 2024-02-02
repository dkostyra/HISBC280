tableextension 50012 HIStableextension50012 extends "Sales Line"
{
    // #1..331
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-04  stw     153          Do not Allow Status Lost in Job No. Tablerelation
    //                         195          New Field 90000 "Job No. Filter" Code20
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS126  2020-10-01  DAKO    HIS126_2     New Field "HISCustomer Reference"
    // 002 HIS     2023-01-25  DAKO                 Funct. GetActivitySingleLine: Rec.TESTFIELD("Line No.");
    // 003 HIS     2023-03-02  DAKO                 Take Job."Product Comm. Grp. Code" in account
    fields
    {
        // modify("Job No.")
        // {
        //     TableRelation = Job."No." WHERE (Blocked = FILTER (" " | Times),
        //                                      Status = FILTER (<> Completed & <> Lost));
        //     Description = 'KVS Extend TableRelation';
        // }
        // modify("Entry No. Planning Entry")
        // {
        //     Description = 'Nr. des Planposten HIS: Lookup instead of Tablerelation';
        // }


        //Unsupported feature: Code Modification on ""Job No."(Field 45).OnValidate".

        //trigger "(Field 45)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // START PSA91.stw
        if "Special Order" and
           ("Job No." <> '')
        #4..12
             (Job."Invoice Currency Code" <> '')
          then
            Error(C_PSA010,Job."Invoice Currency Code","Currency Code");
        end;

        if "Job No." <> xRec."Job No." then begin
        #19..64
        // START PSA109.stw
        CalcFields("Job Description");
        // STOP PSA109.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..15

          // HIS.DAKO++
          GetSalesSetup;
          if Job."Product Comm. Grp. Code" <> '' then
            if SalesSetup."Use Job Commission Grp." then
              if "Job No." <> xRec."Job No." then
                Validate("Product Comm. Grp. Code",Job."Product Comm. Grp. Code");
          // HIS.DAKO--
        #16..67
        */
        //end;


        //Unsupported feature: Code Insertion on ""Entry No. Planning Entry"(Field 67424)".

        //trigger OnLookup(var Text: Text): Boolean
        //var
        //_HISLoc_: Boolean;
        //rAdvPlanEntry: Record "KVSADVAdvance Planning Entry";
        //pAdvPlanEntries: Page "Sales Advance Planning Entries";
        //begin
        /*
        //HIS025.dako++
        //Table Relation:
        //IF (Adv. Source Type=CONST(Job)) "Advance Planning Entry"."Entry No." WHERE (Source Type=CONST(Job),Source No.=FIELD(Adv. Source No.),Planing Type=CONST(Advance)) ELSE IF (Adv. Source Type=CONST(Sales)) "Advance Planning Entry"."Entry No." WHERE
        GetSalesHeader();
        if "Adv. Source Type" = "Adv. Source Type"::Job then begin
          rAdvPlanEntry.SetRange("Source Type",rAdvPlanEntry."Source Type"::Job);
          rAdvPlanEntry.SetRange("Source No.","Adv. Source No.");
          rAdvPlanEntry.SetRange("Planing Type",rAdvPlanEntry."Planing Type"::Advance);
        end;
        if "Adv. Source Type" = "Adv. Source Type"::Sales then begin
          rAdvPlanEntry.SetRange("Source Type",rAdvPlanEntry."Source Type"::Sales);
          rAdvPlanEntry.SetRange("Source No.","Adv. Source No.");
          rAdvPlanEntry.SetRange("Planing Type",rAdvPlanEntry."Planing Type"::Advance);
        end;
        pAdvPlanEntries.LookupMode(true);
        pAdvPlanEntries.IgnoreLookUpOK();
        pAdvPlanEntries.DefSalesHeader(SalesHeader);
        pAdvPlanEntries.SetTableView(rAdvPlanEntry);
        if pAdvPlanEntries.RunModal = ACTION::LookupOK then begin
          pAdvPlanEntries.GetRecord(rAdvPlanEntry);
          Validate("Entry No. Planning Entry",rAdvPlanEntry."Entry No.");
        end;
        //HIS025.dako--
        */
        //end;


        //Unsupported feature: Code Modification on ""To-Do No."(Field 5025865).OnValidate".

        //trigger "(Field 5025865)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // Start psa118.dde
        //start psa143.mr
        //TESTFIELD(Type,Type::Resource);
        #4..54
        //start psa144.mr
        "To-Do No." := JobBudgetLineLoc."To-Do No.";
        //stop psa144.mr

        if (Type = Type::Resource) and
           ("Work Type Code" <> JobBudgetLineLoc."Work Type Code")
        #61..73
          DATABASE::"Responsibility Center","Responsibility Center",
          DATABASE::"Advance Planning Entry",Format("Entry No. Planning Entry"));
        // Stop psa118.dde
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..57
        // HIS126.DAKO++
        "HISCustomer Reference" := JobBudgetLineLoc."HISCustomer Reference";
        // HIS126.DAKO--
        #58..76
        */
        //end;


        //Unsupported feature: Code Modification on ""Print Line"(Field 5048790).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // start kfw07.ms
        SalesLib.CheckPrintLineInTab37(Rec);
        // stop kfw07.ms
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        // HIS110.DAKO++
        SalesSetup.Get;
        if not SalesSetup."Allow not to print Sales Lines" then
        // HIS110.DAKO--
          // start kfw07.ms
          SalesLib.CheckPrintLineInTab37(Rec);
          // stop kfw07.ms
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
                rCustRef.SetRange("Customer No.", rJob."Bill-to Customer No.");
                rCustRef.SetRange("Job No.", "Job No.");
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
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("Sales Line"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Editable = false;
            FieldClass = FlowField;
        }
    }


    //Unsupported feature: Code Modification on "GetActivitySingleLine(PROCEDURE 5025852)".

    //procedure GetActivitySingleLine();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // START PSA117.stw
    with SalesLineLoc do begin
      SalesLineLoc := Rec;  //new
      GetActivityLoc.GetActForSalesLine(SalesLineLoc);
      CreateDim(
    #6..9
      Rec := SalesLineLoc;  //new
    end;
    // STOP PSA117.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    // START PSA117.stw
    with SalesLineLoc do begin
      // HIS.DAKO++
      Rec.TestField("Line No.");
      // HIS.DAKO--
    #3..12
    */
    //end;
}

