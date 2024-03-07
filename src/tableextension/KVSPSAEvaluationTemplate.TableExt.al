tableextension 50156 "HISKVSPSAEvaluation Template" extends "KVSPSAEvaluation Template"
{
    // #1..19
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15          71           field 5 "Source Table": new option Forecast
    //                         74           field 5 "Source Table": new options Commitment,RcvdNotInv,NotInvRess
    //                         1210         new field: 50610 Addition Type (Option)
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS086  2020-05-26  DAKO                 New Field "Show in Job Evaluation"
    fields
    {
        modify(SourceTable)
        {
            //Unsupported feature: Property Modification (OptionString) on ""Source Table"(Field 5)".

            Description = 'KVS Extended Option String with 4 new values';
            OptionCaption = 'G/L Entry,Job Entry,Job Account Entry,Advances,Evaluation Template,Order Amount,Evaluation Entry,Remaining Cost,AdvanceInvoice,Progress,Forecast,Commitment,Received Not Inv.,Not Inv. Resource';
        }
        field(50000; "HISShow in Job Evaluation"; Boolean)
        {
            Caption = 'Show in Job Evaluation';
            DataClassification = CustomerContent;
            Description = 'HIS';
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
