pageextension 50063 HISPostedPurchaseCreditMemos extends "Posted Purchase Credit Memos"
{
    layout
    {
        addafter("No.")
        {
            field("HISVendor Cr. Memo No."; Rec."Vendor Cr. Memo No.")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("Posting Date")
        {
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISPurchase Order Type"; Rec.KVSKBAPurchaseOrderType)
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("Applies-to Doc. Type")
        {
            field("HISPre-Assigned No."; Rec."Pre-Assigned No.")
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

