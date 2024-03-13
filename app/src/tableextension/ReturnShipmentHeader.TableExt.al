tableextension 50103 "HISReturn Shipment Header" extends "Return Shipment Header"
{
    // #1..78
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-20  stw     1594         Implemented ECM Back Again
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  stw     195          New Field 90000 "Job No. Filter" Code20
    fields
    {
        field(95001; "HISDocument Archived"; Boolean)
        {
            Caption = 'Document Archived';
            DataClassification = CustomerContent;
            Description = 'ECM';
        }
    }
    // keys
    // {
    //     key(Key1; "Document Archived")
    //     {
    //     }
    // }
}
