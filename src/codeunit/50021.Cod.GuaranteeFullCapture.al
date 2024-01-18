codeunit 50021 "HISGuarantee - Full Capture"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-01  TEN   1622        Guarantee Statements: Object created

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
        DeleteComments(DocumentComment.Area::Capture);

        SourceNo := GetSourceID;

        Template.Get("Template No.");
        TemplSearchText := Template."Search Text";
        if "Source Record Table ID" = DATABASE::Vendor then begin
            if not Vendor.Get(SourceNo) then begin
                Error(VendorNotFountErr, SourceNo, TemplSearchText, "Template No.");
            end;
        end else begin
            if not Customer.Get(SourceNo) then begin
                Error(CustomerNotFountErr, SourceNo, TemplSearchText, "Template No.");
            end;
        end;

        GuaranteeMgt.AutoMatch(Rec);
    end;

    var
        GuaranteeMgt: Codeunit "Guarantee Mgt.";
        VendorNotFountErr: Label 'Vendor %1 doesn''t exist. Please, remove search text %2 from template %3.';
        CustomerNotFountErr: Label 'Vendor %1 doesn''t exist. Please, remove search text %2 from template %3.';
}

