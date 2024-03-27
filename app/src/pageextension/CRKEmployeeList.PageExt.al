pageextension 50283 "HISCRK Employee List" extends "CRK Employee List"
{
    layout
    {
        addafter("Search Name")
        {
            field("HISTEVoucherType.Description"; TEVoucherType.Description)
            {
                ApplicationArea = All;
                Caption = 'Staff Car';
                Editable = false;
                Visible = false;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."Staff Car" <> '' then
            if not TEVoucherType.Get(Rec."Staff Car") then
                clear(TEVoucherType);
    end;

    var
        TEVoucherType: Record "CRK Voucher Type";
}
