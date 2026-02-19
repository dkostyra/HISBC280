pageextension 50640 HISCDCDocumentListWithImage extends "CDC Document List With Image"
{
    layout
    {
        addafter("Delegated To User ID")
        {
            field("HISE-Mail Date"; Rec."E-Mail Date") { ApplicationArea = All; }
            field("HISE-Mail Subject"; Rec."E-Mail Subject") { ApplicationArea = All; }
            field(HISVendorName; VendorName)
            {
                ApplicationArea = All;
                Caption = 'Vendor Name';
                Visible = false;
            }
        }
    }
    trigger OnAfterGetRecord()
    var
        Vendor: Record Vendor;
    begin
        if Vendor.Get(Rec."Source Record No.") then
            VendorName := Vendor.Name
        else
            VendorName := '';
    end;

    var
        VendorName: Text[100];
}
