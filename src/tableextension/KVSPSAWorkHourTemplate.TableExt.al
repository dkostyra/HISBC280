#pragma warning disable AL0520 // TODO: - Delete After Migration
tableextension 50211 "HISKVSPSA Work-Hour Template" extends "KVSPSA Work-Hour Template"
#pragma warning restore AL0520 // TODO: - Delete After Migration
{
    fields
    {
        field(50615; "HISDefault Start Time ZDE"; Time)
        {
            Caption = 'Default Start Time ZDE';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Will be replaced by the Standard Work-Hour Template';
            ObsoleteState = Pending;
            ObsoleteTag = '23.2';
        }
        field(50616; "HISDefault End Time ZDE"; Time)
        {
            Caption = 'Default End Time ZDE';
            DataClassification = CustomerContent;
            ObsoleteReason = 'Will be replaced by the Standard Work-Hour Template';
            ObsoleteState = Pending;
            ObsoleteTag = '23.2';
        }
    }
}