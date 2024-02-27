tableextension 50023 "HISSales Shipment Header" extends "Sales Shipment Header"
{
    // #1..132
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
    //
    // ---------------------------------------------------------------
    // Hörmann Informationssysteme GmbH
    // ---------------------------------------------------------------
    // 001 2023-11-07  DAKO                 New Field "Company Location Code"
    fields
    {
        field(50011; "HISCompany Location Code"; Code[20])
        {
            Caption = 'Company Location Code';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
            TableRelation = "HISCompany Location".Code;
        }

        field(95001; "HISDocument Archived"; Boolean)
        {
            Caption = 'Document Archived';
            DataClassification = CustomerContent;
            Description = 'ECM';
            Editable = false;
        }
    }
    // keys
    // {
    //     key(Key1; "Document Archived")
    //     {
    //     }
    // }
}
