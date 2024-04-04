pageextension 50081 "HISPurchase Invoice Statistics" extends "Purchase Invoice Statistics"
{
    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;
}
