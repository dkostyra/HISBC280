tableextension 50201 HIStableextension50201 extends "KVSPSAPost. ZDE-Header"
{
    // #1..31
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     195          New Field 90000 "Job No. Filter" Code20
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS318  2021-08-04  DAKO    KT1508       Check "Cost Center Filter ZDE"
    fields
    {
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("KVSPSAPost. ZDE-Header"."Job No." WHERE("Job No." = FIELD("Job No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    //Unsupported feature: Variable Insertion (Variable: _KVSV_) (VariableCollection) on "SetCardFilter(PROCEDURE 5025866)".


    //Unsupported feature: Variable Insertion (Variable: UserSetupLoc) (VariableCollection) on "SetCardFilter(PROCEDURE 5025866)".



    //Unsupported feature: Code Modification on "SetCardFilter(PROCEDURE 5025866)".

    //procedure SetCardFilter();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // START PSA014.stw
    // Call In OnOpenTrigger of ZDE-Pages
    FilterGroup(2);
    SetFilter("No.",PSATimeManagement.GetResAdmFilter(true));
    FilterGroup(0);
    // STOP PSA014.stw
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5

    // HIS318.DAKO++
    // Add Additional Filter
    UserSetupLoc.Get(UserId);
    if UserSetupLoc."Other Resources" and
       (UserSetupLoc."Cost Center Filter ZDE" <> '')
    then begin
      FilterGroup(2);
      SetFilter("Shortcut Dimension 1 Code",UserSetupLoc."Cost Center Filter ZDE");
      FilterGroup(0);
    end;
    // HIS318.DAKO--

    // STOP PSA014.stw
    */
    //end;
}

