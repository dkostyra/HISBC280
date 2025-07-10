pageextension 50086 "HISPurchases & Payables Setup" extends "Purchases & Payables Setup"
{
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

            }
        }
        addafter(General)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann', Locked = true;

                field("HISDummy Vendor No."; Rec."HISDummy Vendor No.")
                {
                    ApplicationArea = All;
                    ShowMandatory = true;
                }
                field("HISVendor Filter"; Rec."HISVendor Filter")
                {
                    ApplicationArea = All;
                }
                field(HISCrPurchQuoPermRoleID; Rec.HISCrPurchQuoPermRoleID)
                {
                    ApplicationArea = All;
                }
                field(HISCrPurchOrdPermRoleID; Rec.HISCrPurchOrdPermRoleID)
                {
                    ApplicationArea = All;
                }
                field(HISCrPurchInvPermRoleID; Rec.HISCrPurchInvPermRoleID)
                {
                    ApplicationArea = All;
                }
                field(HISCrPurchCrMePermRoleID; Rec.HISCrPurchCrMePermRoleID)
                {
                    ApplicationArea = All;
                }
                field(HISCrPurchBlOrdPermRoleID; Rec.HISCrPurchBlOrdPermRoleID)
                {
                    ApplicationArea = All;
                }
                field(HISCrPurchRetOPermRoleID; Rec.HISCrPurchRetOPermRoleID)
                {
                    ApplicationArea = All;
                }
                field("HISText Code for Purch. Spec."; Rec."HISText Code for Purch. Spec.")
                {
                    ApplicationArea = All;
                }
                field("HISShow Workflows Order"; Rec."HISShow Workflows Order")
                {
                    ApplicationArea = All;
                }
                field("HISShow Workflows Invoice"; Rec."HISShow Workflows Invoice")
                {
                    ApplicationArea = All;
                }
                field("HISShow Workflows Credit Memo"; Rec."HISShow Workflows Credit Memo")
                {
                    ApplicationArea = All;
                }
                field(HISNoDocumentPostingwoJobNo; Rec.HISNoDocumentPostingwoJobNo)
                {
                    ApplicationArea = All;
                }
                field(HISSetPurchaserinPurchDoc; Rec.HISSetPurchaserinPurchDoc)
                {
                    ApplicationArea = All;
                }
                field("HISInitial Purchase Order Type"; Rec."HISInitial Purchase Order Type")
                {
                    ApplicationArea = All;
                }
                field(HISInterdictDelofReleasedPO; Rec.HISInterdictDelofReleasedPO)
                {
                    ApplicationArea = All;
                }
                field(HISUseItemDescrforCrossRef; Rec.HISUseItemDescrforCrossRef)
                {
                    ApplicationArea = All;
                }
                field("HISCheck Min. Order Value"; Rec."HISCheck Min. Order Value")
                {
                    ApplicationArea = All;
                }
                field("HISUse Finish Entry"; Rec."HISUse Finish Entry")
                {
                    ApplicationArea = All;
                }
                field("HISMail Address Order Conf."; Rec."HISMail Address Order Conf.")
                {
                    ApplicationArea = All;
                }
                field(HISPostreleasedDocumentsonly; Rec.HISPostreleasedDocumentsonly)
                {
                    ApplicationArea = All;
                }
                field(HISGetRcptLinesOrderCompare; Rec.HISGetRcptLinesOrderCompare)
                {
                    ApplicationArea = All;
                }
                field("HISCheck Dimension on Post"; Rec."HISCheck Dimension on Post")
                {
                    ApplicationArea = All;
                }
                field(HISCheckDimGenPostGFilter; Rec.HISCheckDimGenPostGFilter)
                {
                    ApplicationArea = All;
                }
                field("HISReq. create Order per Job"; Rec."HISReq. create Order per Job")
                {
                    ApplicationArea = All;
                }
                field(HISSkipVATRegNoValidation; Rec.HISSkipVATRegNoValidation)
                {
                    ApplicationArea = All;
                }
                field(HISSkipExpReceipDateValidation; Rec.HISSkipExpReceipDateValidation)
                {
                    ApplicationArea = All;
                }
                field("HISAlways continue Workflow"; Rec."HISAlways continue Workflow")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Status Restart"; Rec."HISaWF Status Restart")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}

