pageextension 50017 "HISVendor Lookup" extends "Vendor Lookup"
{
    trigger OnOpenPage()
    var
        HISVendorFilter: Codeunit HISVendorFilter;
    begin
        HISVendorFilter.SetVendorFilter(Rec);
    end;
}
