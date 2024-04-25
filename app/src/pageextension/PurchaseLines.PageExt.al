pageextension 50091 "HISPurchase Lines" extends "Purchase Lines"
{
    layout
    {
        addafter("Buy-from Vendor No.")
        {
            field("HISBuy-from Vendor Name"; GetVendorName())
            {
                ApplicationArea = All;
                Caption = 'Buy-from Vendor Name';
            }
        }
    }

    local procedure GetVendorName(): Text[100]
    var
        Vendor: Record Vendor;
    begin
        if Vendor.Get(Rec."Buy-from Vendor No.") then
            exit(Vendor.Name)
        else
            exit('');
    end;
}

