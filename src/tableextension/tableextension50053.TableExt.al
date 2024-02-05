tableextension 50053 HIStableextension50053 extends "Purchases & Payables Setup"
{
    // #1..118
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     80           New Field 50300 "Cr. Purch. Ord. Perm. RoleID"
    //                         83           new field 50000 "Text Code for Purch.Spec." (Code20)
    //                         105          New Field 50400, Dummy Vendor No. (Code 20)
    //                         284          new fields 50900-50902, Show Workflows Order/Invoice/Credit Memo
    //                         283          New Field: No Document Posting wo. Job No.
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS013  2019-10-07  DAKO                 New Fields 50005 "Set Purchaser in Purch. Doc."
    //                                                         50006 "Initial Purchase Order Type"
    // 002 HIS073  2020-04-23  DAKO   100053484     New Field 50007 "Interdict Del. of Released PO"
    // 003 HIS100  2020-07-28  DAKO   100057739     New Field Archiving Purchase Invoices
    // 004 HIS141  2020-10-22  DAKO   HIS141        New Field "Use Item Decr. for CrossRef"
    // 005 HIS220  2021-03-04  DAKO   200044362     New field "Check Min. Order Value"
    // 006 HIS375  2022-01-14  DAKO   HIS375        New Field "Use Finish Entry"
    // 007 HIS479  2022-06-22  DAKO   200075237     New Field "Mail Address Order Conf."
    // 008 HIS     2022-10-05  DAKO                 New Field "Post released Documents only"
    // 009 HIS     2022-10-18  DAKO                 New Field "Vendor Filter"
    // 010 HIS     2023-02-28  DAKO                 New Field "Get Rcpt. Lines Order Compare"
    // 011 HIS     2023-05-16  DAKO                 New Field "Check Dimension on Post"
    // 012 HIS     2023-05-26  DAKO                 New Field "Archive Order on Release"
    // 013 HIS     2023-06-13  DAKO                 New Field "Req. create Order per Job"
    // 014 HIS     2023-07-06  DAKO                 New Fields "Check Dimension on Post", "Check Dim. Gen. Post. G Filter"
    // 015 HIS     2023-07-11  DAKO                 New Field "Skip VAT Reg.-No. Validation"
    // 016 HIS     2023-12-11  DAKO                 New Field "Always continue Workflow"
    fields
    {
        field(50000; "HISText Code for Purch. Spec."; Code[20])
        {
            Caption = 'Text Code for Purch.Spec.';
            DataClassification = CustomerContent;
            TableRelation = "Standard Text";
        }
        field(50001; "HISArchiving Purchase Invoice"; Boolean)
        {
            Caption = 'Archiving Purchase Invoice';
            DataClassification = CustomerContent;
        }
        field(50005; "HISSet Purchaser in Purch. Doc."; Boolean)
        {
            Caption = 'Set Purchaser in Purch. Doc.';
            DataClassification = CustomerContent;
            Description = 'HIS013.DAKO';
        }
        field(50006; "HISInitial Purchase Order Type"; Code[10])
        {
            Caption = 'Initial Purchase Order Type';
            DataClassification = CustomerContent;
            Description = 'HIS013.DAKO';
            TableRelation = KVSKBAPurchaseOrderType;
        }
        field(50007; "HISInterdict Del. of Released PO"; Boolean)
        {
            Caption = 'Interdict Del. of Released PO';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50008; "HISUse Item Descr. for CrossRef"; Boolean)
        {
            Caption = 'Item Description for Cross References';
            DataClassification = CustomerContent;
            Description = 'HIS141.DAKO';
        }
        field(50010; "HISNo Document Posting wo Job No."; Boolean)
        {
            Caption = 'No Document Posting without Job No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50020; "HISCheck Min. Order Value"; Option)
        {
            Caption = 'Check Min. Order Value';
            DataClassification = CustomerContent;
            Description = 'HIS220.DAKO';
            OptionCaption = ' ,Release,Finish Entry';
            OptionMembers = " ",Release,Finish;
        }
        field(50030; "HISUse Finish Entry"; Boolean)
        {
            Caption = 'Use Finish Entry for Documents';
            DataClassification = CustomerContent;
            Description = 'HIS375.DAKO';
        }
        field(50031; "HISAlways continue Workflow"; Boolean)
        {
            Caption = 'Always continue Workflow';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50040; "HISMail Address Order Conf."; Text[50])
        {
            Caption = 'Mail Address Order Conf.';
            DataClassification = CustomerContent;
            Description = 'HIS479.DAKO';
            ExtendedDatatype = EMail;
        }
        field(50050; "HISPost released Documents only"; Boolean)
        {
            Caption = 'Post released Documents only';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50060; "HISVendor Filter"; Text[250])
        {
            Caption = 'Vendor Filter';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50061; "HISSkip VAT Reg.-No. Validation"; Boolean)
        {
            Caption = 'Skip VAT Reg.-No. Validation';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50070; "HISGet Rcpt. Lines Order Compare"; Boolean)
        {
            Caption = 'Get Rcpt. Lines Order Compare';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50080; "HISCheck Dimension on Post"; Code[20])
        {
            Caption = 'Check Dimension on Post';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
            TableRelation = Dimension.Code;
        }
        field(50081; "HISCheck Dim. Gen. Post. G Filter"; Text[100])
        {
            Caption = 'Check Dim. Gen. Post. Grp. Filter';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50090; "HISArchive Order on Release"; Boolean)
        {
            Caption = 'Archive Order on Release';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50095; "HISReq. create Order per Job"; Boolean)
        {
            Caption = 'Req. create Order per Job';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50300; "HISCr. Purch. Quo. Perm. RoleID"; Code[20])
        {
            Caption = 'Create Purchase Quote Permission Set Role ID';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "Permission Set";
        }
        field(50301; "HISCr. Purch. Ord. Perm. RoleID"; Code[20])
        {
            Caption = 'Create Purchase Order Permission Set Role ID';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "Permission Set";
        }
        field(50302; "HISCr. Purch. Inv. Perm. RoleID"; Code[20])
        {
            Caption = 'Create Purchase Invoice Permission Set Role ID';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "Permission Set";
        }
        field(50303; "HISCr. Purch. CrMe. Perm. RoleID"; Code[20])
        {
            Caption = 'Create Purchase Credit Memo Permission Set Role ID';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "Permission Set";
        }
        field(50304; "HISCr. Purch. BlOrd. Perm. RoleID"; Code[20])
        {
            Caption = 'Create Purchase Blanket Order Permission Set Role ID';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "Permission Set";
        }
        field(50305; "HISCr. Purch. RetO. Perm. RoleID"; Code[20])
        {
            Caption = 'Create Purchase Return Order Permission Set Role ID';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "Permission Set";
        }
        field(50400; "HISDummy Vendor No."; Code[20])
        {
            Caption = 'Dummy Vendor No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = Vendor;
        }
        field(50900; "HISShow Workflows Order"; Boolean)
        {
            Caption = 'Show Workflows Order';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50901; "HISShow Workflows Invoice"; Boolean)
        {
            Caption = 'Show Workflows Invoice';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50902; "HISShow Workflows Credit Memo"; Boolean)
        {
            Caption = 'Show Workflows Credit Memo';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(71150; "Invoice Receipt Nos."; Code[20])
        {
            TableRelation = "No. Series";
            Description = 'GL';
            DataClassification = CustomerContent;
        }
    }
}

