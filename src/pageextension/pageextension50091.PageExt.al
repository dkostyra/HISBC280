#pragma implicitwith disable
pageextension 50091 HISpageextension50091 extends "Purchase Lines"
{
    layout
    {
        addafter("Buy-from Vendor No.")
        {
            field("HISBuy-from Vendor Name"; GetVendorName)
            {
                Caption = 'Buy-from Vendor Name';
                ApplicationArea = All;
            }
        }
    }

    var
        VendorName: Text[100];

    local procedure GetVendorName(): Text[100]
    var
        irVend: Record Vendor;
    begin
        if irVend.Get(Rec."Buy-from Vendor No.") then
            exit(irVend.Name)
        else
            exit('');
    end;
}

#pragma implicitwith restore

