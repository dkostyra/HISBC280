codeunit 50023 "HISGuarantee - Lookup"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-01  TEN   1622        Guarantee Statements: Object created

    TableNo = "CDC Document Value";

    trigger OnRun()
    var
        PurchHeader: Record "Purchase Header";
        Document: Record "CDC Document";
        GuaranteeMgnt: Codeunit "Guarantee Mgt.";
        Template: Record "CDC Template";
        IsVendor: Boolean;
        GuaranteeOrderNo: Code[20];
        GuaranteeStatement: Record "Guarantee Statement";
        SourceNo: Code[20];
        GuaranteeType: Code[20];
        GuaranteeMgt: Codeunit "Guarantee Mgt.";
    begin
        Document.Get("Document No.");
        Template.Get(Document."Template No.");

        SourceNo := Document.GetSourceID;
        GuaranteeStatement.FilterGroup(2);
        GuaranteeStatement.SetRange("Cust. Vend. No.", SourceNo);
        IsVendor := Template."Source Record Table ID" = DATABASE::Vendor;
        if IsVendor then begin
            GuaranteeStatement.SetRange(Type, GuaranteeStatement.Type::Vendor);
            GuaranteeStatement.FilterGroup(0);
            GuaranteeOrderNo := GuaranteeMgnt.GetGuaranteeOrderNo(Document);
            if GuaranteeOrderNo <> '' then begin
                GuaranteeStatement.SetRange("Order No.", GuaranteeOrderNo);
            end;
        end else begin
            GuaranteeStatement.SetRange(Type, GuaranteeStatement.Type::Customer);
            GuaranteeStatement.FilterGroup(0);
        end;
        GuaranteeType := GuaranteeMgnt.GetGuaranteeType(Document);
        if GuaranteeType <> '' then begin
            GuaranteeStatement.SetRange("Guarantee Type", GuaranteeType);
        end;

        if PAGE.RunModal(0, GuaranteeStatement) = ACTION::LookupOK then
            "Value (Text)" := GuaranteeStatement."No.";
        GuaranteeMgt.UpdateFieldsFromGuarantee(Document);
    end;
}

