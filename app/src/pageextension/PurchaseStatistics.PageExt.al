pageextension 50066 "HISPurchase Statistics" extends "Purchase Statistics"
{
    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;
}
