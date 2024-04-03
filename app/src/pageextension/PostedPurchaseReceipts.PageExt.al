pageextension 50061 HISPostedPurchaseReceipts extends "Posted Purchase Receipts"
{
    layout
    {
        addafter("Posting Date")
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("Shipment Method Code")
        {
            field("HISVendor Shipment No."; Rec."Vendor Shipment No.")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }

    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;
}

