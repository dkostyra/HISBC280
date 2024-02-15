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
        DocumentLine: Record "CDC Temp. Document Line" temporary;
        "Field": Record "CDC Template Field";
        Template: Record "CDC Template";
        DocumentComment: Record "CDC Document Comment";
        Vendor: Record Vendor;
        CaptureMgt: Codeunit "CDC Capture Management";
        VendDocNo: Code[250];
        IsValid: Boolean;
        Customer: Record Customer;
    begin
        CODEUNIT.Run(CODEUNIT::"CDC Doc. - Field Validation", Rec);

        Template.Get(Rec."Template No.");

        IsValid := Rec.OK;

        if Template."Source Record Table ID" = DATABASE::Vendor then begin
            Vendor.Get(Rec.GetSourceID);
            if Vendor.Blocked = Vendor.Blocked::All then begin
                DocumentComment.Add(Rec, Field, 0, DocumentComment.Area::Validation, DocumentComment."Comment Type"::Error,
                  StrSubstNo(Text007, Vendor.FieldCaption(Blocked), Vendor.Blocked, Vendor.TableCaption, Vendor."No."));
                IsValid := false;
            end;
        end else begin
            Customer.Get(Rec.GetSourceID);
            if Customer.Blocked = Customer.Blocked::All then begin
                DocumentComment.Add(Rec, Field, 0, DocumentComment.Area::Validation, DocumentComment."Comment Type"::Error,
                  StrSubstNo(Text007, Customer.FieldCaption(Blocked), Customer.Blocked, Customer.TableCaption, Vendor."No."));
                IsValid := false;
            end;
        end;

        if IsValid <> Rec.OK then begin
            Rec.OK := IsValid;
            Rec.Modify;
        end;
    end;

    var
        Text002: Label 'One or more lines have errors.';
        Text006: Label 'One or more lines are unmatched.';
        PurchDocMgt: Codeunit "CDC Purch. Doc. - Management";
        Text007: Label '%1 cannot be ''%2'' on %3 %4';
        Text018: Label 'No lines recognized.';
        DocNoExistOnEntryMsg: Label '%1 %2 already exists (on %3, %4 = %5).';
        C_RequireReceiveMismatchLbl: Label 'The Document is matched to Orders which partially require a Receive and partially don''t. All matched Positions need to identical regarding this.';
        C_InvalidMatchedPurchDocTypesLbl: Label 'Receipts must not be matched to Documents of the Type %1 or %2 within the Order Match functionality.';
        C_AllPositionsMatchedLbl: Label 'All Positions were successfully matched.';
        C_OverUnderDeliveryInPurchLineLbl: Label 'Within the Order Position %1 %2 %3 an %4 within the allowed range was determined. Outstanding Qty.: %5, Assigned Qty.: %6';
        C_OverdeliveryLbl: Label 'Overdelivery';
        C_UnderdeliveryLbl: Label 'Underdelivery';
}

#pragma implicitwith restore

