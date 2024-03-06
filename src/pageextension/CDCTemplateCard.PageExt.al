#pragma implicitwith disable
pageextension 50638 "HISCDC Template Card" extends "CDC Template Card"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2022-02-14  psc  HOER46-5     Fields added: 50000 - 50002
    // 002 2022-05-23  psc  HOER46-5     Field added: 50003 "Transfer Prices to Order Lines"
    // 003 2023-04-21  psc  HOER46-80    Field added: 50004 "Transfer Qty. from Order Conf."
    // 004 2023-10-06  stw  HOER99-1763  New Fields for Advance Integration ("Update Adv. Plan on Register", "Allow Create Adv. Entry")

    //Unsupported feature: Property Insertion (ApplicationArea) on ""CDC Template Card"(Page 6085584)".

    layout
    {
        addafter("Purch. Validate VAT Calc.")
        {
            field("HISUpdate Adv. Plan on Register"; Rec."KVSADVDCUpd. Adv. Plan on Reg.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                ToolTip = 'Specifies whether registering Advance Invoices leads to an update of the corresponding advance plan.';
            }
            field("HISAllow Create Adv. Entry"; Rec."KVSADVDCAllow create Adv.Entr.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies whether new Advance Planning Entries can be created while registering a document.';
            }
            group(HISKVSOrderConfirmation)
            {
                Caption = 'Order Confirmations';
                Description = 'KVS';
                field("HISArch. Order on Register"; Rec."HISArch. Order on Register")
                {
                    ApplicationArea = All;
                    Description = 'KVS';
                }
                field(HISHintForUnmatchedOrderLines; Rec.HISHintForUnmatchedOrderLines)
                {
                    ApplicationArea = All;
                    Description = 'KVS';
                }
                field("HISUpdate Order Lines on Reg."; Rec."HISUpdate Order Lines on Reg.")
                {
                    ApplicationArea = All;
                    Description = 'KVS';
                }
                field(HISTransferPricestoOrderLines; Rec.HISTransferPricestoOrderLines)
                {
                    ApplicationArea = All;
                    Description = 'KVS';
                }
                field(HISTransferQtyfromOrderConf; Rec.HISTransferQtyfromOrderConf)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    //Unsupported feature: Code Modification on "OnOpenPage".

    //trigger OnOpenPage()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if "No." <> '' then
      CategoryCodeVisible := false
    else
      CategoryCodeVisible := true;

    ShowApproval := ((DCApprovalsBridge.IsPurchApprovalEnabledDocType(PurchaseHeader."Document Type"::Invoice)) or
      (DCApprovalsBridge.IsPurchApprovalEnabledDocType(PurchaseHeader."Document Type"::"Credit Memo"))) and CDCModuleLicense.
    IsApprovalActivated(false);

    AdvCaptureActivated := CDCModuleLicense.IsAdvCaptureActivated(false);

    if not DocCat.Get("Category Code") then
      Clear(DocCat);

    HasSourceTableNo := DocCat."Source Table No." <> 0;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..5
    ShowApproval := ( DCApprovalsBridge.IsPurchApprovalEnabledDocType(PurchaseHeader."Document Type"::Invoice) or
       (DCApprovalsBridge.IsPurchApprovalEnabledDocType(PurchaseHeader."Document Type"::"Credit Memo"))) and CDCModuleLicense.
        IsApprovalActivated(false);
    #9..15
    */
    //end;

    //Unsupported feature: Code Modification on "ShowCDNNetworkProfiles(PROCEDURE 1)".

    //procedure ShowCDNNetworkProfiles();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    TemplateProfileRel.FilterGroup := 2;

    TemplateProfileRel.SetRange("Document Category",Rec."Category Code");
    TemplateProfileRel.SetRange("XML Master Template",Rec."No.");

    PAGE.Run(PAGE::"CTS-CDN DC Templ. Profile Rel.",TemplateProfileRel);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    TemplateProfileRel.FilterGroup := 2;

    TemplateProfileRel.SetRange("Document Category","Category Code");
    TemplateProfileRel.SetRange("XML Master Template","No.");

    PAGE.Run(PAGE::"CTS-CDN DC Templ. Profile Rel.",TemplateProfileRel);
    */
    //end;
}

#pragma implicitwith restore
