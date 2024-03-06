#pragma implicitwith disable
pageextension 50050 "HISPostedSalesInvoiceSubform" extends "Posted Sales Invoice Subform"
{
    // #1..66
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS042  2020-01-10  DAKO                 New Fields "Order No." and "Order Line No." inserted, new Action OpenLinkedOrder
    // 002 HIS094  2020-07-01  DAKO    100056590    New Fields "VAT Bus. Posting Group", "VAT Prod. Posting Group"
    // 003 HIS     2022-12-07  DAKO                 New Field "Description 2"
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }

            field("HISOrder No."; Rec."Order No.")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
                Editable = false;
                TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
                Visible = false;
            }
            field("HISOrder Line No."; Rec."Order Line No.")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
                Editable = false;
                Visible = false;
            }
        }
        addafter("ShortcutDimCode[8]")
        {
            field("HISVAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISVAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
    }
    actions
    {
        addafter(DocumentLineTracking)
        {
            action(HIS_OpenLinkedOrder)
            {
                ApplicationArea = All;
                Caption = 'Open Order';
                Description = 'HIS NEw';
                Image = "Order";

                trigger OnAction()
                var
                    PurchaseHeaderLoc: Record "Purchase Header";
                    PurchaseHeaderArchiveLoc: Record "Purchase Header Archive";
                begin
                    //dako++
                    if PurchaseHeaderLoc.Get(PurchaseHeaderLoc."Document Type"::Order, Rec."Order No.") then
                        Page.RunModal(Page::"Purchase Order", PurchaseHeaderLoc)
                    else begin
                        PurchaseHeaderArchiveLoc.Reset();
                        PurchaseHeaderArchiveLoc.SetRange("Document Type", PurchaseHeaderArchiveLoc."Document Type"::Order);
                        PurchaseHeaderArchiveLoc.SetRange("No.", Rec."Order No.");
                        // Multiple Version No. / Occurrences can exist!
                        if PurchaseHeaderArchiveLoc.FindLast() then
                            Page.RunModal(Page::"Purchase Order Archive", PurchaseHeaderArchiveLoc);
                    end;
                    //dako--
                end;
            }
        }
    }
}

#pragma implicitwith restore
