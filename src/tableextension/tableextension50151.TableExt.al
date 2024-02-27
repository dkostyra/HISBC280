tableextension 50151 "HISKVSPSAPostedJobDocumentLine" extends "KVSPSAPosted Job Document Line"
{
    // #1..69
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-12  stw     195          New Field 90000 "Job No. Filter" Code20
    //                         1049         Insert new field 50003 "Total Gross Weight" (Decimal)
    fields
    {
        field(50003; "HISTotal Gross Weight"; Decimal)
        {
            Caption = 'Total gross weight';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }

    }
}
