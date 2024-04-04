pageextension 50064 "HISVendor Statistics" extends "Vendor Statistics"
{
    trigger OnOpenPage()
    var
        HISVendorFilter: Codeunit HISVendorFilter;
    begin
        HISVendorFilter.SetVendorFilter(Rec)
    end;
}

