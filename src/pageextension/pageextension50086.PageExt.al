#pragma implicitwith disable
pageextension 50086 HISpageextension50086 extends "Purchases & Payables Setup"
{
    // #1..91
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     80           New Field 50300 "Cr. Purch. Ord. Perm. RoleID"
    //                         83           Insert field "Text Code for Purch.Spec."
    //                         105          New Field 50400, Dummy Vendor No. (Code 20)
    //                         284          Add Fields Show Workflows Order/Invoice/CR. Memo
    //                         283          New Field: No Document Posting wo. Job No.
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS013  2019-10-07  DAKO                 New Fields 50005 "Set Purchaser in Purch. Doc."
    //                                                         50006 "Initial Purchase Order Type"
    // 002 HIS073  2020-04-23  DAKO    100053484    New Field 50007 "Interdict Del. of Released PO"
    // 003 HIS100  2020-07-28  DAKO    100057739    New Field Archiving Purchase Invoices
    // 004 HIS141  2020-10-22  DAKO    HIS141       New Field "Use Item Descr. for CrossRef"
    // 005 HIS220  2021-03-04  DAKO    200044362    New Field "Check Min. Order Value"
    // 006 HIS375  2022-01-14  DAKO    HIS375       New Field "Use Finish Entry"
    // 007 HIS479  2022-06-22  DAKO   200075237     New Field "Mail Address Order Conf."
    // 008 HIS     2022-10-05  DAKO                 New Field "Post released Documents only"
    // 009 HIS     2022-10-19  DAKO                 New Field "Vendor Filter"
    // 010 HIS     2023-02-28  DAKO                 New Field "Get Rcpt. Lines Order Compare"
    // 011 HIS     2023-05-26  DAKO                 New Field "Archive Order on Release"
    // 012 HIS     2023-06-13  DAKO                 New Field "Req. create Order per Job"
    // 013 HIS     2023-07-06  DAKO                 New Field "Check Dim. Gen. Post. G Filter"
    // 014 HIS     2023-07-11  DAKO                 New Field "Skip VAT Reg.-No. Validation"
    // 015 HIS     2023-12-11  DAKO                 New Field "Always continue Workflow"
    layout
    {
        addafter("Archive Orders")
        {
            field("HISArchive Order on Release"; Rec."HISArchive Order on Release")
            {
                ApplicationArea = All;
            }
        }
        addafter("Archive Return Orders")
        {
            field("HISArchiving Purchase Invoice"; Rec."HISArchiving Purchase Invoice")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
            }

            group("Hörmann")
            {
                Caption = 'Hörmann';
                field("HISDummy Vendor No."; Rec."HISDummy Vendor No.")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                    ShowMandatory = true;
                }
                field("HISVendor Filter"; Rec."HISVendor Filter")
                {
                    ApplicationArea = All;
                }
                field("HISCr. Purch. Quo. Perm. RoleID"; Rec."HISCr. Purch. Quo. Perm. RoleID")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISCr. Purch. Ord. Perm. RoleID"; Rec."HISCr. Purch. Ord. Perm. RoleID")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISCr. Purch. Inv. Perm. RoleID"; Rec."HISCr. Purch. Inv. Perm. RoleID")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISCr. Purch. CrMe. Perm. RoleID"; Rec."HISCr. Purch. CrMe. Perm. RoleID")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISCr. Purch. BlOrd. Perm. RoleID"; Rec."HISCr. Purch. BlOrd. Perm. RoleID")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISCr. Purch. RetO. Perm. RoleID"; Rec."HISCr. Purch. RetO. Perm. RoleID")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISText Code for Purch. Spec."; Rec."HISText Code for Purch. Spec.")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISShow Workflows Order"; Rec."HISShow Workflows Order")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISShow Workflows Invoice"; Rec."HISShow Workflows Invoice")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISShow Workflows Credit Memo"; Rec."HISShow Workflows Credit Memo")
                {
                    ApplicationArea = All;
                    Description = 'KVS New';
                }
                field("HISNo Document Posting wo Job No."; Rec."HISNo Document Posting wo Job No.")
                {
                    ApplicationArea = All;
                    Description = 'KVS NEw';
                }
                field("HISSet Purchaser in Purch. Doc."; Rec."HISSet Purchaser in Purch. Doc.")
                {
                    ApplicationArea = All;
                    Description = 'HIS NEw';
                }
                field("HISInitial Purchase Order Type"; Rec."HISInitial Purchase Order Type")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISInterdict Del. of Released PO"; Rec."HISInterdict Del. of Released PO")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISUse Item Descr. for CrossRef"; Rec."HISUse Item Descr. for CrossRef")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISCheck Min. Order Value"; Rec."HISCheck Min. Order Value")
                {
                    ApplicationArea = All;
                    Description = 'HIS NEw';
                }
                field("HISUse Finish Entry"; Rec."HISUse Finish Entry")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISMail Address Order Conf."; Rec."HISMail Address Order Conf.")
                {
                    ApplicationArea = All;
                    Description = 'HIS';
                }
                field("HISPost released Documents only"; Rec."HISPost released Documents only")
                {
                    ApplicationArea = All;
                }
                field("HISGet Rcpt. Lines Order Compare"; Rec."HISGet Rcpt. Lines Order Compare")
                {
                    ApplicationArea = All;
                }
                field("HISCheck Dimension on Post"; Rec."HISCheck Dimension on Post")
                {
                    ApplicationArea = All;
                }
                field("HISCheck Dim. Gen. Post. G Filter"; Rec."HISCheck Dim. Gen. Post. G Filter")
                {
                    ApplicationArea = All;
                }
                field("HISReq. create Order per Job"; Rec."HISReq. create Order per Job")
                {
                    ApplicationArea = All;
                }
                field("HISSkip VAT Reg.-No. Validation"; Rec."HISSkip VAT Reg.-No. Validation")
                {
                    ApplicationArea = All;
                }
                field("HISAlways continue Workflow"; Rec."HISAlways continue Workflow")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

#pragma implicitwith restore
