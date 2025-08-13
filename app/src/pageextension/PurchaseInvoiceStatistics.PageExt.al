pageextension 50081 HISPurchaseInvoiceStatistics extends "Purchase Invoice Statistics"
{
    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;
}
