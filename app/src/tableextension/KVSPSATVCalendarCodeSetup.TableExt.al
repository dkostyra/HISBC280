tableextension 50193 "HISKVSPSATVCalendarCodeSetup" extends KVSPSATVCalendarCodeSetup
{
    fields
    {
        field(50200; "HISSAP Region Code"; Code[10])
        {
            Caption = 'SAP Region Code';
            DataClassification = CustomerContent;
        }
    }
}
