codeunit 50023 "HISGuarantee - Lookup"
{
    TableNo = "CDC Document Value";

    trigger OnRun()
    var
        Document: Record "CDC Document";
        CDCTemplate: Record "CDC Template";
        GuaranteeStatement: Record "HISGuarantee Statement";
        GuaranteeMgnt: Codeunit "HISGuarantee Mgt.";
        GuaranteeMgt: Codeunit "HISGuarantee Mgt.";
        IsVendor: Boolean;
        GuaranteeOrderNo: Code[20];
        GuaranteeType: Code[20];
        SourceNo: Code[20];
    begin
        Document.Get(Rec."Document No.");
        CDCTemplate.Get(Document."Template No.");

#pragma warning disable AA0139        
        SourceNo := Document.GetSourceID();
#pragma warning restore AA0139
        GuaranteeStatement.FilterGroup(2);
        GuaranteeStatement.SetRange("Cust. Vend. No.", SourceNo);
        IsVendor := CDCTemplate."Source Record Table ID" = Database::Vendor;
        if IsVendor then begin
            GuaranteeStatement.SetRange(Type, Enum::HISPartnerType::Vendor);
            GuaranteeStatement.FilterGroup(0);
            GuaranteeOrderNo := GuaranteeMgnt.GetGuaranteeOrderNo(Document);
            if GuaranteeOrderNo <> '' then
                GuaranteeStatement.SetRange("Order No.", GuaranteeOrderNo);
        end else begin
            GuaranteeStatement.SetRange(Type, Enum::HISPartnerType::Customer);
            GuaranteeStatement.FilterGroup(0);
        end;
        GuaranteeType := GuaranteeMgnt.GetGuaranteeType(Document);
        if GuaranteeType <> '' then
            GuaranteeStatement.SetRange("Guarantee Type", GuaranteeType);

        if Page.RunModal(0, GuaranteeStatement) = Action::LookupOK then
            Rec."Value (Text)" := GuaranteeStatement."No.";
        GuaranteeMgt.UpdateFieldsFromGuarantee(Document);
    end;
}
