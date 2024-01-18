tableextension 50004 HIStableextension50004 extends "G/L Account"
{
    // #1..53
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-03  stw     51           New Field Effort Type Code, Code20
    //                         1306         Skip Blocked Check under Circumstances
    fields
    {
        field(50610; "HISEffort Type Code"; Code[20])
        {
            Caption = 'Effort Type Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "HISEffort Type";
        }
    }


    //Unsupported feature: Code Modification on "CheckGLAcc(PROCEDURE 2)".

    //procedure CheckGLAcc();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TestField("Account Type","Account Type"::Posting);
    TestField(Blocked,false);

    OnAfterCheckGLAcc(Rec);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    TestField("Account Type","Account Type"::Posting);
    // START KVS001.stw
    if not SingleInstanceMgt.GetSkipJobChecksForAdditionCalculation then begin
    // STOP KVS001.stw
      TestField(Blocked,false);
    // START KVS001.stw
    end;
    // STOP KVS001.stw

    OnAfterCheckGLAcc(Rec);
    */
    //end;

    var
        _KVS_: Boolean;
        SingleInstanceMgt: Codeunit "HISSingle Instance Mgt";
}

