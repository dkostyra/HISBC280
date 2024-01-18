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
            field("HISArchive Order on Release"; "Archive Order on Release")
            {
            }
        }
        addafter("Archive Return Orders")
        {
            field("HISArchiving Purchase Invoice"; "Archiving Purchase Invoice")
            {
                Description = 'HIS NEw';
            }
        }
        addafter(Advance)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann';
                field("HISDummy Vendor No."; "Dummy Vendor No.")
                {
                    Description = 'KVS New';
                    ShowMandatory = true;
                }
                field("HISVendor Filter"; "Vendor Filter")
                {
                }
                field("HISCr. Purch. Quo. Perm. RoleID"; "Cr. Purch. Quo. Perm. RoleID")
                {
                    Description = 'KVS New';
                }
                field("HISCr. Purch. Ord. Perm. RoleID"; "Cr. Purch. Ord. Perm. RoleID")
                {
                    Description = 'KVS New';
                }
                field("HISCr. Purch. Inv. Perm. RoleID"; "Cr. Purch. Inv. Perm. RoleID")
                {
                    Description = 'KVS New';
                }
                field("HISCr. Purch. CrMe. Perm. RoleID"; "Cr. Purch. CrMe. Perm. RoleID")
                {
                    Description = 'KVS New';
                }
                field("HISCr. Purch. BlOrd. Perm. RoleID"; "Cr. Purch. BlOrd. Perm. RoleID")
                {
                    Description = 'KVS New';
                }
                field("HISCr. Purch. RetO. Perm. RoleID"; "Cr. Purch. RetO. Perm. RoleID")
                {
                    Description = 'KVS New';
                }
                field("HISText Code for Purch. Spec."; "Text Code for Purch. Spec.")
                {
                    Description = 'KVS New';
                }
                field("HISShow Workflows Order"; "Show Workflows Order")
                {
                    Description = 'KVS New';
                }
                field("HISShow Workflows Invoice"; "Show Workflows Invoice")
                {
                    Description = 'KVS New';
                }
                field("HISShow Workflows Credit Memo"; "Show Workflows Credit Memo")
                {
                    Description = 'KVS New';
                }
                field("HISNo Document Posting wo Job No."; "No Document Posting wo Job No.")
                {
                    Description = 'KVS NEw';
                }
                field("HISSet Purchaser in Purch. Doc."; "Set Purchaser in Purch. Doc.")
                {
                    Description = 'HIS NEw';
                }
                field("HISInitial Purchase Order Type"; "Initial Purchase Order Type")
                {
                    Description = 'HIS New';
                }
                field("HISInterdict Del. of Released PO"; "Interdict Del. of Released PO")
                {
                    Description = 'HIS New';
                }
                field("HISUse Item Descr. for CrossRef"; "Use Item Descr. for CrossRef")
                {
                    Description = 'HIS New';
                }
                field("HISCheck Min. Order Value"; "Check Min. Order Value")
                {
                    Description = 'HIS NEw';
                }
                field("HISUse Finish Entry"; "Use Finish Entry")
                {
                    Description = 'HIS';
                }
                field("HISMail Address Order Conf."; "Mail Address Order Conf.")
                {
                    Description = 'HIS';
                }
                field("HISPost released Documents only"; "Post released Documents only")
                {
                }
                field("HISGet Rcpt. Lines Order Compare"; "Get Rcpt. Lines Order Compare")
                {
                }
                field("HISCheck Dimension on Post"; "Check Dimension on Post")
                {
                }
                field("HISCheck Dim. Gen. Post. G Filter"; "Check Dim. Gen. Post. G Filter")
                {
                }
                field("HISReq. create Order per Job"; "Req. create Order per Job")
                {
                }
                field("HISSkip VAT Reg.-No. Validation"; "Skip VAT Reg.-No. Validation")
                {
                }
                field("HISAlways continue Workflow"; "Always continue Workflow")
                {
                }
            }
        }
    }
}

