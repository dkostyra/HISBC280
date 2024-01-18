tableextension 50206 HIStableextension50206 extends "PSA Job PSP-Header"
{
    // #1..73
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     153          Extend Job Status with Lost
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         922          change Blocked: Check User "Edit Job Sales correction"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS148  2020-11-12  DAKO   200040539     Data Caption Fields added.
    DataCaptionFields = "Job No.", "Job Budget Name", "Description (Job)";
    Description = 'HIS Datacaptionfields Added';
    fields
    {


        //Unsupported feature: Code Modification on "Blocked(Field 10).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        // start psa15.mr
        if Job.Get("Job No.") and
           (Job.Status = Job.Status::Completed)
        then begin
          Error(C_PSA_JobStatusErr);
        end;
        // stop psa15.mr
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        // start psa15.mr
        if Job.Get("Job No.") and
           // START KVS001.stw
           // (Job.Status = Job.Status::Completed)
           (Job.Status in [Job.Status::Completed,Job.Status::Lost])
           // STOP KVS001.stw
        #4..7
        */
        //end;
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup ("PSA Job PSP-Header"."Job No." WHERE ("Job No." = FIELD ("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }


    //Unsupported feature: Code Insertion (VariableCollection) on "OnInsert".

    //trigger (Variable: JobsSetup)()
    //Parameters and return type have not been exported.
    //begin
    /*
    */
    //end;


    //Unsupported feature: Code Modification on "OnInsert".

    //trigger OnInsert()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if ("Job No." <> '') and ("Job Budget Name" <> '') and ("Version No." <> '') then
      GeneralFunctionsPSA.TestBlocked("Job No.","Job Budget Name","Version No.",0);

    #4..14
      end;
    end;
    // stop psa16.mr
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..17

    // HIS378.DAKO++
    JobsSetup.Get;
    if JobsSetup."Fixed Budget on new PSP" then
      "Sales Budget Blocked" := true;
    // HIS378.DAKO--
    */
    //end;

    var
        JobsSetup: Record "Jobs Setup";
}

