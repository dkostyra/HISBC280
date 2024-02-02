tableextension 50025 HIStableextension50025 extends "Sales Invoice Header"
{
    // #1..179
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-20  stw     1594         Implemented ECM Back Again
    //                                      field and key Document Archived
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-05  stw     195          New Field 90000 "Job No. Filter" Code20
    // 
    // ---------------------------------------------------------------
    // Hörmann Informationssysteme GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS468  2022-09-03  DAKO    HIS468       New Field "Company Contact No."
    // 002 HIS     2023-11-07  DAKO                 New Field "Company Location Code"
    fields
    {
        field(50010; "HISCompany Contact No."; Code[20])
        {
            Caption = 'Company Contact No.';
            DataClassification = CustomerContent;
            Description = 'HIS468';
        }
        field(50011; "HISCompany Location Code"; Code[20])
        {
            Caption = 'Company Location Code';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
            TableRelation = "HISCompany Location".Code;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("Sales Invoice Header"."KVSPSAJob No." WHERE("KVSPSAJob No." = FIELD("KVSPSAJob No.")));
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

