pageextension 50163 HISPurchaseInvoices extends "Purchase Invoices"
{
    layout
    {
        addafter("Buy-from Vendor Name")
        {
            field("HISPosting Description"; Rec."Posting Description")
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
            field("HISCalc. Order No."; Rec."HISCalc. Order No.")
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
        addafter("Payment Discount %")
        {
            field("HISPmt. Discount Date"; Rec."Pmt. Discount Date")
            {
                ApplicationArea = All;

            }
        }
        addafter(Amount)
        {
            field("HISFinish Entry"; Rec.HISFinishEntry)
            {
                ApplicationArea = All;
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

