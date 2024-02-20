tableextension 50031 HIStableextension50031 extends "Purch. Inv. Header"
{
    // #1..148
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
    // 001 HIS006  2019-09-26  DAKO                 New Fields added:
    //                                              - 50010 aWF - Project No.
    //                                              - 50011 aWF - Responsibility Center
    // 002 HIS058  2020-02-04  DAKO   100050264     New Fields "Origin E-Mail Date", "Origin E-Mail Subject"
    // 003 HIS060  2020-03-17  DAKO   100050268     New Field "aWF Amount"
    // 004 HIS146  2020-10-29  DAKO   HIS146        New Fields "aWF Work Package Code", aWF Part Project Leader", "HISCustomer Reference"
    // 005 HIS166  2020-12-17  DAKO   HIS166        New Field "Audit mandatory"
    // 006 HIS468  2022-08-02  DAKO   200077808     New Field "Company Contact No."
    // 007 HIS     2023-12-12  DAKO                 New Field "Order No. Calculated"
    fields
    {
        field(50010; "HISaWF - Project No."; Code[20])
        {
            Caption = 'aWF - Project No.';
            DataClassification = CustomerContent;
            Description = 'HIS006';
            TableRelation = Job;
        }
        field(50011; "HISaWF - Responsibility Center"; Code[10])
        {
            Caption = 'aWF - Responsibility Center';
            DataClassification = CustomerContent;
            Description = 'HIS006';
            TableRelation = "Responsibility Center";
        }
        field(50012; "HISaWF Amount"; Decimal)
        {
            AutoFormatExpression = '';
            AutoFormatType = 1;
            Caption = 'aWF Amount';
            DataClassification = CustomerContent;
            Description = 'HIS060';
            Editable = false;
        }
        field(50013; "HISaWF Status Code"; Integer)
        {
            Caption = 'aWF Status Code';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50014; "HISaWF Status Name"; Text[30])
        {
            Caption = 'aWF Status Name';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50015; "HISaWF Work Package Code"; Code[20])
        {
            Caption = 'aWF Work Package Code';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50016; "HISaWF Part Project Leader"; Code[20])
        {
            Caption = 'aWF Part Project Leader';
            DataClassification = CustomerContent;
            Description = 'HIS145';
            Editable = false;
        }
        field(50017; "HISaWF Archive"; Boolean)
        {
            Caption = 'aWF Archive';
            DataClassification = CustomerContent;
            Description = 'HIS196';
        }
        field(50064; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
            Description = 'HIS146';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";
        }
        field(50065; "HISOrder No. Calculated"; Code[20])
        {
            CalcFormula = lookup("Purch. Inv. Line"."Order No." where("Document No." = field("No."),
                                                                       "Order No." = filter(<> '')));
            Caption = 'Order No. Calculated';
            Description = 'HIS';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50077; "HISAudit Mandatory"; Boolean)
        {
            Caption = 'Audit Mandatory';
            DataClassification = CustomerContent;
            Description = 'HIS166';
        }
        field(50078; "HISCompany Contact No."; Code[20])
        {
            Caption = 'Company Contact No.';
            DataClassification = CustomerContent;
            Description = 'HIS468';
        }
        field(50100; "HISOrigin E-Mail Date"; DateTime)
        {
            Caption = 'Origin E-Mail Date';
            DataClassification = CustomerContent;
            Description = 'HIS058';
            Editable = false;
        }
        field(50101; "HISOrigin E-Mail Subject"; Text[50])
        {
            Caption = 'Origin E-Mail Subject';
            DataClassification = CustomerContent;
            Description = 'HIS058';
            Editable = false;
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = lookup("Purch. Inv. Header"."KVSPSAJob No." where("KVSPSAJob No." = field("KVSPSAJob No.")));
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
        field(95002; HISBarcode; Text[30])
        {
            Caption = 'Bar Code';
            DataClassification = CustomerContent;
        }
    }
    // keys
    // {
    //     key(Key1; "Document Archived")
    //     {
    //     }
    // }
}
