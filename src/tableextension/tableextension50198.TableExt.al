tableextension 50198 HIStableextension50198 extends "KVSPSAZDE-Line"
{
    // #1..52
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     195          New Field 90000 "Job No. Filter" Code20
    // 002 2023-07-13  KWE     HOER46-87    Clear "Work Package Code" and description if User Validates the Job No
    fields
    {


        //Unsupported feature: Code Modification on ""Job No."(Field 8).OnValidate".

        //trigger "(Field 8)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestZDEHeaderStatus;

        // START PSA062.stw
        #4..75
        // START PSA072.stw
        CalcFields("Job Description");
        // STOP PSA072.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..78

        //Start KVS002.kwe
        if "Job No." <> xRec."Job No." then begin
          Validate("Work Package Code",'');
          Validate(Description, '');
        end;
        //Stop KVS002.kwe
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on ""Start Time"(Field 150).OnValidate".

        //trigger (Variable: ZDELineLoc)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on ""Start Time"(Field 150).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestZDEHeaderStatus;

        if "End Time" <> 0T then begin
        #4..7
              Error(C_PSA009,FieldCaption("Start Time"),FieldCaption("End Time"));
        end;

        // START PSA069.stw
        CalcQty;
        // STOP PSA069.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
        //start kvsxxx.kwe

        ZDELineLoc.SetRange("ZDE No.","ZDE No.");
        ZDELineLoc.SetRange(Date,Date);
        ZDELineLoc.SetCurrentKey("Start Time");
        ZDELineLoc.SetAscending("Start Time",true);

        ZDELineLoc.SetFilter("Start Time", '<=%1', Rec."Start Time");
        ZDELineLoc.SetFilter("End Time", '>%1', Rec."Start Time");
        if ZDELineLoc.FindFirst then begin
          Error('Zeiten wurden wurden doppelt angelegt Starttime');
        end;
        //Stop kvsxxx.kwe
        #11..13
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on ""End Time"(Field 151).OnValidate".

        //trigger (Variable: ZDELineLoc)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on ""End Time"(Field 151).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        TestZDEHeaderStatus;

        if "Start Time" <> 0T then begin
          if "End Time" <= "Start Time" then
            Error(C_PSA002);
          if ZDEHeader."To Time" <> 0T then
            if "End Time" > ZDEHeader."To Time" then
              Error(C_PSA009,FieldCaption("Start Time"),FieldCaption("End Time"));
        end;
        // START PSA069.stw
        CalcQty;
        // STOP PSA069.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
          //Start kvsxxx.kwe
        //  IF ZDEHeader."To Time" <> 0T THEN
        //    IF "End Time" > ZDEHeader."To Time" THEN
        //      ERROR(C_PSA009,FIELDCAPTION("Start Time"),FIELDCAPTION("End Time"));
            //Stop kvsxxx.kwe
        #9..12

        //start kvsxxx.kwe
        ZDELineLoc.SetRange("ZDE No.","ZDE No.");
        ZDELineLoc.SetRange(Date,Date);
        ZDELineLoc.SetCurrentKey("Start Time");
        ZDELineLoc.SetAscending("Start Time",true);

        ZDELineLoc.SetFilter("Start Time", '<%1', Rec."End Time");
        ZDELineLoc.SetFilter("End Time", '>%1', Rec."End Time");
        if (ZDELineLoc.FindFirst) and (Rec."Line No." <> ZDELineLoc."Line No.") then begin
          Error('Zeiten wurden wurden doppelt angelegt Endtime Test');
        end;

        ZDELineLoc.SetRange("End Time");
        ZDELineLoc.SetFilter("Start Time",'>%1&<%2',Rec."Start Time",Rec."End Time");
        if ZDELineLoc.FindFirst then begin
        Error('Zeiten wurden wurden doppelt angelegt Endtime')
        end;

        //Stop kvsxxx.kwe
        */
        //end;
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAZDE-Line"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }
    keys
    {

        //Unsupported feature: Deletion (KeyCollection) on ""Job No.","ZDE No.",Date(Key)".

        key(Key1; "Job No.", "ZDE No.", Date, "Start Time", "End Time")
        {
            SumIndexFields = Quantity;
        }
    }

    var
        ZDELineLoc: Record "KVSPSAZDE-Line";

    var
        ZDELineLoc: Record "KVSPSAZDE-Line";

    var
        BreakTime: Decimal;
        FromTime: Time;
        ToTime: Time;
}

