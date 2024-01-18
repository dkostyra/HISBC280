codeunit 50098 "HISExt. CDC Document"
{

    trigger OnRun()
    begin
    end;

    var
        ContiniaLicenseMgt: Codeunit "CDC Continia License Mgt.";
        WarningTxtMsg: Label 'WARNING:';
        DiffInfoMsg: Label 'The %1 %2 (%3) is not the same as the %2 found in the XML Document (%4).';

    [EventSubscriber(ObjectType::Codeunit, 6085705, 'OnBeforeGetDocumentDate', '', false, false)]
    local procedure CheckCDCIBANPurchase(var Document: Record "CDC Document"; var DueDate: Date; var Handled: Boolean)
    var
        Vendor: Record Vendor;
        XmlTemplate: Record "CDC Template";
        XmlField: Record "CDC Template Field";
        DocCategory: Record "CDC Document Category";
        XmlIBAN: Text[30];
        VendBank: Record "Vendor Bank Account";
        Match: Boolean;
        CaptureEngine: Codeunit "CDC Capture Engine";
        DocumentComment: Record "CDC Document Comment";
    begin
        Vendor.Get(Document.GetSourceID);
        DocCategory.Get(Document."Document Category Code");
        if (Document."File Type" = Document."File Type"::XML) and (DocCategory."Source Table No." = DATABASE::Vendor) and
          ContiniaLicenseMgt.HasLicenseAccessToDCXml
        then begin
            if XmlTemplate.Get(Document."XML Ident. Template No.") then begin
                if XmlField.Get(XmlTemplate."No.", XmlField.Type::Header, 'IBAN') then begin
                    XmlIBAN := CaptureEngine.CaptureField(Document, 0, XmlField, false);
                    VendBank.SetRange("Vendor No.", Vendor."No.");
                    if VendBank.FindSet then begin
                        Match := false;
                        repeat
                            if (VendBank.IBAN <> '') and (XmlIBAN <> '') and
                               (RemoveChars(XmlIBAN) = RemoveChars(VendBank.IBAN))
                              then
                                Match := true;
                        until VendBank.Next = 0;
                        if not Match then
                            DocumentComment.Add(Document, XmlField, 0, DocumentComment.Area::Validation, DocumentComment."Comment Type"::Warning,
                            StrSubstNo('%1 %2', WarningTxtMsg, StrSubstNo(DiffInfoMsg, VendBank.TableCaption, VendBank.FieldCaption(IBAN),
                            VendBank.IBAN, XmlIBAN)));
                    end;
                end;
            end;
        end;
    end;

    local procedure RemoveChars(Str: Text[20]): Text[20]
    begin
        exit(DelChr(Str, '=', DelChr(Str, '=', '1234567890')));
    end;
}

