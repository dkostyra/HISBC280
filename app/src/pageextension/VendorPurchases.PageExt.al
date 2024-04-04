pageextension 50065 "HISVendor Purchases" extends "Vendor Purchases"
{
    trigger OnOpenPage()
    var
        HISVendorFilter: Codeunit HISVendorFilter;
    begin
        HISVendorFilter.SetVendorFilter(Rec);
    end;

}

