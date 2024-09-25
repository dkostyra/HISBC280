codeunit 50016 "HISGuarantee - Validation"
{
    TableNo = "CDC Document";

    trigger OnRun()
    var
        DocumentComment: Record "CDC Document Comment";
        CDCTemplate: Record "CDC Template";
        "Field": Record "CDC Template Field";
        Customer: Record Customer;
        Vendor: Record Vendor;
        IsValid: Boolean;
    begin
        Codeunit.Run(Codeunit::"CDC Doc. - Field Validation", Rec);

        CDCTemplate.Get(Rec."Template No.");

        IsValid := Rec.OK;

        if CDCTemplate."Source Record Table ID" = Database::Vendor then begin
            Vendor.Get(Rec.GetSourceID());
            if Vendor.Blocked = Vendor.Blocked::All then begin
                DocumentComment.Add(Rec, Field, 0, DocumentComment.Area::Validation, DocumentComment."Comment Type"::Error,
                  StrSubstNo(MessageTxt, Vendor.FieldCaption(Blocked), Vendor.Blocked, Vendor.TableCaption, Vendor."No."));
                IsValid := false;
            end;
        end else begin
            Customer.Get(Rec.GetSourceID());
            if Customer.Blocked = Customer.Blocked::All then begin
                DocumentComment.Add(Rec, Field, 0, DocumentComment.Area::Validation, DocumentComment."Comment Type"::Error,
                  StrSubstNo(MessageTxt, Customer.FieldCaption(Blocked), Customer.Blocked, Customer.TableCaption, Vendor."No."));
                IsValid := false;
            end;
        end;

        if IsValid <> Rec.OK then begin
            Rec.OK := IsValid;
            Rec.Modify();
        end;
    end;

    var
        MessageTxt: Label '%1 cannot be ''%2'' on %3 %4';
}
