tableextension 50017 HIStableextension50017 extends "Company Information"
{
    // #1..68
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-05  stw     0131         Code added in: IBANError
    //                         251          new field 50000 "Certificate Picture" (BLOB)
    fields
    {
        field(50000; "HISCertificate Picture"; BLOB)
        {
            Caption = 'Certificate Picture';
            DataClassification = CustomerContent;
            SubType = Bitmap;
        }
    }

    //Unsupported feature: Variable Insertion (Variable: _KVS_) (VariableCollection) on "IBANError(PROCEDURE 12)".


    //Unsupported feature: Variable Insertion (Variable: SAPSingleInstaceMgtLoc) (VariableCollection) on "IBANError(PROCEDURE 12)".



    //Unsupported feature: Code Modification on "IBANError(PROCEDURE 12)".

    //procedure IBANError();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if not ConfirmManagement.ConfirmProcess(Text000,true) then
      Error('');
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    // START KVS001.stw
    if not SAPSingleInstaceMgtLoc.GetHideDialogForIBANCheck then begin
    // STOP KVS001.stw
      if not ConfirmManagement.ConfirmProcess(Text000,true) then
        Error('');
    // START KVS001.stw
    end;
    // STOP KVS001.stw
    */
    //end;
}

