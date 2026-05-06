// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-04-09  AnMa    200183604   new Object, Adresse als Vortext Lieferadresse anlegen

codeunit 69480 "HISHandyman Events"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"GSGHoM CustomEventSubscribers", OnAfterFoundAddress, '', false, false)]
    local procedure "GSGHoM CustomEventSubscribers_OnAfterFoundAddress"(pSalesLine: Record "Sales Line"; pPostalArea: Text[30]; pPostalCode: Text[10]; pCountry: Text[5]; pAddress1: Text[40]; pAddress2: Text[40]; pStreetNo: Text[10]; pAddressName: Text[60])
    var
        KVSKBASalesDocumentText: Record KVSKBASalesDocumentText;
        BlobOutStream: OutStream;
        HtmlContent: Text;
        NextLineNo: Integer;
    begin
        if (pSalesLine."Document No." = '') or ((pAddressName = '') and (pAddress1 = '')) then
            exit;

        KVSKBASalesDocumentText.SetRange("Document Type", pSalesLine."Document Type");
        KVSKBASalesDocumentText.SetRange("Document No.", pSalesLine."Document No.");
        KVSKBASalesDocumentText.SetRange("Document Line No.", pSalesLine."Line No.");
        KVSKBASalesDocumentText.SetRange(Position, KVSKBASalesDocumentText.Position::"Previous Text");
        if KVSKBASalesDocumentText.FindLast() then
            NextLineNo := KVSKBASalesDocumentText."Line No." + 10000
        else
            NextLineNo := 10000;

        Clear(KVSKBASalesDocumentText);

        KVSKBASalesDocumentText.Init();
        KVSKBASalesDocumentText."Document Type" := pSalesLine."Document Type";
        KVSKBASalesDocumentText."Document No." := pSalesLine."Document No.";
        KVSKBASalesDocumentText."Document Line No." := pSalesLine."Line No.";
        KVSKBASalesDocumentText."Line No." := NextLineNo;
        KVSKBASalesDocumentText.Position := KVSKBASalesDocumentText.Position::"Previous Text";
        KVSKBASalesDocumentText."Order Print" := true;
        KVSKBASalesDocumentText."Posted Invoice Print" := true;
        KVSKBASalesDocumentText.Insert();

        HtmlContent := BuildAddressHtml(pPostalArea, pPostalCode, pCountry, pAddress1, pAddress2, pStreetNo, pAddressName);
        KVSKBASalesDocumentText."Formatted Text".CreateOutStream(BlobOutStream, TextEncoding::UTF8);
        BlobOutStream.WriteText(HtmlContent);
        //KVSKBASalesDocumentText.Text := CopyStr(StrSubstNo('%1, %2, %3, %4', pAddressName, pPostalCode, pPostalArea, pAddress1), 1, MaxStrLen(KVSKBASalesDocumentText.Text));
        KVSKBASalesDocumentText.Modify();
    end;

    local procedure BuildAddressHtml(pPostalArea: Text[30]; pPostalCode: Text[10]; pCountry: Text[5]; pAddress1: Text[40]; pAddress2: Text[40]; pStreetNo: Text[10]; pAddressName: Text[60]): Text
    var
        Html: TextBuilder;
        Line: Text;
    begin
        Line := pAddressName;

        if pAddress1 <> '' then
            Line := Line + ', ' + pAddress1;
        if (pAddress2 <> '') then
            Line := Line + ' ' + pAddress2;
        if (pStreetNo <> '') then
            Line := Line + ' ' + pStreetNo;
        if pCountry <> '' then
            Line := Line + ', ' + pCountry + '-'
        else
            Line := Line + ', ';
        if (pPostalCode <> '') then
            Line := Line + pPostalCode;
        if (pPostalArea <> '') then
            Line := Line + ' ' + pPostalArea;

        Html.Append('<html><body>');
        Html.Append('<span>' + Line + '</span>');
        Html.Append('</body></html>');
        exit(Html.ToText());
    end;
}
