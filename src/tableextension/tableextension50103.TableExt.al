tableextension 50103 HIStableextension50103 extends "Return Shipment Header"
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
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("Return Shipment Header"."KVSPSAJob No." WHERE("KVSPSAJob No." = FIELD("KVSPSAJob No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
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

