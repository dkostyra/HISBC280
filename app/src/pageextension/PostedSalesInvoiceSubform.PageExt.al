pageextension 50050 "HISPostedSalesInvoiceSubform" extends "Posted Sales Invoice Subform"
{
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
                Editable = false;
                TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));
                Visible = false;
            }
            field("HISOrder Line No."; Rec."Order Line No.")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
        }
        addafter("ShortcutDimCode[8]")
        {
            field("HISVAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
            {
                ApplicationArea = All;
            }
            field("HISVAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
            {
                ApplicationArea = All;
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
                Image = "Order";

                trigger OnAction()
                var
                    PurchaseHeaderLoc: Record "Purchase Header";
                    PurchaseHeaderArchiveLoc: Record "Purchase Header Archive";
                begin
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
                end;
            }
        }
    }
}

