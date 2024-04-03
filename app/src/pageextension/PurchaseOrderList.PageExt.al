pageextension 50162 "HISPurchase Order List" extends "Purchase Order List"
{

    layout
    {
        moveafter("Buy-from Vendor Name"; "Posting Description")
        addafter("Posting Description")
        {
            field("HISVendor Posting Group"; Rec."Vendor Posting Group")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("Vendor Authorization No.")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;

            }
        }
        addafter("Posting Date")
        {
            field("HISPromised Receipt Date"; Rec."Promised Receipt Date")
            {
                ApplicationArea = All;

            }
        }
        addafter("Purchaser Code")
        {
            field("HISPurchase Order Type"; Rec.KVSKBAPurchaseOrderType)
            {
                ApplicationArea = All;

            }
        }
        addafter(Status)
        {
            field("HISaWF Status Name"; Rec."HISaWF Status Name")
            {
                ApplicationArea = All;

            }
        }
        addlast(Control1)
        {
            field("HISOutst. Amt. w. OH Lvl 1 (LCY)"; Rec."HISOutstAmt w. OH Lvl 1 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISOutst. Amt. w. OH Lvl 2 (LCY)"; Rec."HISOutstAmt w. OH Lvl 2 (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISOutst. Amt. (LCY)"; Rec."HISOutst. Amt. (LCY)")
            {
                ApplicationArea = All;

            }
            field("HISFinish Entry"; Rec.HISFinishEntry)
            {
                ApplicationArea = All;

            }
            field(HISSystemCreatedBy; GlobalUserManagement.GetUserByID(Rec.SystemCreatedBy))
            {
                ApplicationArea = All;
                Caption = 'Created By';
            }
        }
    }
    actions
    {
        addafter("Co&mments")
        {
            action("HISLine List")
            {
                ApplicationArea = All;
                Caption = 'Line List';
                Image = Line;

                trigger OnAction()
                var
                    PurchaseLine: Record "Purchase Line";
                    PurchOrderLinesHLG: Page "HISPurch. Order Lines HLG";
                begin
                    PurchaseLine.SetRange("Document No.", Rec."No.");
                    PurchOrderLinesHLG.SetTableView(PurchaseLine);
                    PurchOrderLinesHLG.RunModal();
                end;
            }
        }
    }
    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;

    var
        GlobalUserManagement: Codeunit HISUserManagement;
}

