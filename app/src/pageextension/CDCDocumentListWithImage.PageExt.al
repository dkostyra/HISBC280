pageextension 50640 HISCDCDocumentListWithImage extends "CDC Document List With Image"
{
    layout
    {
        addafter("Delegated To User ID")
        {
            field("HISE-Mail Date"; Rec."E-Mail Date")
            {
                ApplicationArea = All;
            }
            field("HISE-Mail Subject"; Rec."E-Mail Subject")
            {
                ApplicationArea = All;
            }
            field(HISVendorName; VendorName)
            {
                ApplicationArea = all;
                Caption = 'Vendor Name';
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        Vendor: Record Vendor;
    begin
        if Vendor.Get(rec."Source Record No.") then
            VendorName := Vendor.Name;

    end;

    var
        VendorName: Text[100];
}
