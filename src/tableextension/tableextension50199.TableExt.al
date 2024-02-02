tableextension 50199 HIStableextension50199 extends "KVSPSAZDE-Header"
{
    // #1..71
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-10-26  stw     1593         Fixes for BC14 (UserID Length)
    //                         153          Extend Status with Lost
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         1389         Allow 0-Lines
    // 002 2023-07-13  kwe     HOER46-87    Changed property of following fields "From Time"(150),
    //                                      "To Time"(151),"Break Time"(152) from Editable yes => no
    fields
    {

        //Unsupported feature: Property Insertion (Editable) on ""From Time"(Field 150)".


        //Unsupported feature: Property Insertion (Editable) on ""To Time"(Field 151)".


        //Unsupported feature: Property Insertion (Editable) on ""Break Time"(Field 152)".

        // modify("Creation UserID")
        // {

        //     //Unsupported feature: Property Modification (Data type) on ""Creation UserID"(Field 251)".

        //     TableRelation = User."User Name";

        //     //Unsupported feature: Property Insertion (ValidateTableRelation) on ""Creation UserID"(Field 251)".


        //     //Unsupported feature: Property Insertion (TestTableRelation) on ""Creation UserID"(Field 251)".


        //     //Unsupported feature: Property Insertion (DataClassification) on ""Creation UserID"(Field 251)".

        //     Description = 'KVS: Fix length, TableRelations, Dataclassification';
        // }
        // modify("Last UserID Modified")
        // {

        //     //Unsupported feature: Property Modification (Data type) on ""Last UserID Modified"(Field 252)".

        //     TableRelation = User."User Name";

        //     //Unsupported feature: Property Insertion (ValidateTableRelation) on ""Last UserID Modified"(Field 252)".


        //     //Unsupported feature: Property Insertion (TestTableRelation) on ""Last UserID Modified"(Field 252)".


        //     //Unsupported feature: Property Insertion (DataClassification) on ""Last UserID Modified"(Field 252)".

        //     Description = 'KVS: Fix length, TableRelations, Dataclassification';
        // }


        //Unsupported feature: Code Modification on ""Job No."(Field 4).OnValidate".

        //trigger "(Field 4)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if "Job No." = '' then
          exit;

        Job.Get("Job No.");
        Job.TestField(Blocked,Job.Blocked::" ");
        if Job.Status = Job.Status::Completed then begin
          Error(C_PSA_WrongJobStatusErr,Job."No.",Job.FieldCaption(Status),Job.Status);
        end;

        CreateDim(
          DATABASE::Job,"Job No.",
          DATABASE::Resource,"Res.-No.");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
        // START KVS001.stw
        // IF Job.Status = Job.Status::Completed THEN BEGIN
        if Job.Status in [Job.Status::Completed,Job.Status::Lost] then begin
        // STOP KVS001.stw
        #7..12
        */
        //end;
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAZDE-Header"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }


    //Unsupported feature: Code Modification on "TestLines(PROCEDURE 5025856)".

    //procedure TestLines();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // START PSA040.stw
    ZDELineLoc.Reset;
    ZDELineLoc.SetRange("ZDE No.","No.");
    #4..6
    end;

    repeat
      if ZDELineLoc.Quantity = 0 then
        Error(C_PSA016,ZDELineLoc."Job No.",ZDELineLoc."Work Package Code",ZDELineLoc.Description);

      //start psa26.mr
      if ZDELineLoc."Reason Absence Code" = '' then begin
    #15..71
      end;
    until ZDELineLoc.Next = 0;
    // STOP PSA040.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..9
      // START KVS001.stw
      // IF ZDELineLoc.Quantity = 0 THEN
      //  ERROR(C_PSA016,ZDELineLoc."Job No.",ZDELineLoc."Work Package Code",ZDELineLoc.Description);
      // STOP KVS001.stw
    #12..74
    */
    //end;
}

