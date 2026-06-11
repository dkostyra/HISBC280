// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 09.06.2026  AnMa    200186187   Steuerung Benutzersperre DC Dokument
tableextension 50053 HISPurchasesPayablesSetup extends "Purchases & Payables Setup"
{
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
        field(50005; HISSetPurchaserinPurchDoc; Boolean)
        {
            Caption = 'Set Purchaser in Purch. Doc.';
            DataClassification = CustomerContent;
        }
        field(50006; "HISInitial Purchase Order Type"; Code[10])
        {
            Caption = 'Initial Purchase Order Type';
            DataClassification = CustomerContent;
            TableRelation = KVSKBAPurchaseOrderType;
        }
        field(50007; HISInterdictDelofReleasedPO; Boolean)
        {
            Caption = 'Interdict Del. of Released PO';
            DataClassification = CustomerContent;
        }
        field(50008; HISUseItemDescrforCrossRef; Boolean)
        {
            Caption = 'Item Description for Cross References';
            DataClassification = CustomerContent;
        }
        field(50010; HISNoDocumentPostingwoJobNo; Boolean)
        {
            Caption = 'No Document Posting without Job No.';
            DataClassification = CustomerContent;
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
        }
        field(50031; "HISAlways continue Workflow"; Boolean)
        {
            Caption = 'Always continue Workflow';
            DataClassification = CustomerContent;
        }
        field(50032; "HISaWF Status Restart"; Integer)
        {
            Caption = 'aWF Status Restart';
            DataClassification = CustomerContent;
        }
        field(50040; "HISMail Address Order Conf."; Text[50])
        {
            Caption = 'Mail Address Order Conf.';
            DataClassification = CustomerContent;
            ExtendedDatatype = EMail;
        }
        field(50050; HISPostreleasedDocumentsonly; Boolean)
        {
            Caption = 'Post released Documents only';
            DataClassification = CustomerContent;
        }
        field(50060; "HISVendor Filter"; Text[250])
        {
            Caption = 'Vendor Filter';
            DataClassification = CustomerContent;
        }
        field(50061; HISSkipVATRegNoValidation; Boolean)
        {
            Caption = 'Skip VAT Reg.-No. Validation';
            DataClassification = CustomerContent;
        }
        field(50062; HISSkipExpReceipDateValidation; Boolean)
        {
            Caption = 'Skip Expected Receipt Date Validation';
            DataClassification = CustomerContent;
        }
        field(50070; HISGetRcptLinesOrderCompare; Boolean)
        {
            Caption = 'Get Rcpt. Lines Order Compare';
            DataClassification = CustomerContent;
        }
        field(50080; "HISCheck Dimension on Post"; Code[20])
        {
            Caption = 'Check Dimension on Post';
            DataClassification = CustomerContent;
            TableRelation = Dimension.Code;
        }
        field(50081; HISCheckDimGenPostGFilter; Text[100])
        {
            Caption = 'Check Dim. Gen. Post. Grp. Filter';
            DataClassification = CustomerContent;
        }
        field(50090; "HISArchive Order on Release"; Boolean)
        {
            Caption = 'Archive Order on Release';
            DataClassification = CustomerContent;
        }
        field(50095; "HISReq. create Order per Job"; Boolean)
        {
            Caption = 'Req. create Order per Job';
            DataClassification = CustomerContent;
        }
        field(50100; "HISAdvance Invoice Nos."; Code[20])
        {
            Caption = 'Advance Invoice Nos.';
            TableRelation = "No. Series";
            DataClassification = CustomerContent;
        }
        Field(50101; "HISAdvance Credit Memo Nos."; Code[20])
        {
            Caption = 'Advance Credit Memo Nos.';
            TableRelation = "No. Series";
            DataClassification = CustomerContent;
        }
        field(50200; "HISDC No Description Confirm."; Boolean)
        {
            Caption = 'DC No Description Confirmation';
            ToolTip = 'Not ask if Document Capture Description in Document is changed.';
            DataClassification = CustomerContent;
        }
        // START HIS Ticket#200186187
        field(50201; "HISDC Document User Lock"; Boolean)
        {
            Caption = 'DC Document User Lock', comment = 'DC Beleg Benutzersperre';
            DataClassification = CustomerContent;
        }
        // STOP HIS Ticket#200186187

        field(50300; HISCrPurchQuoPermRoleID; Code[20])
        {
            Caption = 'Create Purchase Quote Permission Set Role ID';
            DataClassification = CustomerContent;
            TableRelation = "Tenant Permission Set";
        }
        field(50301; HISCrPurchOrdPermRoleID; Code[20])
        {
            Caption = 'Create Purchase Order Permission Set Role ID';
            DataClassification = CustomerContent;
            TableRelation = "Tenant Permission Set";
        }
        field(50302; HISCrPurchInvPermRoleID; Code[20])
        {
            Caption = 'Create Purchase Invoice Permission Set Role ID';
            DataClassification = CustomerContent;
            TableRelation = "Tenant Permission Set";
        }
        field(50303; HISCrPurchCrMePermRoleID; Code[20])
        {
            Caption = 'Create Purchase Credit Memo Permission Set Role ID';
            DataClassification = CustomerContent;
            TableRelation = "Tenant Permission Set";
        }
        field(50304; HISCrPurchBlOrdPermRoleID; Code[20])
        {
            Caption = 'Create Purchase Blanket Order Permission Set Role ID';
            DataClassification = CustomerContent;
            TableRelation = "Tenant Permission Set";
        }
        field(50305; HISCrPurchRetOPermRoleID; Code[20])
        {
            Caption = 'Create Purchase Return Order Permission Set Role ID';
            DataClassification = CustomerContent;
            TableRelation = "Tenant Permission Set";
        }
        field(50400; "HISDummy Vendor No."; Code[20])
        {
            Caption = 'Dummy Vendor No.';
            DataClassification = CustomerContent;
            TableRelation = Vendor;
        }
        field(50450; HISValidateSalesPriceList; Code[20])
        {
            Caption = 'Validate Sales Price List';
            DataClassification = CustomerContent;
            TableRelation = "Price List Header";
        }
        field(50900; "HISShow Workflows Order"; Boolean)
        {
            Caption = 'Show Workflows Order';
            DataClassification = CustomerContent;
        }
        field(50901; "HISShow Workflows Invoice"; Boolean)
        {
            Caption = 'Show Workflows Invoice';
            DataClassification = CustomerContent;
        }
        field(50902; "HISShow Workflows Credit Memo"; Boolean)
        {
            Caption = 'Show Workflows Credit Memo';
            DataClassification = CustomerContent;
        }
    }
}
