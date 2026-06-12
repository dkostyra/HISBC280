codeunit 50171 HISX2ExcelXMLHandler
{
    // ============================================================
    // XML Import Handler für X2Excel (Report 50053)
    // ============================================================
    // Liest eine XML-Datei und befüllt den TempExcelBuf analog
    // zum CSV- und Excel-Handler.
    //
    // Konzept: Die Mapping-Zeilen bilden die XML-Hierarchie ab:
    //   - "XML Element Name" = lokaler Elementname oder XPath
    //   - "Related to Position" = übergeordnetes Element (Hierarchie)
    //   - "Indent" = Tiefe im XML-Baum (wird automatisch gesetzt)
    //
    // Beispiel XML:
    //   <Orders>
    //     <Order>
    //       <OrderNo>4711</OrderNo>
    //       <Lines>
    //         <Line>
    //           <LineNo>1</LineNo>
    //           <Amount>100.00</Amount>
    //         </Line>
    //       </Lines>
    //     </Order>
    //   </Orders>
    //
    // Mapping-Zeilen dazu:
    //   Pos 1  Indent=0  XML Element Name=Orders/Order          (Root-Wiederholknoten)
    //   Pos 2  Indent=1  XML Element Name=OrderNo   RelTo=1
    //   Pos 3  Indent=1  XML Element Name=Lines/Line RelTo=1    (Detail-Wiederholknoten)
    //   Pos 4  Indent=2  XML Element Name=LineNo    RelTo=3
    //   Pos 5  Indent=2  XML Element Name=Amount    RelTo=3
    //
    // Im ExcelBuffer wird jede Hauptzeile als Row, jede
    // Mapping-Spalte als Column No. = Position abgebildet.
    // ============================================================

    procedure ImportXMLToExcelBuffer(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        FileInStream: InStream;
        XmlDoc: XmlDocument;
        Filename: Text;
        ErrXMLLoad: Label 'XML-Datei konnte nicht geladen werden: %1';
    begin
        if not UploadIntoStream('XML-Datei auswählen', '', 'XML-Dateien (*.xml)|*.xml', Filename, FileInStream) then
            exit;

        if not XmlDocument.ReadFrom(FileInStream, XmlDoc) then
            Error(ErrXMLLoad, Filename);

        ProcessRootMapping(ExMapHeader, XmlDoc, ExcelBuffer);
    end;

    local procedure ProcessRootMapping(ExMapHeader: Record "HISExcel Mapping Header"; XmlDoc: XmlDocument; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        ExMap: Record "HISExcel Mapping";
        RowNo: Integer;
    begin
        // Nur Root-Mapping-Zeilen verarbeiten (Indent = 0, kein Related to Position)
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
        // Alle Knoten zum XPath des Root-ExMap sammeln
        if not ParentNode.SelectNodes(RootExMap."XML Element Name", XmlNodeList) then
            exit;

        for i := 1 to XmlNodeList.Count do begin
            XmlNodeList.Get(i, XmlNode);
            // Felder dieser Ebene in ExcelBuffer schreiben
            WriteFieldsForNode(ExMapHeader, RootExMap, XmlNode, RowNo, ExcelBuffer);
            // Detail-Mapping-Zeilen (Related to Position = RootExMap.Position) rekursiv verarbeiten
            ProcessChildMappings(ExMapHeader, RootExMap.Position, XmlNode, RowNo, ExcelBuffer);
            RowNo += 1;
        end;
    end;

    local procedure WriteFieldsForNode(ExMapHeader: Record "HISExcel Mapping Header"; ParentExMap: Record "HISExcel Mapping"; ParentNode: XmlNode; RowNo: Integer; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        ExMap: Record "HISExcel Mapping";
        XmlNode: XmlNode;
        CellValue: Text;
    begin
        // Alle direkten Kind-Mapping-Zeilen dieser Ebene mit Feldwert schreiben
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Related to Position", ParentExMap.Position);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        if not ExMap.FindSet() then
            exit;

        repeat
            // Nur Blatt-Knoten (keine weiteren Kind-Mappings) hier schreiben
            if not HasChildMappings(ExMapHeader."Nr.", ExMap.Position) then begin
                CellValue := '';
                if ParentNode.SelectSingleNode(ExMap."XML Element Name", XmlNode) then
                    CellValue := GetNodeText(XmlNode);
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
        // Detail-Mapping-Zeilen suchen, die auf ParentPosition zeigen und selbst Kinder haben
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Related to Position", ParentPosition);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        if not ExMap.FindSet() then
            exit;

        repeat
            if HasChildMappings(ExMapHeader."Nr.", ExMap.Position) then
                // Wiederholknoten: für jeden gefundenen XML-Knoten eine neue Zeile
                if ParentNode.SelectNodes(ExMap."XML Element Name", XmlNodeList) then begin
                    DetailRowNo := RowNo;
                    for i := 1 to XmlNodeList.Count do begin
                        XmlNodeList.Get(i, XmlNode);
                        WriteFieldsForNode(ExMapHeader, ExMap, XmlNode, DetailRowNo, ExcelBuffer);
                        ProcessChildMappings(ExMapHeader, ExMap.Position, XmlNode, DetailRowNo, ExcelBuffer);
                        if i < XmlNodeList.Count then
                            DetailRowNo += 1;
                    end;
                    // RowNo auf letzte geschriebene Detailzeile anpassen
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
    // XML Export
    // ============================================================
    // Liest den befüllten TempExcelBuf und erzeugt eine XML-Datei
    // entsprechend der Mapping-Hierarchie.
    //
    // Ablauf:
    //   1. Root-Element aus der Root-Mapping-Zeile (Indent=0)
    //      z.B. "Orders/Order" → Root="Orders", Record="Order"
    //   2. Für jede Row No. im ExcelBuffer einen Datensatz-Knoten
    //   3. Für jeden Blattknoten den Zellwert als XML-Element
    //   4. Hierarchische Container (Indent>0 mit Kindern) als
    //      Zwischenknoten einfügen
    //   5. Datei zum Download anbieten
    // ============================================================

    procedure ExportXMLFromExcelBuffer(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary)
    var
        TempBlob: Codeunit "Temp Blob";
        OutStr: OutStream;
        InStr: InStream;
        XmlDoc: XmlDocument;
        RootElement: XmlElement;
        RecordElement: XmlElement;
        RootExMap: Record "HISExcel Mapping";
        HeaderColPos: Integer;
        RootElementName: Text;
        RecordElementName: Text;
        Filename: Text;
        SlashPos: Integer;
        LastHeaderKey: Text;
        CurrHeaderKey: Text;
    begin
        // Root- und Datensatz-Elementnamen aus Root-Mapping-Zeile (Indent=0) ermitteln
        RootExMap.SetRange("Report No.", ExMapHeader."Nr.");
        RootExMap.SetRange(Indent, 0);
        RootExMap.SetRange("Related to Position", 0);
        RootExMap.SetFilter("XML Element Name", '<>%1', '');
        if not RootExMap.FindFirst() then begin
            RootElementName := DelChr(ExMapHeader.Description, '=', ' ');
            RecordElementName := RootElementName;
        end else begin
            SlashPos := StrPos(RootExMap."XML Element Name", '/');
            if SlashPos <> 0 then begin
                RootElementName := CopyStr(RootExMap."XML Element Name", 1, SlashPos - 1);
                RecordElementName := CopyStr(RootExMap."XML Element Name", SlashPos + 1);
            end else begin
                RootElementName := RootExMap."XML Element Name";
                RecordElementName := RootExMap."XML Element Name";
            end;
        end;

        // Spaltenposition des Kopf-Schlüsselfeldes ermitteln (Main Field No. → ExMap.Position)
        // Diese Spalte identifiziert den Kopfsatz und dient zur Gruppierung
        HeaderColPos := GetHeaderKeyColumnPos(ExMapHeader);

        XmlDoc := XmlDocument.Create();
        RootElement := XmlElement.Create(RootElementName);

        // ExcelBuffer zeilenweise durchlaufen, nach Kopfschlüssel gruppieren
        ExcelBuffer.Reset();
        ExcelBuffer.SetCurrentKey("Row No.", "Column No.");
        if not ExcelBuffer.FindSet() then begin
            XmlDoc.Add(RootElement);
            WriteXmlToDownload(XmlDoc, ExMapHeader, TempBlob, OutStr, InStr, Filename);
            exit;
        end;

        LastHeaderKey := '';
        repeat
            if ExcelBuffer."Column No." = HeaderColPos then begin
                CurrHeaderKey := ExcelBuffer."Cell Value as Text";
                // Neuer Kopfsatz: vorherigen <Record>-Knoten abschließen und neuen beginnen
                if CurrHeaderKey <> LastHeaderKey then begin
                    if LastHeaderKey <> '' then
                        RootElement.Add(RecordElement);
                    RecordElement := XmlElement.Create(RecordElementName);
                    // Kopffelder für diese Row schreiben
                    BuildHeaderFields(ExMapHeader, ExcelBuffer, ExcelBuffer."Row No.", RootExMap.Position, RecordElement);
                    LastHeaderKey := CurrHeaderKey;
                end;
                // Detailzeile als Kind-Element anhängen
                BuildDetailFields(ExMapHeader, ExcelBuffer, ExcelBuffer."Row No.", RootExMap.Position, RecordElement);
            end;
        until ExcelBuffer.Next() = 0;

        // Letzten Record-Knoten hinzufügen
        if LastHeaderKey <> '' then
            RootElement.Add(RecordElement);

        XmlDoc.Add(RootElement);
        WriteXmlToDownload(XmlDoc, ExMapHeader, TempBlob, OutStr, InStr, Filename);
    end;

    // Liefert die ExMap.Position der Mapping-Zeile, die dem Main Field No. des Headers entspricht
    local procedure GetHeaderKeyColumnPos(ExMapHeader: Record "HISExcel Mapping Header"): Integer
    var
        ExMap: Record "HISExcel Mapping";
    begin
        if ExMapHeader."Main Field No." = 0 then
            exit(0);
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Source Table No.", ExMapHeader."Main Table No.");
        ExMap.SetRange("Source Field No.", ExMapHeader."Main Field No.");
        if ExMap.FindFirst() then
            exit(ExMap.Position);
        exit(0);
    end;

    // Schreibt die Kopffelder (Indent=1, Source Table = Main Table) für eine Row
    local procedure BuildHeaderFields(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer; ParentPosition: Integer; var ParentElement: XmlElement)
    var
        ExMap: Record "HISExcel Mapping";
        ChildElement: XmlElement;
        CellValue: Text;
        ElementName: Text;
    begin
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Related to Position", ParentPosition);
        ExMap.SetRange("Source Table No.", ExMapHeader."Main Table No.");
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        if not ExMap.FindSet() then
            exit;
        repeat
            if not HasChildMappings(ExMapHeader."Nr.", ExMap.Position) then begin
                ElementName := GetLeafElementName(ExMap."XML Element Name");
                CellValue := GetCellValue(ExcelBuffer, RowNo, ExMap.Position);
                ChildElement := XmlElement.Create(ElementName);
                ChildElement.Add(XmlText.Create(CellValue));
                ParentElement.Add(ChildElement);
            end;
        until ExMap.Next() = 0;
    end;

    // Schreibt eine Detailzeile als Container-Knoten mit seinen Blattfeldern
    local procedure BuildDetailFields(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer; ParentPosition: Integer; var ParentElement: XmlElement)
    var
        ExMap: Record "HISExcel Mapping";
        ContainerElement: XmlElement;
        DetailElement: XmlElement;
        ChildElement: XmlElement;
        LeafExMap: Record "HISExcel Mapping";
        FoundNode: XmlNode;
        CellValue: Text;
        ContainerName: Text;
        ElementName: Text;
        SlashPos: Integer;
    begin
        // Detail-Mapping-Zeilen = Kinder des Root, die NICHT zur Main Table gehören
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Related to Position", ParentPosition);
        ExMap.SetFilter("Source Table No.", '<>%1', ExMapHeader."Main Table No.");
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        if not ExMap.FindSet() then
            exit;
        repeat
            if HasChildMappings(ExMapHeader."Nr.", ExMap.Position) then begin
                SlashPos := StrPos(ExMap."XML Element Name", '/');
                // Container "Lines" mit Kind "Line" aufbauen
                if SlashPos <> 0 then begin
                    ContainerName := CopyStr(ExMap."XML Element Name", 1, SlashPos - 1);
                    ElementName := CopyStr(ExMap."XML Element Name", SlashPos + 1);
                    // Suche ob Container-Knoten im ParentElement schon existiert
                    ContainerElement := XmlElement.Create(ContainerName);
                    if not ParentElement.AsXmlNode().SelectSingleNode(ContainerName, FoundNode) then begin
                        ContainerElement := XmlElement.Create(ContainerName);
                        ParentElement.Add(ContainerElement);
                    end else
                        ContainerElement := FoundNode.AsXmlElement();
                end else begin
                    ElementName := ExMap."XML Element Name";
                    ContainerElement := ParentElement;
                end;
                DetailElement := XmlElement.Create(ElementName);
                // Blattfelder des Detail-Knotens für diese Row schreiben
                LeafExMap.SetRange("Report No.", ExMapHeader."Nr.");
                LeafExMap.SetRange("Related to Position", ExMap.Position);
                LeafExMap.SetFilter("XML Element Name", '<>%1', '');
                if LeafExMap.FindSet() then
                    repeat
                        CellValue := GetCellValue(ExcelBuffer, RowNo, LeafExMap.Position);
                        ChildElement := XmlElement.Create(GetLeafElementName(LeafExMap."XML Element Name"));
                        ChildElement.Add(XmlText.Create(CellValue));
                        DetailElement.Add(ChildElement);
                    until LeafExMap.Next() = 0;
                ContainerElement.Add(DetailElement);
            end;
        until ExMap.Next() = 0;
    end;

    local procedure GetLeafElementName(XMLElementName: Text[250]): Text
    var
        SlashPos: Integer;
    begin
        SlashPos := StrPos(XMLElementName, '/');
        if SlashPos <> 0 then
            exit(CopyStr(XMLElementName, SlashPos + 1));
        exit(XMLElementName);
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

    local procedure WriteXmlToDownload(var XmlDoc: XmlDocument; ExMapHeader: Record "HISExcel Mapping Header"; var TempBlob: Codeunit "Temp Blob"; var OutStr: OutStream; var InStr: InStream; var Filename: Text)
    begin
        TempBlob.CreateOutStream(OutStr, TextEncoding::UTF8);
        XmlDoc.WriteTo(OutStr);
        TempBlob.CreateInStream(InStr, TextEncoding::UTF8);
        Filename := DelChr(ExMapHeader.Description, '=', ' ') + '.xml';
        DownloadFromStream(InStr, '', '', 'XML-Dateien (*.xml)|*.xml', Filename);
    end;

    local procedure BuildXmlRecord(ExMapHeader: Record "HISExcel Mapping Header"; var ExcelBuffer: Record "Excel Buffer" temporary; RowNo: Integer; ParentPosition: Integer; var ParentElement: XmlElement)
    var
        ExMap: Record "HISExcel Mapping";
        ChildElement: XmlElement;
        ContainerElement: XmlElement;
        CellValue: Text;
        ElementName: Text;
        SlashPos: Integer;
    begin
        ExMap.SetRange("Report No.", ExMapHeader."Nr.");
        ExMap.SetRange("Related to Position", ParentPosition);
        ExMap.SetFilter("XML Element Name", '<>%1', '');
        if not ExMap.FindSet() then
            exit;
        repeat
            SlashPos := StrPos(ExMap."XML Element Name", '/');
            if SlashPos <> 0 then
                ElementName := CopyStr(ExMap."XML Element Name", SlashPos + 1)
            else
                ElementName := ExMap."XML Element Name";
            if HasChildMappings(ExMapHeader."Nr.", ExMap.Position) then begin
                if SlashPos <> 0 then begin
                    ContainerElement := XmlElement.Create(CopyStr(ExMap."XML Element Name", 1, SlashPos - 1));
                    ChildElement := XmlElement.Create(ElementName);
                    BuildXmlRecord(ExMapHeader, ExcelBuffer, RowNo, ExMap.Position, ChildElement);
                    ContainerElement.Add(ChildElement);
                    ParentElement.Add(ContainerElement);
                end else begin
                    ChildElement := XmlElement.Create(ElementName);
                    BuildXmlRecord(ExMapHeader, ExcelBuffer, RowNo, ExMap.Position, ChildElement);
                    ParentElement.Add(ChildElement);
                end;
            end else begin
                CellValue := GetCellValue(ExcelBuffer, RowNo, ExMap.Position);
                ChildElement := XmlElement.Create(ElementName);
                ChildElement.Add(XmlText.Create(CellValue));
                ParentElement.Add(ChildElement);
            end;
        until ExMap.Next() = 0;
    end;
}
