pageextension 50062 HISPostedPurchaseInvoices extends "Posted Purchase Invoices"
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
            field("HISPurchase Order Type"; Rec.KVSKBAPurchaseOrderType)
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("Document Date")
        {
            field("HISReason Code"; Rec."Reason Code")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter(Corrective)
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

