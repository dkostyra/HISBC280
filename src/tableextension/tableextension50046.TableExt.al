tableextension 50046 "HISVAT Registration Log" extends "VAT Registration Log"
{
    // HIS.DAKO: LogDetail IF THEN ELSE Logic changed

    //Unsupported feature: Code Modification on "LogDetail(PROCEDURE 8)".

    //procedure LogDetail();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if not IsRequested and (ResponseValue = '') then
      exit;

    InitVATRegistrationLogDetailsFromRec(VATRegistrationLogDetails,FieldName,CurrentValue);

    if IsRequested then begin
      VATRegistrationLogDetails.Requested := VATRegistrationLogDetails."Current Value";
      if CurrentValue <> ResponseValue then
        VATRegistrationLogDetails.Response := CopyStr(ResponseValue,1,MaxStrLen(VATRegistrationLogDetails.Response));
    end else
      if ResponseValue <> '' then
        VATRegistrationLogDetails.Response := CopyStr(ResponseValue,1,MaxStrLen(VATRegistrationLogDetails.Response));

    if IsMatched or
       (VATRegistrationLogDetails."Current Value" = VATRegistrationLogDetails.Response) and
       (VATRegistrationLogDetails.Response <> '')
    #17..20
    TotalCount += 1;
    if VATRegistrationLogDetails.Status = VATRegistrationLogDetails.Status::Valid then
      ValidCount += 1;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..7
      //IF CurrentValue <> ResponseValue THEN      // HIS.DAKO-
      if CurrentValue <> ResponseValue then begin  // HIS.DAKO+
        VATRegistrationLogDetails.Response := CopyStr(ResponseValue,1,MaxStrLen(VATRegistrationLogDetails.Response));
      end else
        if ResponseValue <> '' then
          VATRegistrationLogDetails.Response := CopyStr(ResponseValue,1,MaxStrLen(VATRegistrationLogDetails.Response));
    end; // HIS.DAKO++
    #14..23
    */
    //end;
}
