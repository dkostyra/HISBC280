tableextension 50409 HIStableextension50409 extends "CDC Approval Sharing (Comp.)"
{
    // There is a bug in NAV 2009 RTC which prevent cross company lookup from working using CHANGECOMPANY on a record. This effect lookup
    // from LookupUserID. For details see comment in Page 6086061 - Continia User Setup by Company.
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw     709          Change Table Caption (Unique Captions)
    Caption = 'Approval Sharing (Comp.) (CDC)';
    Description = 'KVS: Table Caption Unique';
}

