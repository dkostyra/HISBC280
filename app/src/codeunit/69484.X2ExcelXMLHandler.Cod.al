codeunit 69484 HISX2ExcelXMLHandler
{
    // ============================================================
    // XML Handler für X2Excel (Report 50053)
    // Import: XML-Datei lesen -> TempExcelBuf befüllen
    // Export: TempExcelBuf lesen -> XML-Datei erzeugen
    // ============================================================

    // ============================================================
    // IMPORT
    // ============================================================

    procedure ImportXMLToExcelBuffer(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        FileInStream: InStream;
        XmlDoc: XmlDocument;
        XmlNodeList: XmlNodeList;
        XmlNode: XmlNode;
        RootElement: XmlElement;
        RecordElementName: Text;
        AllObj: Record AllObjWithCaption;
        RowNo: Integer;
        i: Integer;
        Filename: Text;
        ErrXMLLoad: Label 'XML-Datei konnte nicht geladen werden: %1';
        ErrNoXMLElementLbl: Label 'Keine Mapping-Zeilen mit XML Element Name gefunden.';
    begin
        if not HasAnyXMLElementNames(ExMapHeader."Nr.") then
            Error(ErrNoXMLElementLbl);
        if not UploadIntoStream('XML-Datei auswaehlen', '', 'XML-Dateien (*.xml)|*.xml', Filename, FileInStream) then
            exit;
        if not XmlDocument.ReadFrom(FileInStream, XmlDoc) then
            Error(ErrXMLLoad, Filename);

        AllObj.SetRange("Object Type", AllObj."Object Type"::Table);
        AllObj.SetRange("Object ID", ExMapHeader."Main Table No.");
        if AllObj.FindFirst() then
            RecordElementName := SanitizeXmlName(AllObj."Object Name")
        else
            RecordElementName := SanitizeXmlName(ExMapHeader.Description);

        XmlDoc.GetRoot(RootElement);
        if not RootElement.SelectNodes(RecordElementName, XmlNodeList) then
            RootElement.AsXmlNode().SelectNodes('*', XmlNodeList);

        RowNo := 1;
        for i := 1 to XmlNodeList.Count do begin
            XmlNodeList.Get(i, XmlNode);
            // Kopffelder (Related to Position = 0, Source Field No. <> 0)
            ImportFieldsFromNode(ExMapHeader, XmlNode, 0, RowNo, ExcelBuffer);
            // Container-Kinder rekursiv
            ImportChildrenFromNode(ExMapHeader, XmlNode, 0, RowNo, ExcelBuffer);
            RowNo += 1;
        end;
    end;

    local procedure ImportFieldsFromNode(ExMapHeader: Record "HISExcel Mapping Header"; ParentNode: XmlNode; ParentPosition: Integer; RowNo: Integer; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        ExMap: Record "HISExcel Mapping";
        CellValue: Text;
    begin
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Related to Position", ParentPosition);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        ExMap.SetFilter("Source Field No.", '<>%1', 0);
        if not ExMap.FindSet() then
            exit;
        repeat
            CellValue := GetValueFromNode(ParentNode, ExMap."XML Element Name");
            InsertExcelBufferCell(ExcelBuffer, RowNo, ExMap.Position, CellValue);
        until ExMap.Next() = 0;
    end;

    local procedure ImportChildrenFromNode(ExMapHeader: Record "HISExcel Mapping Header"; ParentNode: XmlNode; ParentPosition: Integer; RowNo: Integer; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        ExMap: Record "HISExcel Mapping";
        XmlNodeList: XmlNodeList;
        XmlNode: XmlNode;
        i: Integer;
    begin
        // Container-Zeilen (Source Field No. = 0) unter ParentPosition finden
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Related to Position", ParentPosition);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        ExMap.SetFilter("Source Field No.", '=%1', 0);
        if not ExMap.FindSet() then
            exit;
        repeat
            // XML-Knoten mit diesem Container-Namen suchen
            if ParentNode.SelectNodes(ExMap."XML Element Name", XmlNodeList) then
                for i := 1 to XmlNodeList.Count do begin
                    XmlNodeList.Get(i, XmlNode);
                    // Blattfelder dieser Container-Ebene
                    ImportFieldsFromNode(ExMapHeader, XmlNode, ExMap.Position, RowNo, ExcelBuffer);
                    // Naechste Ebene rekursiv
                    ImportChildrenFromNode(ExMapHeader, XmlNode, ExMap.Position, RowNo, ExcelBuffer);
                end;
        until ExMap.Next() = 0;
    end;

    // Liest einen Wert aus einem XML-Knoten.
    // Unterstuetzt:
    //   - Einfache Elemente:    "Belegart"      -> <Belegart>Order</Belegart>
    //   - Attribute:            "@type"         -> <Header type="Order"/>
    //   - Namespace-ignorierend: automatischer Fallback via local-name()
    local procedure GetValueFromNode(ParentNode: XmlNode; XmlElementName: Text): Text
    var
        FoundNode: XmlNode;
        XmlAttr: XmlAttribute;
        AttrName: Text;
        ParentElement: XmlElement;
        AttrEnumerator: XmlAttributeCollection;
        i: Integer;
    begin
        // Attribut-Zugriff: XML Element Name beginnt mit '@'
        if CopyStr(XmlElementName, 1, 1) = '@' then begin
            AttrName := CopyStr(XmlElementName, 2);
            if ParentNode.IsXmlElement() then begin
                ParentElement := ParentNode.AsXmlElement();
                if ParentElement.Attributes().Get(AttrName, XmlAttr) then
                    exit(XmlAttr.Value());
            end;
            exit('');
        end;

        // Direkter XPath-Zugriff
        if ParentNode.SelectSingleNode(XmlElementName, FoundNode) then
            exit(GetNodeText(FoundNode));

        // Namespace-Fallback: local-name() ignoriert Namespace-Praefix
        // z.B. "ns:Belegart" wird gefunden wenn XmlElementName="Belegart"
        if ParentNode.SelectSingleNode('*[local-name()=''' + XmlElementName + ''']', FoundNode) then
            exit(GetNodeText(FoundNode));

        exit('');
    end;

    local procedure HasAnyXMLElementNames(ReportNo: Integer): Boolean
    var
        ExMap: Record "HISExcel Mapping";
    begin
        ExMap.SetRange("Report No.", ReportNo);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        exit(not ExMap.IsEmpty());
    end;

    local procedure ProcessRootMapping(ExMapHeader: Record "HISExcel Mapping Header"; XmlDoc: XmlDocument; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        ExMap: Record "HISExcel Mapping";
        RowNo: Integer;
    begin
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange(Indent, 0);
        ExMap.SetRange("Related to Position", 0);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        if not ExMap.FindSet() then
            exit;
        RowNo := 1;
        repeat
            ProcessXPathNodes(ExMapHeader, ExMap, XmlDoc.AsXmlNode(), RowNo, ExcelBuffer);
        until ExMap.Next() = 0;
    end;

    local procedure ProcessXPathNodes(ExMapHeader: Record "HISExcel Mapping Header"; RootExMap: Record "HISExcel Mapping"; ParentNode: XmlNode; var RowNo: Integer; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        XmlNodeList: XmlNodeList;
        XmlNode: XmlNode;
        i: Integer;
    begin
        if not ParentNode.SelectNodes(RootExMap."XML Element Name", XmlNodeList) then
            exit;
        for i := 1 to XmlNodeList.Count do begin
            XmlNodeList.Get(i, XmlNode);
            WriteFieldsForNode(ExMapHeader, RootExMap, XmlNode, RowNo, ExcelBuffer);
            ProcessChildMappings(ExMapHeader, RootExMap.Position, XmlNode, RowNo, ExcelBuffer);
            RowNo += 1;
        end;
    end;

    local procedure WriteFieldsForNode(ExMapHeader: Record "HISExcel Mapping Header"; ParentExMap: Record "HISExcel Mapping"; ParentNode: XmlNode; RowNo: Integer; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        ExMap: Record "HISExcel Mapping";
        CellValue: Text;
    begin
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Related to Position", ParentExMap.Position);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        if not ExMap.FindSet() then
            exit;
        repeat
            if not HasChildMappings(ExMapHeader."Nr.", ExMap.Position) then begin
                CellValue := GetValueFromNode(ParentNode, ExMap."XML Element Name");
                InsertExcelBufferCell(ExcelBuffer, RowNo, ExMap.Position, CellValue);
            end;
        until ExMap.Next() = 0;
    end;

    local procedure ProcessChildMappings(ExMapHeader: Record "HISExcel Mapping Header"; ParentPosition: Integer; ParentNode: XmlNode; var RowNo: Integer; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        ExMap: Record "HISExcel Mapping";
        XmlNodeList: XmlNodeList;
        XmlNode: XmlNode;
        DetailRowNo: Integer;
        i: Integer;
    begin
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Related to Position", ParentPosition);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        if not ExMap.FindSet() then
            exit;
        repeat
            if HasChildMappings(ExMapHeader."Nr.", ExMap.Position) then
                if ParentNode.SelectNodes(ExMap."XML Element Name", XmlNodeList) then begin
                    DetailRowNo := RowNo;
                    for i := 1 to XmlNodeList.Count do begin
                        XmlNodeList.Get(i, XmlNode);
                        WriteFieldsForNode(ExMapHeader, ExMap, XmlNode, DetailRowNo, ExcelBuffer);
                        ProcessChildMappings(ExMapHeader, ExMap.Position, XmlNode, DetailRowNo, ExcelBuffer);
                        if i < XmlNodeList.Count then
                            DetailRowNo += 1;
                    end;
                    if XmlNodeList.Count > 1 then
                        RowNo := DetailRowNo;
                end;
        until ExMap.Next() = 0;
    end;

    local procedure HasChildMappings(ReportNo: Integer; Position: Integer): Boolean
    var
        ExMap: Record "HISExcel Mapping";
    begin
        ExMap.SetRange("Report No.", ReportNo);
        ExMap.SetRange("Related to Position", Position);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        exit(not ExMap.IsEmpty());
    end;

    local procedure GetNodeText(XmlNode: XmlNode): Text
    begin
        if XmlNode.IsXmlElement() then
            exit(XmlNode.AsXmlElement().InnerText());
        if XmlNode.IsXmlText() then
            exit(XmlNode.AsXmlText().Value());
        exit('');
    end;

    local procedure InsertExcelBufferCell(var ExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer; ColumnNo: Integer; CellValue: Text)
    begin
        if ExcelBuffer.Get(RowNo, ColumnNo) then begin
            ExcelBuffer."Cell Value as Text" := CopyStr(CellValue, 1, MaxStrLen(ExcelBuffer."Cell Value as Text"));
            ExcelBuffer.Modify();
        end else begin
            ExcelBuffer.Init();
            ExcelBuffer.Validate("Row No.", RowNo);
            ExcelBuffer.Validate("Column No.", ColumnNo);
            ExcelBuffer."Cell Value as Text" := CopyStr(CellValue, 1, MaxStrLen(ExcelBuffer."Cell Value as Text"));
            ExcelBuffer.Insert(true);
        end;
    end;

    // ============================================================
    // EXPORT
    // ============================================================
    // Zwei Export-Modi:
    // 1. ExportXMLFromExcelBuffer: Standard, nutzt ExcelBuffer (max. 2 Ebenen)
    // 2. ExportXMLDirect:          Liest direkt aus BC-Tabellen via Mapping
    //                              (beliebige Tiefe, wird automatisch gewaehlt
    //                               wenn Indent > 1 im Mapping vorhanden)
    // Excel/CSV bleiben voellg unveraendert.
    // ============================================================

    procedure ExportXMLFromExcelBuffer(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary; ParameterValue: Text; ParameterValue2: Text)
    begin
        if HasDeepHierarchy(ExMapHeader."Nr.") then
            ExportXMLDirect(ExMapHeader, ParameterValue, ParameterValue2)
        else
            ExportXMLFromExcelBufferInternal(ExMapHeader, ExcelBuffer);
    end;

    local procedure HasDeepHierarchy(ReportNo: Integer): Boolean
    var
        ExMap: Record "HISExcel Mapping";
    begin
        ExMap.SetRange("Report No.", ReportNo);
        ExMap.SetFilter(Indent, '>%1', 1);
        exit(not ExMap.IsEmpty());
    end;

    // Direkter Export aus BC-Tabellen - unabhaengig vom ExcelBuffer
    // Unterstuetzt beliebige Verschachtelungstiefe
    local procedure ExportXMLDirect(ExMapHeader: Record "HISExcel Mapping Header"; ParameterValue: Text; ParameterValue2: Text)
    var
        TempBlob: Codeunit "Temp Blob";
        OutStr: OutStream;
        InStr: InStream;
        XmlDoc: XmlDocument;
        RootElement: XmlElement;
        RecordElement: XmlElement;
        MainRecRef: RecordRef;
        RootElementName: Text;
        RecordElementName: Text;
        Filename: Text;
    begin
        GetRootAndRecordElementName(ExMapHeader, RootElementName, RecordElementName);

        XmlDoc := XmlDocument.Create();
        RootElement := XmlElement.Create(RootElementName);

        // Namespace setzen
        if ExMapHeader."XML Namespace URL" <> '' then
            if ExMapHeader."XML Namespace Prefix" = '' then
                RootElement.SetAttribute('xmlns', ExMapHeader."XML Namespace URL")
            else
                RootElement.SetAttribute('xmlns:' + ExMapHeader."XML Namespace Prefix", ExMapHeader."XML Namespace URL");

        // Haupttabelle direkt lesen
        MainRecRef.Open(ExMapHeader."Main Table No.");
        if ExMapHeader."View Formula" <> '' then
            MainRecRef.SetView(StrSubstNo(ExMapHeader."View Formula", ParameterValue, ParameterValue2));
        if MainRecRef.FindSet() then
            repeat
                RecordElement := XmlElement.Create(RecordElementName);
                // Kopffelder schreiben (Indent=0, Related to Position=0)
                WriteDirectFields(ExMapHeader, MainRecRef, 0, RecordElement);
                // Kinder rekursiv schreiben
                WriteDirectChildren(ExMapHeader, MainRecRef, 0, RecordElement);
                RootElement.Add(RecordElement);
            until MainRecRef.Next() = 0;
        MainRecRef.Close();

        WriteXmlToDownload(XmlDoc, ExMapHeader, RootElement, TempBlob, OutStr, InStr, Filename);
    end;

    // Schreibt Blattfelder einer Ebene direkt aus RecRef
    local procedure WriteDirectFields(ExMapHeader: Record "HISExcel Mapping Header"; var ParentRecRef: RecordRef; ParentPosition: Integer; var ParentElement: XmlElement)
    var
        ExMap: Record "HISExcel Mapping";
        FieldRef: FieldRef;
        CellValue: Text;
    begin
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Related to Position", ParentPosition);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        ExMap.SetFilter("Source Field No.", '<>%1', 0);
        if not ExMap.FindSet() then
            exit;
        repeat
            // Nur Blattfelder (keine Container)
            if not HasChildMappings(ExMapHeader."Nr.", ExMap.Position) then begin
                if ExMap."Source Table No." = ParentRecRef.Number then begin
                    GlobalLanguage(1033);
                    FieldRef := ParentRecRef.Field(ExMap."Source Field No.");
                    if Format(FieldRef.Class) = 'FlowField' then
                        FieldRef.CalcField();
                    CellValue := Format(FieldRef.Value);
                    GlobalLanguage(1031);
                    SetXmlValue(ParentElement, ExMap."XML Element Name", CellValue);
                end;
            end;
        until ExMap.Next() = 0;
    end;

    // Schreibt Container-Kinder einer Ebene rekursiv
    local procedure WriteDirectChildren(ExMapHeader: Record "HISExcel Mapping Header"; var ParentRecRef: RecordRef; ParentPosition: Integer; var ParentElement: XmlElement)
    var
        ExMap: Record "HISExcel Mapping";
        ChildRecRef: RecordRef;
        ChildElement: XmlElement;
        Keys: array[7] of Text[250];
        i: Integer;
        FieldRef: FieldRef;
    begin
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Related to Position", ParentPosition);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        ExMap.SetFilter("Source Field No.", '=%1', 0);
        if not ExMap.FindSet() then
            exit;
        repeat
            if HasChildMappings(ExMapHeader."Nr.", ExMap.Position) then begin
                // Keys aus Related to Field No. 1-7 lesen (nicht aus PK)
                // Damit kann z.B. No. aus SalesLine als Key fuer Item verwendet werden
                GlobalLanguage(1033);
                Clear(Keys);
                if ExMap."Related to Field No." <> 0 then begin
                    FieldRef := ParentRecRef.Field(ExMap."Related to Field No.");
                    Keys[1] := Format(FieldRef.Value);
                end;
                if ExMap."Related to Field No. 2" <> 0 then begin
                    FieldRef := ParentRecRef.Field(ExMap."Related to Field No. 2");
                    Keys[2] := Format(FieldRef.Value);
                end;
                if ExMap."Related to Field No. 3" <> 0 then begin
                    FieldRef := ParentRecRef.Field(ExMap."Related to Field No. 3");
                    Keys[3] := Format(FieldRef.Value);
                end;
                if ExMap."Related to Field No. 4" <> 0 then begin
                    FieldRef := ParentRecRef.Field(ExMap."Related to Field No. 4");
                    Keys[4] := Format(FieldRef.Value);
                end;
                if ExMap."Related to Field No. 5" <> 0 then begin
                    FieldRef := ParentRecRef.Field(ExMap."Related to Field No. 5");
                    Keys[5] := Format(FieldRef.Value);
                end;
                if ExMap."Related to Field No. 6" <> 0 then begin
                    FieldRef := ParentRecRef.Field(ExMap."Related to Field No. 6");
                    Keys[6] := Format(FieldRef.Value);
                end;
                if ExMap."Related to Field No. 7" <> 0 then begin
                    FieldRef := ParentRecRef.Field(ExMap."Related to Field No. 7");
                    Keys[7] := Format(FieldRef.Value);
                end;
                // Fallback: wenn keine Related Field No. gesetzt, PK-Felder verwenden
                if Keys[1] = '' then begin
                    for i := 1 to ParentRecRef.KeyIndex(1).FieldCount do begin
                        FieldRef := ParentRecRef.KeyIndex(1).FieldIndex(i);
                        Keys[i] := Format(FieldRef.Value);
                    end;
                end;
                GlobalLanguage(1031);

                ChildRecRef.Open(ExMap."Source Table No.");
                if ExMap."View Formula" <> '' then
                    ChildRecRef.SetView(StrSubstNo(ExMap."View Formula",
                        Keys[1], Keys[2], Keys[3], Keys[4], Keys[5], Keys[6], Keys[7]));
                if ChildRecRef.FindSet() then
                    repeat
                        ChildElement := XmlElement.Create(ExMap."XML Element Name");
                        WriteDirectFields(ExMapHeader, ChildRecRef, ExMap.Position, ChildElement);
                        WriteDirectChildren(ExMapHeader, ChildRecRef, ExMap.Position, ChildElement);
                        ParentElement.Add(ChildElement);
                    until ChildRecRef.Next() = 0;
                ChildRecRef.Close();
            end;
        until ExMap.Next() = 0;
    end;

    local procedure ExportXMLFromExcelBufferInternal(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        TempBlob: Codeunit "Temp Blob";
        OutStr: OutStream;
        InStr: InStream;
        XmlDoc: XmlDocument;
        RootElement: XmlElement;
        RecordElement: XmlElement;
        RowNos: List of [Integer];
        RowNo: Integer;
        RootElementName: Text;
        RecordElementName: Text;
        Filename: Text;
        LastHeaderKey: Text;
        CurrHeaderKey: Text;
        HeaderRowNo: Integer;
    begin
        GetRootAndRecordElementName(ExMapHeader, RootElementName, RecordElementName);

        // Datenzeilen sammeln
        ExcelBuffer.Reset();
        if ExMapHeader."First Data Row" <> 0 then
            ExcelBuffer.SetFilter("Row No.", '>=%1', ExMapHeader."First Data Row")
        else
            if ExMapHeader."No Header Info" then
                ExcelBuffer.SetFilter("Row No.", '>%1', 1)
            else
                ExcelBuffer.SetFilter("Row No.", '>=%1', 7);
        if ExcelBuffer.FindSet() then
            repeat
                if not RowNos.Contains(ExcelBuffer."Row No.") then
                    RowNos.Add(ExcelBuffer."Row No.");
            until ExcelBuffer.Next() = 0;
        ExcelBuffer.Reset();

        XmlDoc := XmlDocument.Create();
        RootElement := XmlElement.Create(RootElementName);

        // Namespace am Root-Element setzen (nur wenn konfiguriert)
        if ExMapHeader."XML Namespace URL" <> '' then begin
            if ExMapHeader."XML Namespace Prefix" = '' then
                // Default-Namespace: xmlns="http://..."
                RootElement.SetAttribute('xmlns', ExMapHeader."XML Namespace URL")
            else
                // Praefix-Namespace: xmlns:ns="http://..."
                RootElement.SetAttribute('xmlns:' + ExMapHeader."XML Namespace Prefix", ExMapHeader."XML Namespace URL");
        end;

        LastHeaderKey := '';
        HeaderRowNo := 0;

        foreach RowNo in RowNos do begin
            // Kopfzeile erkennen: keine Detail-Felder gefuellt
            if IsHeaderRow(ExMapHeader, ExcelBuffer, RowNo) then begin
                CurrHeaderKey := GetHeaderKey(ExMapHeader, ExcelBuffer, RowNo);
                if (CurrHeaderKey <> '') and (CurrHeaderKey <> LastHeaderKey) then begin
                    if LastHeaderKey <> '' then
                        RootElement.Add(RecordElement);
                    RecordElement := XmlElement.Create(RecordElementName);
                    HeaderRowNo := RowNo;
                    LastHeaderKey := CurrHeaderKey;
                end;
            end;

            if LastHeaderKey <> '' then
                WriteRowToXml(ExMapHeader, ExcelBuffer, HeaderRowNo, RowNo, RecordElement);
        end;

        if LastHeaderKey <> '' then
            RootElement.Add(RecordElement);

        WriteXmlToDownload(XmlDoc, ExMapHeader, RootElement, TempBlob, OutStr, InStr, Filename);
    end;

    // Kopfzeile = keine Detail-Spalten gefuellt
    local procedure IsHeaderRow(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer): Boolean
    var
        ExMap: Record "HISExcel Mapping";
    begin
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetFilter("Source Table No.", '<>%1', ExMapHeader."Main Table No.");
        ExMap.SetFilter("Related to Position", '<>%1', 0);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        if ExMap.FindSet() then
            repeat
                if GetCellValue(ExcelBuffer, RowNo, ExMap.Position) <> '' then
                    exit(false); // Detail-Wert vorhanden = Detailzeile
            until ExMap.Next() = 0;
        exit(true); // keine Detail-Werte = Kopfzeile
    end;

    // Kombinierten Schluessel aus allen Main Fields einer Row
    local procedure GetHeaderKey(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer): Text
    var
        ExMap: Record "HISExcel Mapping";
        KeyFieldNos: array[7] of Integer;
        i: Integer;
        Result: Text;
    begin
        KeyFieldNos[1] := ExMapHeader."Main Field No.";
        KeyFieldNos[2] := ExMapHeader."Main Field 2 No.";
        KeyFieldNos[3] := ExMapHeader."Main Field 3 No.";
        KeyFieldNos[4] := ExMapHeader."Main Field 4 No.";
        KeyFieldNos[5] := ExMapHeader."Main Field 5 No.";
        KeyFieldNos[6] := ExMapHeader."Main Field 6 No.";
        KeyFieldNos[7] := ExMapHeader."Main Field 7 No.";
        Result := '';
        for i := 1 to 7 do begin
            if KeyFieldNos[i] = 0 then
                break;
            ExMap.Reset();
            ExMap.SetRange("Report No.", ExMapHeader."Nr.");
            ExMap.SetRange("Source Table No.", ExMapHeader."Main Table No.");
            ExMap.SetRange("Source Field No.", KeyFieldNos[i]);
            if ExMap.FindFirst() then
                Result += GetCellValue(ExcelBuffer, RowNo, ExMap.Position) + '|';
        end;
        exit(Result);
    end;

    // HeaderRowNo = Row mit den Kopffeldern (fest pro Kopfsatz)
    // DetailRowNo = aktuelle Row
    local procedure WriteRowToXml(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary; HeaderRowNo: Integer; DetailRowNo: Integer; var ParentElement: XmlElement)
    var
        ExMap: Record "HISExcel Mapping";
        LeafExMap: Record "HISExcel Mapping";
        ChildElement: XmlElement;
        ContainerElement: XmlElement;
        FoundNode: XmlNode;
        HasValue: Boolean;
        CellValue: Text;
        ContainerName: Text;
        AllObj: Record AllObjWithCaption;
        IsFirstDetailRow: Boolean;
    begin
        IsFirstDetailRow := (HeaderRowNo = DetailRowNo);
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        if not ExMap.FindSet() then
            exit;
        repeat
            if StrPos(ExMap."XML Element Name", '/') = 0 then begin
                if (ExMap."Source Table No." = ExMapHeader."Main Table No.") and
                   (ExMap."Related to Position" = 0)
                then begin
                    // Kopffeld: nur einmal bei erster Row des Kopfsatzes
                    if IsFirstDetailRow then begin
                        CellValue := GetCellValue(ExcelBuffer, HeaderRowNo, ExMap.Position);
                        SetXmlValue(ParentElement, ExMap."XML Element Name", CellValue);
                    end;
                end else
                    if (ExMap."Source Table No." <> ExMapHeader."Main Table No.") and
                       (ExMap."Related to Position" <> 0)
                    then begin
                        // Container-Name = Tabellenname der Detail-Tabelle
                        AllObj.SetRange("Object Type", AllObj."Object Type"::Table);
                        AllObj.SetRange("Object ID", ExMap."Source Table No.");
                        if AllObj.FindFirst() then
                            ContainerName := SanitizeXmlName(AllObj."Object Name")
                        else
                            ContainerName := SanitizeXmlName(ExMap."XML Element Name");

                        LeafExMap.Reset();
                        LeafExMap.SetRange("Report No.", ExMapHeader."Nr.");
                        LeafExMap.SetRange("Related to Position", ExMap.Position);
                        LeafExMap.SetFilter("XML Element Name", '<>%1', '');
                        if LeafExMap.FindSet() then begin
                            // Hat Blattzeilen: Container-Struktur
                            HasValue := false;
                            repeat
                                if GetCellValue(ExcelBuffer, DetailRowNo, LeafExMap.Position) <> '' then
                                    HasValue := true;
                            until LeafExMap.Next() = 0;
                            if HasValue then begin
                                if not ParentElement.AsXmlNode().SelectSingleNode(ContainerName, FoundNode) then begin
                                    ContainerElement := XmlElement.Create(ContainerName);
                                    ParentElement.Add(ContainerElement);
                                end else
                                    ContainerElement := FoundNode.AsXmlElement();
                                ChildElement := XmlElement.Create(ExMap."XML Element Name");
                                LeafExMap.FindSet();
                                repeat
                                    CellValue := GetCellValue(ExcelBuffer, DetailRowNo, LeafExMap.Position);
                                    SetXmlValue(ChildElement, LeafExMap."XML Element Name", CellValue);
                                until LeafExMap.Next() = 0;
                                ContainerElement.Add(ChildElement);
                            end;
                        end else begin
                            // ExMap selbst ist Blattfeld, Container = Tabellenname
                            CellValue := GetCellValue(ExcelBuffer, DetailRowNo, ExMap.Position);
                            if CellValue <> '' then begin
                                if not ParentElement.AsXmlNode().SelectSingleNode(ContainerName, FoundNode) then begin
                                    ContainerElement := XmlElement.Create(ContainerName);
                                    ParentElement.Add(ContainerElement);
                                end else
                                    ContainerElement := FoundNode.AsXmlElement();
                                SetXmlValue(ContainerElement, ExMap."XML Element Name", CellValue);
                            end;
                        end;
                    end;
            end;
        until ExMap.Next() = 0;
    end;

    // Schreibt einen Wert als Attribut oder Kindelement in ein XML-Element.
    // XML Element Name beginnt mit '@' -> Attribut
    // sonst -> Kindelement
    local procedure SetXmlValue(var ParentElement: XmlElement; XmlElementName: Text; CellValue: Text)
    var
        ChildElement: XmlElement;
        AttrName: Text;
    begin
        if CopyStr(XmlElementName, 1, 1) = '@' then begin
            // Attribut: @attrname -> <Element attrname="value">
            AttrName := CopyStr(XmlElementName, 2);
            ParentElement.SetAttribute(AttrName, CellValue);
        end else begin
            // Kindelement: <XmlElementName>value</XmlElementName>
            ChildElement := XmlElement.Create(XmlElementName);
            ChildElement.Add(XmlText.Create(CellValue));
            ParentElement.Add(ChildElement);
        end;
    end;

    // Bereinigt einen Text fuer die Verwendung als XML-Elementname.
    // Entfernt alle Zeichen die in XML-Namen nicht erlaubt sind.
    local procedure SanitizeXmlName(Name: Text): Text
    begin
        // Leerzeichen, Sonderzeichen und XML-ungueltige Zeichen entfernen
        exit(DelChr(Name, '=', ' /\:*?"<>|&;,()[]{}#@!+=%^~`'''));
    end;

    local procedure GetCellValue(var ExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer; ColumnNo: Integer): Text
    begin
        ExcelBuffer.Reset();
        ExcelBuffer.SetRange("Row No.", RowNo);
        ExcelBuffer.SetRange("Column No.", ColumnNo);
        if ExcelBuffer.FindFirst() then
            exit(ExcelBuffer."Cell Value as Text");
        exit('');
    end;

    local procedure GetRootAndRecordElementName(ExMapHeader: Record "HISExcel Mapping Header"; var RootElementName: Text; var RecordElementName: Text)
    var
        AllObj: Record AllObjWithCaption;
    begin
        // Root = Description des Mapping-Headers (z.B. "XMLTest2")
        RootElementName := SanitizeXmlName(ExMapHeader.Description);
        // Record = Tabellenname der Haupttabelle (z.B. "SalesHeader")
        AllObj.SetRange("Object Type", AllObj."Object Type"::Table);
        AllObj.SetRange("Object ID", ExMapHeader."Main Table No.");
        if AllObj.FindFirst() then
            RecordElementName := SanitizeXmlName(AllObj."Object Name")
        else
            RecordElementName := RootElementName;
    end;

    local procedure WriteXmlToDownload(var XmlDoc: XmlDocument; ExMapHeader: Record "HISExcel Mapping Header"; var RootElement: XmlElement; var TempBlob: Codeunit "Temp Blob"; var OutStr: OutStream; var InStr: InStream; var Filename: Text)
    var
        StylesheetPI: XmlProcessingInstruction;
        XmlEncoding: TextEncoding;
    begin
        // Stylesheet PI muss VOR dem Root-Element stehen
        if ExMapHeader."XML Stylesheet URL" <> '' then begin
            StylesheetPI := XmlProcessingInstruction.Create(
                'xml-stylesheet',
                'type="text/xsl" href="' + ExMapHeader."XML Stylesheet URL" + '"');
            XmlDoc.Add(StylesheetPI);
        end;
        XmlDoc.Add(RootElement);

        // Encoding bestimmen
        case ExMapHeader."XML Encoding" of
            ExMapHeader."XML Encoding"::"UTF-16":
                XmlEncoding := TextEncoding::UTF16;
            ExMapHeader."XML Encoding"::"ISO-8859-1",
            ExMapHeader."XML Encoding"::"Windows-1252":
                XmlEncoding := TextEncoding::Windows;
            else
                XmlEncoding := TextEncoding::UTF8;
        end;

        TempBlob.CreateOutStream(OutStr, XmlEncoding);
        XmlDoc.WriteTo(OutStr);
        Clear(OutStr); // Stream-Position zuruecksetzen
        TempBlob.CreateInStream(InStr, XmlEncoding);
        Filename := DelChr(ExMapHeader.Description, '=', ' ') + '.xml';
        DownloadFromStream(InStr, '', '', 'XML-Dateien (*.xml)|*.xml', Filename);
    end;
}
