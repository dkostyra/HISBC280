tableextension 50052 HIStableextension50052 extends "Sales & Receivables Setup"
{
    // #1..146
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-09  stw     251          Insert fields: 50000 "Text Code for Sales Invoice" (Code20)
    //                                       50001 "Text Code for Sales Cr. Memo" (Code20)
    //                                       50002 "Print Paym. Info on Sales Inv." (Boolean)
    //                         283          New Field: No Document Posting wo. Job No.
    //                         537          New Field "Performance Date necessary On"
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS103  2020-07-31  DAKO    100057685    New Field "Print Resp.-Center Addr."
    // 002 HIS110  2020-08-13  DAKO    KT1281       New Field "Allow not to print Sales Lines"
    // 003 HIS165  2020-12-16  DAKO    200042794    New Field "Print VAT Registration No."
    // 004 HIS     2022-09-29  DAKO                 New Field Advance Entry mandator"
    // 005 HIS     2023-03-02  DAKO                 New Field "Use Job Commission Grp."
    // 006 HIS     2023-11-07  DAKO                 New Option "Both" in Field "Print VAT Reg. No."
    fields
    {
        field(50000; "HISText Code for Sales Invoice"; Code[20])
        {
            Caption = 'Text Code for Sales Invoice';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "Standard Text";
        }
        field(50001; "HISText Code for Sales Cr. Memo"; Code[20])
        {
            Caption = 'Text Code for Sales Cr. Memo';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            TableRelation = "Standard Text";
        }
        field(50002; "HISPrint Paym. Info on Sales Inv."; Boolean)
        {
            Caption = 'Print Payment Infotext on Sales Invoice';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50003; "HISPerformance Date Necessary"; Option)
        {
            Caption = 'Performance Date Necessary';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
            OptionCaption = 'No,Release,Posting';
            OptionMembers = No,Release,Posting;
        }
        field(50005; "HISPrint Resp.-Center Addr."; Boolean)
        {
            Caption = 'Print Resp.-Center Addr.';
            DataClassification = ToBeClassified;
            Description = 'HIS103.DAKO';
        }
        field(50010; "HISNo Document Posting wo Job No."; Boolean)
        {
            Caption = 'No Document Posting without Job No.';
            DataClassification = CustomerContent;
            Description = 'KVS001.stw';
        }
        field(50015; "HISAllow not to print Sales Lines"; Boolean)
        {
            Caption = 'Allow not to Print Invoice Lines';
            DataClassification = ToBeClassified;
            Description = 'HIS110.DAKO';
        }
        field(50020; "HISPrint VAT Registration No."; Option)
        {
            Caption = 'Print VAT Registration No.';
            DataClassification = ToBeClassified;
            Description = 'HIS165.DAKO';
            OptionCaption = 'Customer,Company,None,Both';
            OptionMembers = Customer,Company,"None",Both;
        }
        field(50021; "HISAdvance Entry mandatory"; Boolean)
        {
            Caption = 'Advance Entry mandatory';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
        field(50022; "HISUse Job Commission Grp."; Boolean)
        {
            Caption = 'Use Job Commission Grp.';
            DataClassification = ToBeClassified;
            Description = 'HIS.DAKO';
        }
    }
}

