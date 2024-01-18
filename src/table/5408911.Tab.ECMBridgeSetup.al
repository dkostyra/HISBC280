table 5408911 "HISECMBridge Setup"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Setup Table for ECMBridge
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // HAG/kh    Klaus Haslach
    // KVS/kh    Klaus Haslach
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create table ...
    // 001       2013-07-02  HAG/kh              Fields 270, 280, 290 added
    // 002       2015-03-03  HAG/kh              Field 300 added
    // 003       2015-03-19  HAG/kh              Field 310 added
    // 004       2015-10-08  HAG/kh              Field 320 added
    // 005       2015-10-20  HAG/kh              SAPERION direct access added (Fields 500ff)
    // 006       2015-02-16  HAG/kh              Field 330 added
    // 007       2017-05-04  KVS/kh              Fields 340, 350, 360 (Desktop Scan defaults) added
    // 008       2018-03-14  HKL                 Move "Chain Printing Index" to ECM Bridge Standard
    //                                           New Functions:
    //                                           - ImportWatermarkPrimary
    //                                           - ImportWatermarkLinked
    //                                           - ImportBuisnesspaper
    //                                           - Import
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECMBRIDGE
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-07-06  kha               changed Fieldlength from 30 to 50: - 194 "Changed by"
    // 002 2018-08-29  kha               Field 840 "InstanceId'added
    //                                   New Functions:
    //                                   - GetInstanceId
    //                                   - SetInstanceId
    //                                   - IsInstanceIdValid
    // 003 2019-12-06  kha               Field 859 added: "Enhanced Security"
    // 004 2019-12-13  kha               Field 301 added: "Use Windows User"
    // 005 2019-12-17  kha               Fields 1110 .. 1141 added
    // 006 2020-02-25  kha               remove instance in Field InstanceId
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-16  stw                  New NAV Authentification
    //                         1097          new fields
    //                                       - 50000 EDI Purchase Shipment Nos.
    //                                       - 50001 EDI Purchase Invoice Nos.
    //                                       - 50002 Export Posted Sales Shipment
    //                                       - 50003 Export Posted Sales Invoice
    //                                       - 50004 Export Post. Sales Cr. Memo
    //                                       - 50005 Export Posted Purch. Invoice
    //                                       - 50006 Export Issued Reminders
    //                                       - 50007 NAV Authentication Simple
    //                                       - 50008 NAV Authentication Simple User
    //                                       - 61102 FieldMappingEDIFiles
    //                                       - 61103 ArchiveEDIFiles
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GMBH
    // ---------------------------------------------------------------
    // No. Date        DEV  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-10  DAKO (mr 1351)    new fields 5025850 FieldMapInvLedgerEntries
    //                                                50014 FieldMapInvLedgerEntriesQry
    //                                              5048752 Barcode Travel Document
    //                                              5048767 FieldMapCustBarFlag
    // 002 2021-11-19  DAKO ECM          new Field  5025851 Archive Post. Ledg. Entries
    // 003 2022-11-04  HHX24 HOER46-38   new Field 95013 FieldMapAdvPlanContract
    // 004 2023-02-08  HHX60 HOER46-61   new Field 95014 FieldMapAdvPlanInvoice
    // 005 2023-02-16  HHX24 HOER46-24   new Field 95015FieldMapGlobalSearch

    Caption = 'ECMBridge Setup';

    fields
    {
        field(10; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(20; "Archiving Active"; Boolean)
        {
            Caption = 'Archiving Active';

            trigger OnValidate()
            begin
                if ("Archiving Active") then begin
                    SetInstanceId;
                    Message(Text002);
                end;
            end;
        }
        field(70; URL; Text[250])
        {
            Caption = 'Server URL';

            trigger OnValidate()
            begin
                NavBridgeConnect := NavBridgeConnect.Connect(SessionManagement.CreateSession);
                NavBridgeConnect.ServerUrl := URL;
            end;
        }
        field(110; "Primary Language"; Code[10])
        {
            Caption = 'Primary Language';

            trigger OnLookup()
            begin
                if PAGE.RunModal(PAGE::"Windows Language", WinLan) = ACTION::LookupOK then
                    "Primary Language" := WinLan."Abbreviated Name";
            end;
        }
        field(194; "Changed by"; Text[50])
        {
            Caption = 'Changed by';
        }
        field(195; "Changed at"; Date)
        {
            Caption = 'Changed at';
        }
        field(196; "Changed on"; Time)
        {
            Caption = 'Changed um';
        }
        field(240; "Company Name"; Text[250])
        {
            Caption = 'Company Name';

            trigger OnValidate()
            begin
                NavBridgeConnect := NavBridgeConnect.Connect(SessionManagement.CreateSession);
                NavBridgeConnect.Client := "Company Name";
                NavBridgeConnect.ServerUrl := URL;
            end;
        }
        field(270; "Archiving Image"; Text[250])
        {
            Caption = 'Archiving Image';

            trigger OnValidate()
            begin
                if not Exists("Archiving Image") then
                    Error(Text001, "Archiving Image");
            end;
        }
        field(280; PrintPath; Text[250])
        {
            Caption = 'Printpath PDF';
        }
        field(290; "Fileplan Expansion Level"; Integer)
        {
            Caption = 'Fileplan Expansion Level';
            InitValue = 0;
        }
        field(300; "NAV Authentication"; Boolean)
        {
            Caption = 'Dynamics NAV Authentication';
        }
        field(301; "Use Windows User"; Boolean)
        {
            Caption = 'use windows user for logon';
            Description = '2.1.08';
        }
        field(310; "Fileplan Counter"; Boolean)
        {
            Caption = 'include counter in fileplan';
            InitValue = true;
        }
        field(320; "Login on NAV Start"; Boolean)
        {
            Caption = 'Login on client start';
        }
        field(330; AllowDocsOnlyAtLeaveLevel; Boolean)
        {
            Caption = 'allow documents only for leave nodes';
        }
        field(340; DisassembleEMail; Boolean)
        {
            Caption = 'Disassemble E-Mail';
        }
        field(350; ScanType; Option)
        {
            Caption = 'Document type';
            OptionCaption = 'black/white,greyscale,color';
            OptionMembers = bw,greyscale,color;
        }
        field(360; ScanResolution; Option)
        {
            Caption = 'Resolution';
            OptionCaption = '150,200,300,600';
            OptionMembers = "150","200","300","600";
        }
        field(370; ScanEnterFilename; Boolean)
        {
            Caption = 'individual filename';
        }
        field(380; ScanActive; Boolean)
        {
            Caption = 'Local scan feature activated';
        }
        field(500; "SAPERION Direct Access Active"; Boolean)
        {
        }
        field(510; "Barcode Nos."; Code[20])
        {
            Caption = 'Barcode numbers';
            TableRelation = "No. Series".Code;
        }
        field(520; "Document Nos."; Code[20])
        {
            Caption = 'Document numbers';
            TableRelation = "No. Series".Code;
        }
        field(530; "Data Separator"; Text[250])
        {
            Caption = 'Data separator';
        }
        field(540; "Hide Structure Window"; Boolean)
        {
            Caption = 'Hide structure window';
        }
        field(550; "CSF Path"; Text[250])
        {
            Caption = ' CSF Verzeichnis';
        }
        field(600; ArchivePostedInvoice; Boolean)
        {
            Caption = 'Archiving posted sales invoice';
        }
        field(610; ArchivePostedShipment; Boolean)
        {
            Caption = 'Archiving posted sales shipment';
        }
        field(620; ArchivePostedCrMemo; Boolean)
        {
            Caption = 'Archiving posted sales credit memo';
        }
        field(630; ArchivePostedRetReceipt; Boolean)
        {
            Caption = 'Archiving posted return receipt';
        }
        field(700; FieldMapNoInv; Integer)
        {
            Caption = 'Fieldmapping no. post. invoice';
            TableRelation = "Fieldmapping Header"."Entry No." WHERE ("Schema Type" = CONST (SAPERION),
                                                                     "Action Object" = CONST (Report));
        }
        field(710; FieldMapNoShip; Integer)
        {
            Caption = 'Fieldmapping no. post. shipment';
            TableRelation = "Fieldmapping Header"."Entry No." WHERE ("Schema Type" = CONST (SAPERION),
                                                                     "Action Object" = CONST (Report));
        }
        field(720; FieldMapNoCrMemo; Integer)
        {
            Caption = 'Fieldmapping no. post. cr. memo';
            TableRelation = "Fieldmapping Header"."Entry No." WHERE ("Schema Type" = CONST (SAPERION),
                                                                     "Action Object" = CONST (Report));
        }
        field(730; FieldMapNoRetReceipt; Integer)
        {
            Caption = 'Fieldmapping no. post. return receipt';
            TableRelation = "Fieldmapping Header"."Entry No." WHERE ("Schema Type" = CONST (SAPERION),
                                                                     "Action Object" = CONST (Report));
        }
        field(740; FieldMapNoDropSH; Integer)
        {
            Caption = 'Fieldmapping no. sales header';
            TableRelation = "Fieldmapping Header"."Entry No." WHERE ("Schema Type" = CONST (SAPERION),
                                                                     "Action Object" = CONST (Report));
        }
        field(750; FieldMapNoDropCont; Integer)
        {
            Caption = 'Fieldmapping no. contacts';
            TableRelation = "Fieldmapping Header"."Entry No." WHERE ("Schema Type" = CONST (SAPERION),
                                                                     "Action Object" = CONST (Report));
        }
        field(760; FieldMapNoDropCust; Integer)
        {
            Caption = 'Fieldmapping no. customers';
            TableRelation = "Fieldmapping Header"."Entry No." WHERE ("Schema Type" = CONST (SAPERION),
                                                                     "Action Object" = CONST (Report));
        }
        field(770; FieldMapNoDropPH; Integer)
        {
            Caption = 'Fieldmapping no. purchase header';
            TableRelation = "Fieldmapping Header"."Entry No." WHERE ("Schema Type" = CONST (SAPERION),
                                                                     "Action Object" = CONST (Report));
        }
        field(780; "Saperion Printer"; Text[250])
        {
            Caption = 'Saperion Printer';
        }
        field(790; PDFPath; Text[250])
        {
            Caption = 'PDF Output path';
        }
        field(800; "Company Name Direct Access"; Text[250])
        {
            Caption = 'Company Name Archive';
        }
        field(810; License; Text[250])
        {
        }
        field(820; DatabaseCode; Code[2])
        {
            Caption = 'Database code';
            InitValue = 'LP';
        }
        field(830; InternalDocumentProcessing; Boolean)
        {
            Caption = 'Internal document processing';
            InitValue = false;
        }
        field(840; InstanceId; Text[250])
        {
        }
        field(850; "Enhanced Security"; Boolean)
        {
            Caption = 'enhanced security';
            Description = '1006';
            InitValue = true;
        }
        field(910; "Chain Printing Index"; Integer)
        {
            Caption = 'Chain Printing Index';
            TableRelation = "ECMBridge Schema Field"."No.";
        }
        field(1010; "Watermark for Primary"; BLOB)
        {
            Caption = 'DocumentId of Watermark für Primary Document';
        }
        field(1011; "Watermark for Linked"; BLOB)
        {
            Caption = 'DocumentId of Watermark für Linked Document';
        }
        field(1012; "Business Paper"; BLOB)
        {
            Caption = 'DocumentId of Business Paper';
        }
        field(1013; "Delete Print Log"; Boolean)
        {
            Caption = 'Delte print log';
        }
        field(1110; "Archive Posted Sales Shipment"; Option)
        {
            Caption = 'Archive Posted Sales Shipment';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1111; "Archive P.Sales Return Receipt"; Option)
        {
            Caption = 'Archive Posted Sales Return Receipt';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1112; "Archive Posted Sales Invoice"; Option)
        {
            Caption = 'Archive Posted Sales Invoice';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1113; "Archive Post. Sal. Credit Memo"; Option)
        {
            Caption = 'Archive Posted Sales Credit Memo';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1114; "Archive Post. Purch. Ret. Ship"; Option)
        {
            Caption = 'Archive Posted Purchase Return Shipment';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1115; "Archive Unp. Sales Quote"; Option)
        {
            Caption = 'Archive Unp. Sales Quote';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1116; "Archive Unp. Sales Order"; Option)
        {
            Caption = 'Archive Unp. Sales Order';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1117; "Archive Unp. Purchase Quote"; Option)
        {
            Caption = 'Archive Unp. Purchase Quote';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1118; "Archive Unp. Purchase Order"; Option)
        {
            Caption = 'Archive Unp. Purchase Order';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1119; "Archive Issued Reminders"; Option)
        {
            Caption = 'Archive Issued Reminders';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1120; "Archive Service Contract Quote"; Option)
        {
            Caption = 'Archive Service Contract Quote';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1121; "Archive Service Contract"; Option)
        {
            Caption = 'Archive Service Contract';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1122; "Archive Service Quote"; Option)
        {
            Caption = 'Archive Service Quote';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1123; "Archive Service Order"; Option)
        {
            Caption = 'Archive Service Order';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1124; "Archive Service Posted Invoice"; Option)
        {
            Caption = 'Archive Service Posted Invoice';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1125; "Archive Service Posted Cr.Memo"; Option)
        {
            Caption = 'Archive Service Posted Credit Memo';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1126; "Archive Service Posted Shipm."; Option)
        {
            Caption = 'Archive Service Posted Shipment';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1127; "Archive Sales Pro Forma"; Option)
        {
            Caption = 'Archive Sales Pro Forma';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1128; "Archive Sales Blanket Order"; Option)
        {
            Caption = 'Archive Sales Blanket Order';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1129; "Archive Sales Return Order"; Option)
        {
            Caption = 'Archive Sales Return Order';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1130; "Archive Purch. Posted Invoice"; Option)
        {
            Caption = 'Archive Purch. Posted Invoice';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1131; "Archive Purch. Posted Cr. Memo"; Option)
        {
            Caption = 'Archive Purch. Posted Credit Memo';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1132; "Archive Purch. Blanket Order"; Option)
        {
            Caption = 'Archive Purch. Blanket Order';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1133; "Archive Purch. Return Order"; Option)
        {
            Caption = 'Archive Purch. Return Order';
            OptionCaption = 'never,when printed';
            OptionMembers = No,OnPrint;
        }
        field(1134; "Archive Purch. Posted Receipt"; Option)
        {
            Caption = 'Archive Purch. Posted Receipt';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1135; "Archive Issued Del. Reminder"; Option)
        {
            Caption = 'Archive Issued Delivery Reminder';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1136; "Archive Posted Whse. Shipment"; Option)
        {
            Caption = 'Archive Posted Whse. Shipment';
            OptionCaption = 'never,when printed,when posted';
            OptionMembers = No,OnPrint,OnPost;
        }
        field(1140; "ErrorMessage e-mail-Adress"; Text[30])
        {
            Caption = 'ErrorMessage e-mail-Adress';
            Description = 'where to send error messages caused by Archiving posted Sales Doc. Job.';
        }
        field(1141; "Send ErrorMess. e-mail-Adress"; Text[30])
        {
            Caption = 'Send ErrorMess. e-mail-Adress';
            Description = 'sending e-mail adress of the error messages';
        }
        field(50000; "EDI Purchase Shipment Nos."; Code[10])
        {
            Caption = 'EDI Purchase Shipment Nos.';
            Description = 'KVS001.stw';
            TableRelation = "No. Series";
        }
        field(50001; "EDI Purchase Invoice Nos."; Code[10])
        {
            Caption = 'EDI Purchase Invoice Nos.';
            Description = 'KVS001.stw';
            TableRelation = "No. Series";
        }
        field(50002; "Export Posted Sales Shipment"; Boolean)
        {
            Caption = 'Export Posted Sales Shipment';
            Description = 'KVS001.stw';
        }
        field(50003; "Export Posted Sales Invoice"; Boolean)
        {
            Caption = 'Export Posted Sales Invoice';
            Description = 'KVS001.stw';
        }
        field(50004; "Export Post. Sales Cr. Memo"; Boolean)
        {
            Caption = 'Export Posted Sales Credit Memo';
            Description = 'KVS001.stw';
        }
        field(50005; "Export Posted Purch. Invoice"; Boolean)
        {
            Caption = 'Export Posted Purch. Invoice';
            Description = 'KVS001.stw';
        }
        field(50006; "Export Issued Reminders"; Boolean)
        {
            Caption = 'Export Issued Reminders';
            Description = 'KVS001.stw';
        }
        field(50007; "NAV Authentication Simple"; Boolean)
        {
            Caption = 'NAV Authentication Simple';
            Description = 'KVS001.stw';
        }
        field(50008; "NAV Authentication Simple User"; Text[50])
        {
            Caption = 'NAV Authentication Simple User';
            Description = 'KVS001.stw';
        }
        field(50014; FieldMapInvLedgerEntriesQry; Integer)
        {
            Caption = 'FieldMap Leistungsnachweis query';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO ECM Merge';
            TableRelation = "Fieldmapping Header"."Entry No." WHERE ("Schema Type" = CONST (ECMBridge),
                                                                     "Action Type" = CONST (Query),
                                                                     "Action Object" = CONST (Index));
        }
        field(61102; FieldMappingEDIFiles; Integer)
        {
            Caption = 'Field Mapping EDI Files';
            Description = 'KVS001.stw';
            TableRelation = "Fieldmapping Header"."Entry No." WHERE ("Action Type" = CONST (Archive),
                                                                     "Schema Type" = CONST (ECMBridge));
        }
        field(61103; ArchiveEDIFiles; Boolean)
        {
            Caption = 'Archive EDI Files';
            Description = 'KVS001.stw';
        }
        field(95000; FieldMapInvLedgerEntries; Integer)
        {
            Caption = 'FieldMap Inv. Ledger Entries';
            DataClassification = ToBeClassified;
            TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(95001; "Archive Post. Ledg. Entries"; Boolean)
        {
            Caption = 'Archive post. Ledg. Entries';
            DataClassification = ToBeClassified;
        }
        field(95002; "Barcode Travel Document"; Code[10])
        {
            Caption = 'Barcode Travel Document';
            DataClassification = ToBeClassified;
            TableRelation = "No. Series";
        }
        field(95003; FieldMapInvIncDoc; Integer)
        {
            Caption = 'FieldMap. inc. Invoices';
            DataClassification = ToBeClassified;
        }
        field(95004; FieldMapCrMemoIncDoc; Integer)
        {
            Caption = 'FieldMap inc. CrMemo';
            DataClassification = ToBeClassified;
        }
        field(95005; FieldMapPurchInvPosting; Integer)
        {
            Caption = 'FieldMap. posting Purchase Invoices';
            DataClassification = ToBeClassified;
            TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(95006; FieldMapPurchCrMemoPosting; Integer)
        {
            Caption = 'FieldMap post. purchase Cr.Memo';
            DataClassification = ToBeClassified;
            TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(95007; FieldMapCustBarFlag; Integer)
        {
            Caption = 'FieldMapCustomer Barcode Flag';
            DataClassification = ToBeClassified;
            TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(95008; FieldMapVendorBarFlag; Integer)
        {
            Caption = 'FieldMap Vendor Barcode Flag';
            DataClassification = ToBeClassified;
            TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(95009; FieldMapPurchPDFInvPosting; Integer)
        {
            Caption = 'FieldMap. posting Purchase PDF Invoices';
            DataClassification = ToBeClassified;
            TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(95010; FieldMapPurchPDFCMPosting; Integer)
        {
            Caption = 'FieldMap. posting Purchase PDF Credit Memos';
            DataClassification = ToBeClassified;
            TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(95011; FieldMapPurchPDFInvPosting2; Integer)
        {
            Caption = 'FieldMap. posting Purchase PDF Invoices2';
            DataClassification = ToBeClassified;
            TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(95012; FieldMapPurchPDFCMPosting2; Integer)
        {
            Caption = 'FieldMap. posting Purchase PDF Credit Memos2';
            DataClassification = ToBeClassified;
            TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(95013; FieldMapAdvPlanContract; Integer)
        {
            Caption = 'FieldMap AdvPlan Contract';
            DataClassification = CustomerContent;
            TableRelation = "Fieldmapping Header" WHERE ("Action Type" = CONST (Archive),
                                                         "Action Object" = CONST (Index),
                                                         "Table ID" = CONST (67420));
        }
        field(95014; FieldMapAdvPlanInvoice; Integer)
        {
            Caption = 'FieldMap AdvPlan Invoice';
            DataClassification = CustomerContent;
            TableRelation = "Fieldmapping Header" WHERE ("Action Type" = CONST (Archive),
                                                         "Action Object" = CONST (Index),
                                                         "Table ID" = CONST (67420));
        }
        field(95015; FieldMapGlobalSearch; Integer)
        {
            Caption = 'Fieldmapping global search';
            DataClassification = CustomerContent;
            TableRelation = "Fieldmapping Header" WHERE ("Action Type" = CONST (Query),
                                                         "Action Object" = CONST (Index),
                                                         "Table ID" = CONST (167));
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        LogChanges;
    end;

    trigger OnModify()
    begin
        LogChanges;
    end;

    trigger OnRename()
    begin
        LogChanges;
    end;

    var
        WinLan: Record "Windows Language";
        [RunOnClient]
        NavBridgeConnect: DotNet Connect;
        Text001: Label 'The Imagefile %1 doesn''t exist';
        SessionManagement: Codeunit "ECMBridge Session Management";
        Text002: Label 'Please check tenantname. If worng, archiving will be incorrect';

    [Scope('Internal')]
    procedure LogChanges()
    begin
        "Changed by" := CopyStr(UserId, 1, 50);
        "Changed at" := Today;
        "Changed on" := Time;
        Modify;
    end;

    [Scope('Internal')]
    procedure ImportWatermarkPrimary()
    var
        tempBlobLoc: Record TempBlob temporary;
    begin
        Import(tempBlobLoc);
        "Watermark for Primary" := tempBlobLoc.Blob;
        Modify;
    end;

    [Scope('Internal')]
    procedure ImportWatermarkLinked()
    var
        tempBlobLoc: Record TempBlob temporary;
    begin
        Import(tempBlobLoc);
        "Watermark for Linked" := tempBlobLoc.Blob;
        Modify;
    end;

    [Scope('Internal')]
    procedure ImportBuisnesspaper()
    var
        tempBlobLoc: Record TempBlob temporary;
    begin
        Import(tempBlobLoc);
        "Business Paper" := tempBlobLoc.Blob;
        Modify;
    end;

    local procedure Import(var tempBlobVar: Record TempBlob temporary)
    var
        fileManagementLoc: Codeunit "File Management";
    begin
        tempBlobVar.Init;
        tempBlobVar.Insert;
        fileManagementLoc.BLOBImport(tempBlobVar, '*');
    end;

    local procedure GetInstanceId(): Text
    var
        ActiveSession: Record "Active Session";
        Text: Text;
    begin
        ActiveSession.SetRange("Server Instance ID", ServiceInstanceId);
        ActiveSession.SetRange("Session ID", SessionId);
        ActiveSession.FindFirst;
        Text := CompanyName + ' - ' + ActiveSession."Database Name";
        if StrLen(Text) > 250 then
            exit(CopyStr(Text, 1, 250));
        exit(Text)
    end;

    [Scope('Internal')]
    procedure SetInstanceId()
    begin
        InstanceId := GetInstanceId;
    end;

    [Scope('Internal')]
    procedure IsInstanceIdValid(): Boolean
    begin
        exit(InstanceId = GetInstanceId);
    end;
}

