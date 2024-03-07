pageextension 50244 "HISKVSPSAZDE Date Picker" extends "KVSPSAZDE Date Picker"
{
    // #1..42
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     179          Calculate Net capacity

    //Unsupported feature: Code Modification on "SetDateStyle(PROCEDURE 5025862)".

    //procedure SetDateStyle();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    // START PSA003.stw
    // getJobSetup;
    // STOP PSA003.stw
    #4..11
    Resource.SetFilter("Date Filter",'%1',DatePar);
    // START PSA003.stw
    // Resource.CALCFIELDS("Time Qty.");
    Resource.CalcFields("Time Qty.","ZDE Header Exists","Released ZDE Header Exists","Posted ZDE Header Exists",Capacity);
    // STOP PSA003.stw
    if (Resource."Time Qty." <> 0) or
       // START PSA003.stw
    #19..41
    // START PSA003.stw
    // Resource.CALCFIELDS(Capacity);
    // STOP PSA003.stw
    if Resource.Capacity <> 0 then begin
      MarkDate(DatePar,JobSetup."Style Missing ZDE",AbsenceColorLoc,OutsideDate = DatePar,C_PSA_MissingTxt);
      exit;
    end;

    MarkDate(DatePar,JobSetup."Style Neutral",AbsenceColorLoc,OutsideDate = DatePar,C_PSA_FreeDayTxt);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..14
    // START KVS001.stw
    // Resource.CALCFIELDS("Time Qty.","ZDE Header Exists","Released ZDE Header Exists","Posted ZDE Header Exists",Capacity);
    Resource.CalcFields("Time Qty.","ZDE Header Exists","Released ZDE Header Exists","Posted ZDE Header Exists",Capacity,"Absence Qty.");
    // STOP KVS001.stw
    #16..44
    // START KVS001.stw
    // IF Resource.Capacity <> 0 THEN BEGIN
    if Resource.Capacity - Resource."Absence Qty." > 0 then begin
    // STOP KVS001.stw
    #46..50
    */
    //end;
}
