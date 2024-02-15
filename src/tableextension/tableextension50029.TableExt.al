tableextension 50029 HIStableextension50029 extends "Purch. Rcpt. Header"
{
    // #1..104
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
    // 001 2021-11-05  stw                  Field "Document Archived" added
    //                         195          New Field 90000 "Job No. Filter" Code20
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS166  2020-12-17  DAKO   HIS166        New Field "Audit mandatory"
    fields
    {
        field(50077; "HISAudit mandatory"; Boolean)
        {
            Caption = 'Audit mandatory';
            DataClassification = ToBeClassified;
            Description = 'HIS166';
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("Purch. Rcpt. Header"."KVSPSAJob No." WHERE("KVSPSAJob No." = FIELD("KVSPSAJob No.")));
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

