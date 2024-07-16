codeunit 50098 "HISExt. CDC Document"
{
    var
        ContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
        DiffInfoMsg: Label 'The %1 %2 (%3) is not the same as the %2 found in the XML Document (%4).';
        WarningTxtMsg: Label 'WARNING:';

    local procedure RemoveChars(Str: Text[50]): Text[50]
    begin
        exit(DelChr(Str, '=', DelChr(Str, '=', '1234567890')));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDC Purch. - Validation", OnBeforeGetDocumentDate, '', false, false)]
    local procedure CheckCDCIBANPurchase(var Document: Record "CDC Document"; var DueDate: Date; var Handled: Boolean)
    var
        DocCategory: Record "CDC Document Category";
        DocumentComment: Record "CDC Document Comment";
        XmlTemplate: Record "CDC Template";
        XmlField: Record "CDC Template Field";
        Vendor: Record Vendor;
        VendBank: Record "Vendor Bank Account";
        CaptureEngine: Codeunit "CDC Capture Engine";
        Match: Boolean;
        XmlIBAN: Text[50];
    begin
        Vendor.Get(Document.GetSourceID());
        DocCategory.Get(Document."Document Category Code");
        if (Document."File Type" = Document."File Type"::XML) and (DocCategory."Source Table No." = Database::Vendor) and
          ContiniaLicenseMgt.HasLicenseAccessToDCXml()
        then
            if XmlTemplate.Get(Document."XML Ident. Template No.") then
                if XmlField.Get(XmlTemplate."No.", XmlField.Type::Header, 'IBAN') then begin
#pragma warning disable AA0139        
                    XmlIBAN := CaptureEngine.CaptureField(Document, 0, XmlField, false);
#pragma warning restore AA0139                        
                    VendBank.SetRange("Vendor No.", Vendor."No.");
                    if VendBank.FindSet() then begin
                        Match := false;
                        repeat
                            if (VendBank.IBAN <> '') and (XmlIBAN <> '') and
                               (RemoveChars(XmlIBAN) = RemoveChars(VendBank.IBAN))
                              then
                                Match := true;
                        until VendBank.Next() = 0;
                        if not Match then
                            DocumentComment.Add(Document, XmlField, 0, DocumentComment.Area::Validation, DocumentComment."Comment Type"::Warning,
                            StrSubstNo('%1 %2', WarningTxtMsg, StrSubstNo(DiffInfoMsg, VendBank.TableCaption, VendBank.FieldCaption(IBAN),
                            VendBank.IBAN, XmlIBAN)));
                    end;
                end;
    end;
}
