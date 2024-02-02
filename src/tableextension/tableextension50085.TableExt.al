tableextension 50085 HIStableextension50085 extends "Purchase Header Archive"
{
    // #1..91
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     195          New Field 90000 "Job No. Filter" Code20
    //                         1530         Add new Fields (for transferfields)
    //                                       -5025857 Created by
    //                                       -5025858 Created on
    //                                       -5025859 Changed by
    //                                       -5025860 Changed on
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS006  2019-09-26  DAKO                 New Fields added:
    //                                              - 50010 aWF - Project No.
    //                                              - 50011 aWF - Responsibility Center
    // 002 HIS060  2020-03-17  DAKO    100050268    New Field "aWF Amount"
    // 003 HIS118  2020-09-01  DAKO    100059060    New Field "Invoice deleted by"
    // 003 HIS468  2022-08-02  DAKO    200077808    New Field "Company Contact No."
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
            AutoFormatType = 1;
            Caption = 'aWF - Amount';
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
        field(50020; "HISInvoice Deleted By"; Option)
        {
            Caption = 'Invoice Deleted By';
            Description = 'HIS118';
            OptionCaption = ' ,Deletion,Posting';
            OptionMembers = " ",Deletion,Posting;
        }
        field(50060; "HISShip-to Customer No."; Code[20])
        {
            Caption = 'Ship-to Customer No.';
            DataClassification = ToBeClassified;
            Description = 'HIS135';
            TableRelation = Customer;

            trigger OnValidate()
            var
                rCustomer: Record Customer;
            begin
            end;
        }
        field(50061; "HISShip-to Customer Address Code"; Code[10])
        {
            Caption = 'Ship-to Customer Address Code';
            DataClassification = ToBeClassified;
            Description = 'HIS135';
            TableRelation = "Ship-to Address".Code WHERE("Customer No." = FIELD("HISShip-to Customer No."));

            trigger OnValidate()
            var
                rShipToAddress: Record "Ship-to Address";
            begin
            end;
        }
        field(50062; "HISShip-to Vendor No."; Code[20])
        {
            Caption = 'Ship-to Vendor No.';
            DataClassification = ToBeClassified;
            Description = 'HIS135';
            TableRelation = Vendor;

            trigger OnValidate()
            var
                rVendor: Record Vendor;
            begin
            end;
        }
        field(50063; "HISShip-to Vendor Address Code"; Code[10])
        {
            Caption = 'Ship-to Vendor Address Code';
            DataClassification = ToBeClassified;
            Description = 'HIS135';
            TableRelation = "Order Address".Code WHERE("Vendor No." = FIELD("HISShip-to Vendor No."));

            trigger OnValidate()
            var
                rVendorOrderAddress: Record "Order Address";
            begin
            end;
        }
        field(50064; "HISCustomer Reference"; Code[30])
        {
            Caption = 'Customer Reference';
            DataClassification = ToBeClassified;
            Description = 'HIS146';
            TableRelation = "HISCustomer Reference"."Customer Reference No.";

            trigger OnLookup()
            var
                rJob: Record Job;
                rCustRef: Record "HISCustomer Reference";
                fCustRef: Page "HISCustomer References";
            begin
            end;
        }
        field(50065; "HISReceipt not later than"; Date)
        {
            Caption = 'Receipt not later than';
            DataClassification = ToBeClassified;
            Description = 'HIS399';
        }
        field(50077; "HISAudit mandatory"; Boolean)
        {
            Caption = 'Audit mandatory';
            DataClassification = ToBeClassified;
            Description = 'HIS166';
        }
        field(50078; "HISCompany Contact No."; Code[20])
        {
            Caption = 'Company Contact No.';
            DataClassification = CustomerContent;
            Description = 'HIS468';
        }
        field(50079; "HISBid Deadline"; Date)
        {
            Caption = 'Bid Deadline';
            DataClassification = ToBeClassified;
            Description = 'HIS';
        }
        field(50080; "HISVendor Quote No."; Text[30])
        {
            Caption = 'Vendor Quote No.';
            DataClassification = ToBeClassified;
            Description = 'HIS';
        }
        field(50100; "HISOrigin E-Mail Date"; DateTime)
        {
            Caption = 'Origin E-Mail Date';
            DataClassification = ToBeClassified;
            Description = 'HIS058';
        }
        field(50101; "HISOrigin E-Mail Subject"; Text[50])
        {
            Caption = 'Origin E-Mail Subject';
            DataClassification = ToBeClassified;
            Description = 'HIS058';
        }
        field(50105; "HISRemaining Pmt. Disc. Possible"; Decimal)
        {
            AutoFormatExpression = "Currency Code";
            AutoFormatType = 1;
            Caption = 'Remaining Pmt. Disc. Possible';
            DataClassification = ToBeClassified;
            Description = 'HIS087';
        }
        field(90000; "HISJob No. Filter"; Code[20])
        {
            CalcFormula = Lookup("Purchase Header Archive"."KVSPSAJob No." WHERE("KVSPSAJob No." = FIELD("KVSPSAJob No.")));
            Caption = 'Job No. Filter';
            Description = 'KVS001.stw';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5025857; "HISCreated by"; Code[50])
        {
            Caption = 'Created by';
            DataClassification = EndUserIdentifiableInformation;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5025858; "HISCreated on"; Date)
        {
            Caption = 'Created on';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
        field(5025859; "HISChanged by"; Code[50])
        {
            Caption = 'Changed by';
            DataClassification = EndUserIdentifiableInformation;
            Description = 'KVS001.stw';
            Editable = false;
            TableRelation = User."User Name";
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;
        }
        field(5025860; "HISChanged on"; Date)
        {
            Caption = 'Changed by';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            Editable = false;
        }
    }
}

