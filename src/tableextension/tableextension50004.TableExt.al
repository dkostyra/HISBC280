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
}
