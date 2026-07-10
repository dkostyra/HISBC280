// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-04-09  AnMa    200183604   new Object, Adresse als Vortext Lieferadresse anlegen
// 2026-05-11  AnMa    200185870   Da das Event mehrfach gerufen wird, prüfen, ob Lieferadresse bereits angelegt

codeunit 69480 "HISHandyman Events"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"GSGHoM CustomEventSubscribers", OnAfterFoundAddress, '', false, false)]
    local procedure "GSGHoM CustomEventSubscribers_OnAfterFoundAddress"(pSalesLine: Record "Sales Line"; pPostalArea: Text[30]; pPostalCode: Text[10]; pCountry: Text[5]; pAddress1: Text[40]; pAddress2: Text[40]; pStreetNo: Text[10]; pAddressName: Text[60])
    var
        KVSKBASalesDocumentText: Record KVSKBASalesDocumentText;
        KVSKBASalesDocumentTextNew: Record KVSKBASalesDocumentText;
        BlobOutStream: OutStream;
        //BlobInStream: InStream;
        HtmlContent: Text;
        //ExistingHtmlContent: Text;
        NextLineNo: Integer;

    begin
        if (pSalesLine."Document No." = '') or ((pAddressName = '') and (pAddress1 = '')) then
            exit;

        HtmlContent := BuildAddressHtml(pPostalArea, pPostalCode, pCountry, pAddress1, pAddress2, pStreetNo, pAddressName);

        /* Korrekter Code, aber funktioniert nicht weil Handyman das Event falsch aufruft
        /* -> Ergebnis aktuell: die Lieferadresse wird immer für jede Zeile übergeben und somit
        /*    auch immer neu angelegt
        KVSKBASalesDocumentText.SetRange("Document Type", pSalesLine."Document Type");
        KVSKBASalesDocumentText.SetRange("Document No.", pSalesLine."Document No.");
        KVSKBASalesDocumentText.SetRange("Document Line No.", pSalesLine."Line No.");
        KVSKBASalesDocumentText.SetRange(Position, KVSKBASalesDocumentText.Position::"Previous Text");
        if KVSKBASalesDocumentText.FindSet() then
            Repeat
                KVSKBASalesDocumentText.CalcFields("Formatted Text");
                if KVSKBASalesDocumentText."Formatted Text".HasValue() then begin

                    Clear(ExistingHtmlContent);

                    KVSKBASalesDocumentText."Formatted Text".CreateInStream(BlobInStream, TextEncoding::UTF8);
                    BlobInStream.ReadText(ExistingHtmlContent);

                    if ExistingHtmlContent = HtmlContent then
                        exit;
                end;
            Until KVSKBASalesDocumentText.Next() = 0;

        if KVSKBASalesDocumentText.FindLast() then
            NextLineNo := KVSKBASalesDocumentText."Line No." + 10000
        else
            NextLineNo := 10000;
        */

        // TMP bis Korrektur Handyman
        // Wenn eine Vortextzeile vorhanden, dann Funktion verlessen
        NextLineNo := 10000;
        KVSKBASalesDocumentText.SetRange("Document Type", pSalesLine."Document Type");
        KVSKBASalesDocumentText.SetRange("Document No.", pSalesLine."Document No.");
        KVSKBASalesDocumentText.SetRange("Document Line No.", pSalesLine."Line No.");
        KVSKBASalesDocumentText.SetRange(Position, KVSKBASalesDocumentText.Position::"Previous Text");
        KVSKBASalesDocumentText.SetRange("Line No.", NextLineNo);
        if not KVSKBASalesDocumentText.IsEmpty() then
            exit;
        // End TMP

        Clear(KVSKBASalesDocumentTextNew);

        KVSKBASalesDocumentTextNew.Init();
        KVSKBASalesDocumentTextNew."Document Type" := pSalesLine."Document Type";
        KVSKBASalesDocumentTextNew."Document No." := pSalesLine."Document No.";
        KVSKBASalesDocumentTextNew."Document Line No." := pSalesLine."Line No.";
        KVSKBASalesDocumentTextNew."Line No." := NextLineNo;
        KVSKBASalesDocumentTextNew.Position := KVSKBASalesDocumentTextNew.Position::"Previous Text";
        KVSKBASalesDocumentTextNew."Order Print" := true;
        KVSKBASalesDocumentTextNew."Posted Invoice Print" := true;
        KVSKBASalesDocumentTextNew.Insert();

        KVSKBASalesDocumentTextNew."Formatted Text".CreateOutStream(BlobOutStream, TextEncoding::UTF8);
        BlobOutStream.WriteText(HtmlContent);

        KVSKBASalesDocumentTextNew.Modify();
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