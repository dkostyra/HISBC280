tableextension 50193 HIStableextension50193 extends "KVSPSACalendar Code Setup"
{
    // #1..11
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-15  stw     131          New Field: SAP Region Code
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

