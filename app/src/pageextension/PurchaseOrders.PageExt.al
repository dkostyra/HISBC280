pageextension 50033 "HISPurchase Orders" extends "Purchase Orders"
{
    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;
}

