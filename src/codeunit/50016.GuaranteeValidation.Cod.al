#pragma implicitwith disable
codeunit 50016 "HISGuarantee - Validation"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-01  TEN   1622        Guarantee Statements: Object created

    TableNo = "CDC Document";

    trigger OnRun()
    var
        DocumentComment: Record "CDC Document Comment";
        Template: Record "CDC Template";
        "Field": Record "CDC Template Field";
        Customer: Record Customer;
        Vendor: Record Vendor;
        IsValid: Boolean;
    begin
        Codeunit.Run(Codeunit::"CDC Doc. - Field Validation", Rec);

        Template.Get(Rec."Template No.");

        IsValid := Rec.OK;

        if Template."Source Record Table ID" = Database::Vendor then begin
            Vendor.Get(Rec.GetSourceID());
            if Vendor.Blocked = Vendor.Blocked::All then begin
                DocumentComment.Add(Rec, Field, 0, DocumentComment.Area::Validation, DocumentComment."Comment Type"::Error,
                  StrSubstNo(Text007, Vendor.FieldCaption(Blocked), Vendor.Blocked, Vendor.TableCaption, Vendor."No."));
                IsValid := false;
            end;
        end else begin
            Customer.Get(Rec.GetSourceID());
            if Customer.Blocked = Customer.Blocked::All then begin
                DocumentComment.Add(Rec, Field, 0, DocumentComment.Area::Validation, DocumentComment."Comment Type"::Error,
                  StrSubstNo(Text007, Customer.FieldCaption(Blocked), Customer.Blocked, Customer.TableCaption, Vendor."No."));
                IsValid := false;
            end;
        end;

        if IsValid <> Rec.OK then begin
            Rec.OK := IsValid;
            Rec.Modify();
        end;
    end;

    var
        Text007: Label '%1 cannot be ''%2'' on %3 %4';
}

#pragma implicitwith restore
