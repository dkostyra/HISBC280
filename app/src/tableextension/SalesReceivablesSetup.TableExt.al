tableextension 50052 HISSalesReceivablesSetup extends "Sales & Receivables Setup"
{
    fields
    {
        field(50000; "HISText Code for Sales Invoice"; Code[20])
        {
            Caption = 'Text Code for Sales Invoice';
            DataClassification = CustomerContent;
            TableRelation = "Standard Text";
        }
        field(50001; HISTextCodeforSalesCrMemo; Code[20])
        {
            Caption = 'Text Code for Sales Cr. Memo';
            DataClassification = CustomerContent;
            TableRelation = "Standard Text";
        }
        field(50002; HISPrintPaymInfoonSalesInv; Boolean)
        {
            Caption = 'Print Payment Infotext on Sales Invoice';
            DataClassification = CustomerContent;
        }
        field(50003; "HISPerformance Date Necessary"; Option)
        {
            Caption = 'Performance Date Necessary';
            DataClassification = CustomerContent;
            OptionCaption = 'No,Release,Posting';
            OptionMembers = No,Release,Posting;
        }
        field(50005; "HISPrint Resp.-Center Addr."; Boolean)
        {
            Caption = 'Print Resp.-Center Addr.';
            DataClassification = CustomerContent;
            Description = 'HIS103.DAKO';
        }
        field(50010; HISNoDocumentPostingwoJobNo; Boolean)
        {
            Caption = 'No Document Posting without Job No.';
            DataClassification = CustomerContent;
        }
        field(50015; HISAllownottoprintSalesLines; Boolean)
        {
            Caption = 'Allow not to Print Invoice Lines';
            DataClassification = CustomerContent;
            Description = 'HIS110.DAKO';
        }
        field(50020; "HISPrint VAT Registration No."; Option)
        {
            Caption = 'Print VAT Registration No.';
            DataClassification = CustomerContent;
            Description = 'HIS165.DAKO';
            OptionCaption = 'Customer,Company,None,Both';
            OptionMembers = Customer,Company,None,Both;
        }
        field(50021; "HISAdvance Entry mandatory"; Boolean)
        {
            Caption = 'Advance Entry mandatory';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50022; "HISUse Job Commission Grp."; Boolean)
        {
            Caption = 'Use Job Commission Grp.';
            DataClassification = CustomerContent;
            Description = 'HIS.DAKO';
        }
        field(50023; "HISShow Proforma Caption Bool"; Boolean)
        {
            Caption = 'Show HWS Report Checkboxes', Comment = 'HWS Report Checkboxen einblenden';
            DataClassification = CustomerContent;
        }
        field(50024; "HISSalesperson Assignment"; Enum HISSalespersonAssign)
        {
            Caption = 'Salesperson Assignment', Comment = 'Verkäufer Zuweisung';
            DataClassification = CustomerContent;
            ToolTip = 'Choose origin of Salesperson for Invoices created from Job Payment Plan';
        }
        field(50030; "HISSetAssUserID Reminder Head."; Boolean)
        {
            Caption = 'Set Assigned User ID Reminder Header';
            DataClassification = CustomerContent;
        }
    }
}
