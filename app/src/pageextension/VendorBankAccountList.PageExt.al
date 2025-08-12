pageextension 50083 HISVendorBankAccountList extends "Vendor Bank Account List"
{
    trigger OnOpenPage()
    begin
        Rec.FilterGroup(2);
        Rec.SetRange("Vendor No.");
        Rec.FilterGroup(0);
        Rec.SetRange("Vendor No.", Rec.GetFilter("Vendor No."));
    end;
}
