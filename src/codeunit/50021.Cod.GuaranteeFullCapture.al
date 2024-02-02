codeunit 50021 "HISGuarantee - Full Capture"
{
    Permissions = TableData "CDC Purch. Doc. Match" = rimd;
    TableNo = "CDC Document";

    trigger OnRun()
    var
        DocumentComment: Record "CDC Document Comment";
        DocumentCategory: Record "CDC Document Category";
        Vendor: Record Vendor;
        SourceNo: Code[20];
        Template: Record "CDC Template";
        TemplSearchText: Text[200];
        Customer: Record Customer;
    begin
        Rec.DeleteComments(DocumentComment.Area::Capture);

        SourceNo := Rec.GetSourceID;

        Template.Get(Rec."Template No.");
        TemplSearchText := Template."Search Text";
        if Rec."Source Record Table ID" = DATABASE::Vendor then begin
            if not Vendor.Get(SourceNo) then begin
                Error(VendorNotFountErr, SourceNo, TemplSearchText, Rec."Template No.");
            end;
        end else begin
            if not Customer.Get(SourceNo) then begin
                Error(CustomerNotFountErr, SourceNo, TemplSearchText, Rec."Template No.");
            end;
        end;

        GuaranteeMgt.AutoMatch(Rec);
    end;

    var
        GuaranteeMgt: Codeunit "HISGuarantee Mgt.";
        VendorNotFountErr: Label 'Vendor %1 doesn''t exist. Please, remove search text %2 from template %3.';
        CustomerNotFountErr: Label 'Vendor %1 doesn''t exist. Please, remove search text %2 from template %3.';
}

