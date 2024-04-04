pageextension 50082 "HISPurchCreditMemoStatistics" extends "Purch. Credit Memo Statistics"
{
    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;
}