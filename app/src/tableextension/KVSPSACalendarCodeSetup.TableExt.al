tableextension 50193 "HISKVSPSACalendar Code Setup" extends "KVSPSACalendar Code Setup"
{
    fields
    {
        field(50200; "HISSAP Region Code"; Code[10])
        {
            Caption = 'SAP Region Code';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
    }
}
