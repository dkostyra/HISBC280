#pragma implicitwith disable
pageextension 50085 HISpageextension50085 extends "Sales & Receivables Setup"
{
    // #1..101
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     47           Merge CU26
    //                         251          Insert group "H”rmann" with field "Text Code for Sales Invoice","Text Code for Sales Cr. Memo"
    //                         251          Insert field "Print Paym. Info on Sales Inv."
    //                         283          New Field: No Document Posting wo. Job No.
    //                         537          Show New Field "Performance Date Necessary"
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS103  2020-07-31  DAKO    100057685    New Field "Print Resp.-Center Addr."
    // 002 HIS110  2020-08-13  DAKO    KT1281       New Field "Allow not to print Sales Lines"
    // 004 HIS165  2020-12-16  DAKO    200042794    New Field "Print VAT Registration No."
    // 005 HIS     2022-09-29  DAKO                 New Field "Advance Entry mandatory"
    layout
    {
        addafter(Archiving)
        {
            field("HISAdvance Entry mandatory"; Rec."HISAdvance Entry mandatory")
            {
                ApplicationArea = All;
            }
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Description = 'kvs002.nu';
                field("HISText Code for Sales Invoice"; Rec."HISText Code for Sales Invoice")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISText Code for Sales Cr. Memo"; Rec."HISText Code for Sales Cr. Memo")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISPrint Paym. Info on Sales Inv."; Rec."HISPrint Paym. Info on Sales Inv.")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISPrint VAT Registration No."; Rec."HISPrint VAT Registration No.")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISNo Document Posting wo Job No."; Rec."HISNo Document Posting wo Job No.")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISPerformance Date Necessary"; Rec."HISPerformance Date Necessary")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISAllow not to print Sales Lines"; Rec."HISAllow not to print Sales Lines")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISPrint Resp.-Center Addr."; Rec."HISPrint Resp.-Center Addr.")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISUse Job Commission Grp."; Rec."HISUse Job Commission Grp.")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

#pragma implicitwith restore
