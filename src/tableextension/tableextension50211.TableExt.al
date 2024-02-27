tableextension 50211 "HISKVSPSA Work-Hour Template" extends "KVSPSA Work-Hour Template"
{
    // #1..13
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     85           New Fields: "Default Start Time ZDE", "Default End Time ZDE"
    fields
    {
        field(50615; "HISDefault Start Time ZDE"; Time)
        {
            Caption = 'Default Start Time ZDE';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50616; "HISDefault End Time ZDE"; Time)
        {
            Caption = 'Default End Time ZDE';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
    }
}
