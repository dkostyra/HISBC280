pageextension 50157 HISpageextension50157 extends "My Jobs"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     111          Add Columns
    //                                      - Quote Value (LCY)
    //                                      - Usage Cost (LCY)
    layout
    {
        addafter("Exclude from Business Chart")
        {
            field(HISQuoteValue; QuoteValue)
            {
                AutoFormatExpression = '';
                AutoFormatType = 1;
                Caption = 'Quote Value (LCY)';
                Description = 'KVS New';
                Editable = false;
            }
        }
    }

    var
        _KVS_: Integer;
        QuoteValue: Decimal;


        //Unsupported feature: Code Modification on "GetJob(PROCEDURE 2)".

        //procedure GetJob();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Clear(Job);

        if Job.Get("Job No.") then begin
          Description := Job.Description;
          Status := Job.Status;
          "Bill-to Name" := Job."Bill-to Name";
          "Percent Completed" := Job.PercentCompleted;
          "Percent Invoiced" := Job.PercentInvoiced;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        Clear(Job);
        // START KVS001.stw
        Job.SetAutoCalcFields("Usage Cost (LCY)");
        QuoteValue := 0;
        // STOP KVS001.stw
        #2..8
          // START KVS001.stw
          QuoteValue := Job."Quote Value (LCY)";
          // STOP KVS001.stw
        end;
        */
        //end;
}

