page 5408907 "HISECMBridge Setup"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge ()
    // ------------------------------------------------------------------------------
    // Page for ECMBridge Addin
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
    // 000       2012-12-17  HAG/sr              Create page ...
    // 001       2013-07-02  HAG/kh              Group Personalization added
    // 002       2015-03-03  HAG/kh              Group Authentication addded
    // 003       2015-03-19  HAG/kh              Field "Fileplan Counter" added
    // 004       2015-10-08  HAG/kh              Field "Logon on NAV start" added
    // 005       2015-10-29  HAG/kh              Add Direct Access Feature
    // 006       2016-02-16  HAG/kh              Field "AllowDocumentsOnlyAtLeaveLevel" added
    // 007       2017-05-04  KVS/kh              Group Scan Defaults added
    // 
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
    // 001 2018-07-06  kha               Add "Chain Printing Index" to Personalisation
    // 002 2019-12-06  kha               Field added: "Enhanced Security"
    // 003 2019-12-13  kha               Field added: "Use Windows user"
    // 004 2019-12-17  kha               Groups for Archiving posted / unposted documents added
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-23  stw     1509         new field FieldMapInvLedgerEntriesQry and more (in new group "Fieldmappings Hörmann")
    // 002 2022-11-04  HHX24   HOER46-38    new field FieldMapAdvPlanContract
    // 003 2023-02-08  HHX60   HOER46-61     new Field 95014 FieldMapAdvPlanInvoice
    // 005 2023-02-16  HHX24   HOER46-24    new Field 95016 FieldMapGlobalSearch

    Caption = 'ECMBridge Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    PromotedActionCategories = 'New,Process,Report,Functions';
    SourceTable = "ECMBridge Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Archiving Active"; "Archiving Active")
                {
                }
                field(URL; URL)
                {
                }
                field("Enhanced Security"; "Enhanced Security")
                {
                }
                field("Primary Language"; "Primary Language")
                {
                }
                field("Company Name"; "Company Name")
                {
                }
                field(InstanceId; InstanceId)
                {
                    Visible = false;
                }
            }
            group(Authentication)
            {
                Caption = 'Authentication';
                field("NAV Authentication"; "NAV Authentication")
                {
                }
                field("Use Windows User"; "Use Windows User")
                {
                }
                field("Login on NAV Start"; "Login on NAV Start")
                {
                }
                field("NAV Authentication Simple"; "NAV Authentication Simple")
                {
                    Description = 'KVS New';
                    Enabled = "NAV Authentication";
                    ToolTip = 'This authentication uses the user specified here for authentication. An extended authorization configuration depending on the NAV user is not possible with this setting.';
                }
                field("NAV Authentication Simple User"; "NAV Authentication Simple User")
                {
                    Description = 'KVS New';
                    Enabled = "NAV Authentication Simple";
                }
            }
            group(Personalization)
            {
                Caption = 'Personalization';
                field("Archiving Image"; "Archiving Image")
                {
                    Visible = false;
                }
                field("Fileplan Expansion Level"; "Fileplan Expansion Level")
                {
                }
                field("Fileplan Counter"; "Fileplan Counter")
                {
                }
                field(AllowDocsOnlyAtLeaveLevel; AllowDocsOnlyAtLeaveLevel)
                {
                }
                field(DisassembleEMail; DisassembleEMail)
                {
                }
                field("Primary Key"; "Primary Key")
                {
                }
            }
            group("Document Processing")
            {
                Caption = 'Document Processing';
                field(InternalDocumentProcessing; InternalDocumentProcessing)
                {
                }
                field(PrintPath; PrintPath)
                {
                }
                field(DatabaseCode; DatabaseCode)
                {
                }
            }
            group("Scan Defaults")
            {
                Caption = 'Scan Defaults';
                field(ScanActive; ScanActive)
                {
                    Enabled = false;
                }
                field(ScanType; ScanType)
                {
                }
                field(ScanResolution; ScanResolution)
                {
                }
                field(ScanEnterFilename; ScanEnterFilename)
                {
                }
            }
            group("SAPERION Direct Access General")
            {
                Caption = 'SAPERION Direct Access General';
                field("SAPERION Direct Access Active"; "SAPERION Direct Access Active")
                {
                }
                field(License; License)
                {
                }
                field("Company Name Direct Access"; "Company Name Direct Access")
                {
                }
                field("Barcode Nos."; "Barcode Nos.")
                {
                }
                field("Document Nos."; "Document Nos.")
                {
                }
                field("Data Separator"; "Data Separator")
                {
                }
                field("Hide Structure Window"; "Hide Structure Window")
                {
                }
                field(PDFPath; PDFPath)
                {
                }
                field("CSF Path"; "CSF Path")
                {
                }
                field("Saperion Printer"; "Saperion Printer")
                {
                }
            }
            group("SAPERION Direct Access Document printing control")
            {
                Caption = 'SAPERION Direct Access Document printing control';
                field(ArchivePostedInvoice; ArchivePostedInvoice)
                {
                }
                field(FieldMapNoInv; FieldMapNoInv)
                {
                }
                field(ArchivePostedShipment; ArchivePostedShipment)
                {
                }
                field(FieldMapNoShip; FieldMapNoShip)
                {
                }
                field(ArchivePostedCrMemo; ArchivePostedCrMemo)
                {
                }
                field(FieldMapNoCrMemo; FieldMapNoCrMemo)
                {
                }
                field(ArchivePostedRetReceipt; ArchivePostedRetReceipt)
                {
                }
                field(FieldMapNoRetReceipt; FieldMapNoRetReceipt)
                {
                }
                field(FieldMapInvLedgerEntriesQry; FieldMapInvLedgerEntriesQry)
                {
                    Description = 'KVS NEw';
                }
            }
            group("Archiving posted documents")
            {
                Caption = 'Archiving posted documents';
                group(Sales)
                {
                    Caption = 'Sales';
                    field("Archive Posted Sales Invoice"; "Archive Posted Sales Invoice")
                    {
                        Caption = 'Archive Posted Sales Invoice';
                    }
                    field("Archive Post. Sal. Credit Memo"; "Archive Post. Sal. Credit Memo")
                    {
                        Caption = 'Archive Posted Sales Credit Memo';
                    }
                    field("Archive Posted Sales Shipment"; "Archive Posted Sales Shipment")
                    {
                        Caption = 'Archive Posted Sales Shipment';
                    }
                    field("Archive P.Sales Return Receipt"; "Archive P.Sales Return Receipt")
                    {
                        Caption = 'Archive Posted Sales Return Receipt';
                    }
                    field("Archive Issued Reminders"; "Archive Issued Reminders")
                    {
                        Caption = 'Archive Issued Reminders';
                    }
                }
                group(Service)
                {
                    Caption = 'Service';
                    field("Archive Service Posted Invoice"; "Archive Service Posted Invoice")
                    {
                        Caption = 'Archive Posted Service Invoice';
                    }
                    field("Archive Service Posted Cr.Memo"; "Archive Service Posted Cr.Memo")
                    {
                        Caption = 'Archive Posted Service Credit Memo';
                    }
                    field("Archive Service Posted Shipm."; "Archive Service Posted Shipm.")
                    {
                        Caption = 'Archive Posted Service Shipment';
                    }
                }
                group(Purchase)
                {
                    Caption = 'Purchase';
                    field("Archive Purch. Posted Invoice"; "Archive Purch. Posted Invoice")
                    {
                        Caption = 'Archive Posted Purch. Invoice';
                    }
                    field("Archive Purch. Posted Cr. Memo"; "Archive Purch. Posted Cr. Memo")
                    {
                        Caption = 'Archive Purch. Posted Credit Memo';
                    }
                    field("Archive Purch. Posted Receipt"; "Archive Purch. Posted Receipt")
                    {
                        Caption = 'Archive Purch. Posted Receipt';
                    }
                    field("Archive Post. Purch. Ret. Ship"; "Archive Post. Purch. Ret. Ship")
                    {
                        Caption = 'Archive Posted Purchase Return Shipment';
                    }
                    field("Archive Issued Del. Reminder"; "Archive Issued Del. Reminder")
                    {
                        Caption = 'Archive Issued Delivery Reminder';
                    }
                    field("Archive Posted Whse. Shipment"; "Archive Posted Whse. Shipment")
                    {
                        Caption = 'Archive Posted Whse. Shipment';
                    }
                }
            }
            group("Archiving unposted documents")
            {
                Caption = 'Archiving unposted documents';
                group(Control1000000072)
                {
                    Caption = 'Sales';
                    field("Archive Unp. Sales Quote"; "Archive Unp. Sales Quote")
                    {
                        Caption = 'Archive Unp. Sales Quote';
                    }
                    field("Archive Unp. Sales Order"; "Archive Unp. Sales Order")
                    {
                        Caption = 'Archive Unp. Sales Order';
                    }
                    field("Archive Sales Blanket Order"; "Archive Sales Blanket Order")
                    {
                        Caption = 'Archive Sales Blanket Order';
                    }
                    field("Archive Sales Return Order"; "Archive Sales Return Order")
                    {
                        Caption = 'Archive Sales Return Order';
                    }
                }
                group(Control1000000067)
                {
                    Caption = 'Service';
                    field("Archive Service Quote"; "Archive Service Quote")
                    {
                    }
                    field("Archive Service Order"; "Archive Service Order")
                    {
                    }
                }
                group(Control1000000064)
                {
                    Caption = 'Purchase';
                    field("Archive Unp. Purchase Quote"; "Archive Unp. Purchase Quote")
                    {
                        Caption = 'Archive Unp. Purchase Quote';
                    }
                    field("Archive Unp. Purchase Order"; "Archive Unp. Purchase Order")
                    {
                        Caption = 'Archive Unp. Purchase Order';
                    }
                    field("Archive Purch. Blanket Order"; "Archive Purch. Blanket Order")
                    {
                    }
                }
            }
            group("Fieldmappings Hörmann")
            {
                Caption = 'Fieldmappings Hörmann';
                field(FieldMapInvLedgerEntries; FieldMapInvLedgerEntries)
                {
                }
                field("Archive Post. Ledg. Entries"; "Archive Post. Ledg. Entries")
                {
                }
                field("Barcode Travel Document"; "Barcode Travel Document")
                {
                }
                field(FieldMapInvIncDoc; FieldMapInvIncDoc)
                {
                }
                field(FieldMapCrMemoIncDoc; FieldMapCrMemoIncDoc)
                {
                }
                field(FieldMapPurchInvPosting; FieldMapPurchInvPosting)
                {
                }
                field(FieldMapPurchCrMemoPosting; FieldMapPurchCrMemoPosting)
                {
                }
                field(FieldMapCustBarFlag; FieldMapCustBarFlag)
                {
                }
                field(FieldMapVendorBarFlag; FieldMapVendorBarFlag)
                {
                }
                field(FieldMapPurchPDFInvPosting; FieldMapPurchPDFInvPosting)
                {
                }
                field(FieldMapPurchPDFCMPosting; FieldMapPurchPDFCMPosting)
                {
                }
                field(FieldMapPurchPDFInvPosting2; FieldMapPurchPDFInvPosting2)
                {
                }
                field(FieldMapPurchPDFCMPosting2; FieldMapPurchPDFCMPosting2)
                {
                }
                field(FieldMapAdvPlanContract; FieldMapAdvPlanContract)
                {
                    Caption = 'FieldMap AdvPlan Contract';
                }
                field(FieldMapAdvPlanInvoice; FieldMapAdvPlanInvoice)
                {
                }
                field(FieldMapGlobalSearch; FieldMapGlobalSearch)
                {
                }
            }
            group("Group for role center")
            {
                Caption = 'Group for role center';
                Visible = false;
                part(Dropzone; Dropzone)
                {
                    Caption = 'Store in DMS';
                }
                part(QueryPart; HitlistByPart)
                {
                    Caption = 'DMS-Documents';
                }
                part(FilePlan; FilePlan)
                {
                    Caption = 'DMS-Documents - View Files';
                }
                part(ArchivingPart; ArchivingPart)
                {
                    Caption = 'Store in DMS';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("&Get ECM Setup")
                {
                    Caption = '&Get ECM Setup';
                    Image = GetSourceDoc;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        ECMBridge.GetECMSetup;
                    end;
                }
                action("Get Direct Access Setup")
                {
                    Caption = 'Get Direct Access Setup';
                    Image = GetSourceDoc;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        ECMBridge.GetSaperionSetup;
                    end;
                }
                action("Schema &Extension")
                {
                    Caption = 'Schema &Extension';
                    Image = RoutingVersions;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    RunObject = Page "DocType Translation";
                }
            }
        }
        area(navigation)
        {
            action("<Page ECMBridge Schema>")
            {
                Caption = '&Schema';
                Image = Link;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "ECMBridge Schema";
            }
            action("&Fieldmapping")
            {
                Caption = '&Fieldmapping';
                Image = SetupColumns;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                RunObject = Page "Fieldmapping List";
            }
            action("<Page Client AddIns>")
            {
                Caption = '&AddIns';
                Image = Worksheet;
                RunObject = Page "Control Add-ins";
            }
        }
    }

    trigger OnOpenPage()
    begin
        Reset;
        if not Get then begin
            Init;
            Insert;
        end;
    end;

    var
        ECMBridge: Codeunit ECMBridge;
}

