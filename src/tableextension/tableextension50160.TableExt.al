tableextension 50160 "HISPSAPostedJobEvalTemplateLi" extends KVSPSAPostedJobEvalTemplateLi
{
    // #1..17
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     71           field 5 "Source Table": new option Forecast
    //                         74           field 5 "Source Table": new options Commitment,RcvdNotInv,NotInvRess
    //                         195          New Field 90000 "Job No. Filter" Code20
    //                         1210         new field: 50610 Addition Type (Option)
    fields
    {
        modify(SourceTable)
        {
            //Unsupported feature: Property Modification (OptionString) on ""Source Table"(Field 5)".

            Description = 'KVS Extended Option String with 4 new values';
            OptionCaption = 'G/L Entry,Job Entry,Job Account Entry,Advances,Evaluation Template,Order Amount,Evaluation Entry,Remaining Cost,AdvanceInvoice,Progress,Forecast,Commitment,Received Not Inv., Not Inv. Resource';
        }
        field(50610; "HISAddition Type"; Option)
        {
            Caption = 'Addition Type';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            OptionCaption = 'Normal,Level 1,Administration,Sales,Risk,Interest,Level 2,Total With Level 2';
            OptionMembers = Normal,"Level 1",Administration,Sales,Risk,Interest,"Level 2","Total With Level 2";
        }

    }
}
