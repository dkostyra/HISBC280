codeunit 50021 "HISGuarantee - Full Capture"
{
    Permissions = tabledata "CDC Purch. Doc. Match" = rimd;
    TableNo = "CDC Document";

    trigger OnRun()
    var
        DocumentComment: Record "CDC Document Comment";
        CDCTemplate: Record "CDC Template";
        Customer: Record Customer;
        Vendor: Record Vendor;
        SourceNo: Code[20];
        TemplSearchText: Text[200];
    begin
        Rec.DeleteComments(DocumentComment.Area::Capture);

#pragma warning disable AA0139        
        SourceNo := Rec.GetSourceID();
#pragma warning restore AA0139

        CDCTemplate.Get(Rec."Template No.");
        TemplSearchText := CDCTemplate."Search Text";
        if Rec."Source Record Table ID" = Database::Vendor then begin
            if not Vendor.Get(SourceNo) then
                Error(VendorNotFountErr, SourceNo, TemplSearchText, Rec."Template No.");
        end else
            if not Customer.Get(SourceNo) then
                Error(CustomerNotFountErr, SourceNo, TemplSearchText, Rec."Template No.");

        GuaranteeMgt.AutoMatch(Rec);
    end;

    var
        GuaranteeMgt: Codeunit "HISGuarantee Mgt.";
        CustomerNotFountErr: Label 'Vendor %1 doesn''t exist. Please, remove search text %2 from template %3.';
        VendorNotFountErr: Label 'Vendor %1 doesn''t exist. Please, remove search text %2 from template %3.';
}
