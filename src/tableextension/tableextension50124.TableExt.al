tableextension 50124 HIStableextension50124 extends "KVSPSAJobTimeJournalLine"
{
    // #1..58
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-11  stw     195          New Field 90000 "Job No. Filter" Code20
    // 002 2023-02-08  stw     Bf           Skip TestTimeBudget when Posting from ZDE or timeSheet
    fields
    {


        //Unsupported feature: Code Modification on ""Posting Date"(Field 4).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if CurrFieldNo <> 0 then
          TestCorrection;

        TestQuantity;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if CurrFieldNo <> 0 then
          TestCorrection;
        // HIS.DAKO++
        if not SkipTestTimeBudget then
        // HIS.DAKO--
          TestQuantity;
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "Quantity(Field 10).OnValidate".

        //trigger (Variable: WorkPackage)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "Quantity(Field 10).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if CurrFieldNo <> 0 then
          TestCorrection;

        #4..7
            Error(PSA001);
          end;
        end;

        if Quantity > 24 then
          // START PSA110.stw
          Error(C_PSA_Max24HrsQtyErr);
          // STOP PSA110.stw
        TestQuantity;
        // START PSA094.stw
        if (CurrFieldNo <> FieldNo(Quantity)) or
           (xRec.Quantity = 0) or
           ("Invoicing Quantity" <> 0)
        #21..37
        end;

        "Quantity in Minutes" := Quantity * 60;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
        // HIS.DAKO++
        SkipQuantityCheck := false;
        if WorkPackage.Get("Work Package Code") then
          if WorkPackage."Gen. Prod. Posting Group" <> '' then
            SkipQuantityCheck := true;
        if not SkipQuantityCheck then begin
        // HIS.DAKO--
          if Quantity > 24 then
            // START PSA110.stw
            Error(C_PSA_Max24HrsQtyErr);
            // STOP PSA110.stw
          TestQuantity;
          // START PSA094.stw
        end;
        #18..40
        */
        //end;
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAJobTimeJournalLine"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    //Unsupported feature: Variable Insertion (Variable: WorkPackage) (VariableCollection) on "TestQuantity(PROCEDURE 5025852)".


    //Unsupported feature: Variable Insertion (Variable: WorkPackageFilter) (VariableCollection) on "TestQuantity(PROCEDURE 5025852)".



    //Unsupported feature: Code Modification on "TestQuantity(PROCEDURE 5025852)".

    //procedure TestQuantity();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if "Posting Date" <> 0D then begin
      TestJobTimeJourLine.SetRange("Journal Template Name","Journal Template Name");
      TestJobTimeJourLine.SetRange("Journal Batch Name","Journal Batch Name");
    #4..19
        // START PSA110.stw
        Error(C_PSA_Max24HrsResDayErr,"Resource No.","Posting Date");
        // STOP PSA110.stw
      JobTimeLedgerEntries.SetCurrentKey("Resource No.","Posting Date");
      JobTimeLedgerEntries.SetRange("Resource No.","Resource No.");
      JobTimeLedgerEntries.SetRange("Posting Date","Posting Date");
      JobTimeLedgerEntries.CalcSums("Quantity (Base)");
      TotalQty := TotalQty + JobTimeLedgerEntries."Quantity (Base)";

    #29..32
    end;

    // start psa097.mr
    TimeManagement.TestTimeBudget("Job No.","Work Package Code","Phase Code","Task Code","Step Code","Budget Line No.","To-Do No.",xRec.Quantity,Quantity);
    // stop psa097.mr
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..22

      // HIS.DAKO++
      // Create Work Package Filter
      WorkPackage.SetFilter("Gen. Prod. Posting Group",'<>%1','');
      if WorkPackage.FindSet then repeat
        if WorkPackageFilter = '' then
          WorkPackageFilter := '<>' + WorkPackage.Code
        else
          if StrPos(WorkPackageFilter,WorkPackage.Code) = 0 then
            WorkPackageFilter := WorkPackageFilter + '&<>' +  WorkPackage.Code;
      until WorkPackage.Next = 0;
      WorkPackage.Reset;
      // HIS.DAKO--
    #23..25
      if WorkPackageFilter <> '' then
        JobTimeLedgerEntries.SetFilter("Work Package Code",WorkPackageFilter);
    #26..35
    // START KVS002.stw
    if not SkipTestTimeBudget then
    // STOP KVS002.stw
      TimeManagement.TestTimeBudget("Job No.","Work Package Code","Phase Code","Task Code","Step Code","Budget Line No.","To-Do No.",xRec.Quantity,Quantity);
    // stop psa097.mr
    */
    //end;

    local procedure _KVSF_()
    begin
    end;

    procedure SetSkipTestTimeBudget(NewSkipTestTimeBudget: Boolean)
    begin
        // START KVS002.stw
        SkipTestTimeBudget := NewSkipTestTimeBudget;
        // STOP KVS002.stw
    end;

    var
        WorkPackage: Record "KVSPSAWork Package";
        SkipQuantityCheck: Boolean;

    var
        _KVS_: Boolean;
        SkipTestTimeBudget: Boolean;
}

