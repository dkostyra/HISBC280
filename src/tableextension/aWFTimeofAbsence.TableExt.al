/*
// ToDo : awf New Fields
tableextension 50383 "HISaWF - Time of Absence" extends "aWF - Time of Absence"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     1116         New field 50000 "Replacement by" (Code 20)
    //                         1116         New field 50001 "Manually Changed" (Boolean)
    fields
    {
        field(50000; "HISReplacement by"; Code[20])
        {
            Caption = 'Replacement by';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "aWF - Employee".Code;

            trigger OnValidate()
            begin
                // START KVS001.stw
                if ("HISReplacement by" <> xRec."HISReplacement by") and
                   (CurrFieldNo = FieldNo("HISReplacement by"))
                then
                    "HISManually Changed" := true;
                // STOP KVS001.stw
            end;
        }
        field(50001; "HISManually Changed"; Boolean)
        {
            Caption = 'Manually Changed';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
    }
}
*/