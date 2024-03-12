tableextension 50211 "HISKVSPSA Work-Hour Template" extends "KVSPSA Work-Hour Template"
{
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
