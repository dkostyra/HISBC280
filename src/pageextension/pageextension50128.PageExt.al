pageextension 50128 HISpageextension50128 extends "Get Receipt Lines"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-02  stw     904          New Field "Order No." added
    //                                      Hide order no according to doc. no.
    layout
    {
        addafter("Document No.")
        {
            field("HISOrder No."; "Order No.")
            {
                Description = 'KVS New';
                HideValue = OrderNoHideValue;
            }
        }
    }

    var
        _KVS_: Boolean;
        [InDataSet]
        OrderNoHideValue: Boolean;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        DocumentNoHideValue := false;
        DocumentNoOnFormat;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        // Start KVS001.LUDU
        OrderNoHideValue := false;
        // Stop KVS001.LUDU
        DocumentNoHideValue := false;
        DocumentNoOnFormat;
        */
        //end;


        //Unsupported feature: Code Modification on "DocumentNoOnFormat(PROCEDURE 19001080)".

        //procedure DocumentNoOnFormat();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not IsFirstDocLine then
          DocumentNoHideValue := true;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if not IsFirstDocLine then
          DocumentNoHideValue := true;
        // START KVS001.stw
        if not IsFirstDocLine then begin
          OrderNoHideValue := true;
        end;
        // STOP KVS001.stw
        */
        //end;
}

