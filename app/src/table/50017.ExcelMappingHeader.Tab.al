table 50017 "HISExcel Mapping Header"
{
    Caption = 'Excel Mapping Header';
    DataClassification = CustomerContent;
    DrillDownPageId = "HISExcel Mapping List";
    LookupPageId = "HISExcel Mapping List";
    fields
    {
        field(1; "Nr."; Integer)
        {
            AutoIncrement = true;
            Caption = 'No.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; "Main Table No."; Integer)
        {
            Caption = 'Main Table No.';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Table));
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                Validate("Key Index", 1);
            end;
        }
        field(4; "Main Table Description"; Text[100])
        {
            CalcFormula = lookup(AllObjWithCaption."Object Name" where("Object ID" = field("Main Table No.")));
            Caption = 'Main Table Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Main Field No."; Integer)
        {
            Caption = 'Main Field No.';
            TableRelation = Field."No." where(TableNo = field("Main Table No."));
        }
        field(6; "Main Field Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Main Table No."),
                                                        "No." = field("Main Field No.")));
            Caption = 'Main Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Key Index"; Integer)
        {
            Caption = 'Key Index';
            TableRelation = Key."No." where(TableNo = field("Main Table No."));
            ToolTip = 'Use this field to specify the key Number for sorting primary table.';

            trigger OnValidate()
            var
                rKey: Record "Key";
            begin
                if rKey.Get("Main Table No.", "Key Index") then
                    Key := rKey.Key;
            end;
        }
        field(8; "Key"; Text[250])
        {
            Caption = 'Key';
            Editable = false;
        }
        field(10; "View Formula"; Text[250])
        {
            Caption = 'View Formula';
            ToolTip = 'View Formula is only used for Export. Use for example "WHERE(field name=CONST(%1))". Placeholders: %1=Parameter Value, %2=Parameter Value 2, %6=Date Filter Value, %7=Period Filter Value';
        }
        field(11; "Date Filter"; Text[100])
        {
            Caption = 'Date Filter';
            ToolTip = 'Init Value for Date Filter';

            trigger OnValidate()
            var
                FilterHelper: Codeunit "Filter Helper Triggers";
                MyDateFilter: Text;
            begin
                FilterHelper.MakeDateFilter(MyDateFilter);
                "Date Filter" := CopyStr(MyDateFilter, 1, MaxStrLen("Date Filter"));
            end;
        }
        field(12; "Date Filter Field No."; Integer)
        {
            Caption = 'Main Filter Field No.';
            TableRelation = Field."No." where(TableNo = field("Main Table No."),
                                               Type = const(Date));
        }
        field(13; "Date Filter Field Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Main Table No."),
                                                        "No." = field("Date Filter Field No.")));
            Caption = 'Main Filter Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Main Field 2 No."; Integer)
        {
            Caption = 'Main Field 2 No.';
            TableRelation = Field."No." where(TableNo = field("Main Table No."));
        }
        field(21; "Main Field 2 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Main Table No."),
                                                        "No." = field("Main Field 2 No.")));
            Caption = 'Main Field 2 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Main Field 3 No."; Integer)
        {
            Caption = 'Main Field 3 No.';
            TableRelation = Field."No." where(TableNo = field("Main Table No."));
        }
        field(23; "Main Field 3 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Main Table No."),
                                                        "No." = field("Main Field 3 No.")));
            Caption = 'Main Field 3 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Main Field 4 No."; Integer)
        {
            Caption = 'Main Field 4 No.';
            TableRelation = Field."No." where(TableNo = field("Main Table No."));
        }
        field(25; "Main Field 4 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Main Table No."),
                                                        "No." = field("Main Field 4 No.")));
            Caption = 'Main Field 4 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(26; "Main Field 5 No."; Integer)
        {
            Caption = 'Main Field 5 No.';
            TableRelation = Field."No." where(TableNo = field("Main Table No."));
        }
        field(27; "Main Field 5 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Main Table No."),
                                                        "No." = field("Main Field 5 No.")));
            Caption = 'Main Field 5 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "Main Field 6 No."; Integer)
        {
            Caption = 'Main Field 6 No.';
            TableRelation = Field."No." where(TableNo = field("Main Table No."));
        }
        field(29; "Main Field 6 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Main Table No."),
                                                        "No." = field("Main Field 6 No.")));
            Caption = 'Main Field 6 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(30; "Parameter Field No."; Integer)
        {
            Caption = 'Parameter Field No.';
            TableRelation = Field."No." where(TableNo = field("Main Table No."));
        }
        field(31; "Parameter Field Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Main Table No."),
                                                        "No." = field("Parameter Field No.")));
            Caption = 'Parameter Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(32; "Parameter Field Value"; Text[100])
        {
            Caption = 'Parameter Field Value';
        }
        field(33; "Main Field 7 No."; Integer)
        {
            Caption = 'Main Field 7 No.';
            TableRelation = Field."No." where(TableNo = field("Main Table No."));
        }
        field(34; "Main Field 7 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Main Table No."),
                                                        "No." = field("Main Field 7 No.")));
            Caption = 'Main Field 7 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(35; "Period Filter"; Option)
        {
            Caption = 'Period Filter';
            OptionCaption = ' ,Day,Week,Month,Quarter,Year';
            OptionMembers = " ",Day,Week,Month,Quarter,Year;
        }
        field(36; "Parameter Field No. 2"; Integer)
        {
            Caption = 'Parameter Field No.';
            TableRelation = Field."No." where(TableNo = field("Main Table No."));
        }
        field(37; "Parameter Field Name 2"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Main Table No."),
                                                        "No." = field("Parameter Field No. 2")));
            Caption = 'Parameter Field Name 2';
            Editable = false;
            FieldClass = FlowField;
        }
        field(38; "Parameter Field Value 2"; Text[100])
        {
            Caption = 'Parameter Field Value 2';
        }
        field(40; "New Tab per Record"; Boolean)
        {
            Caption = 'New Tab per Record';
        }
        field(41; "New Tab Main Field Ref."; Integer)
        {
            Caption = 'New Tab Main Field Ref.';
        }
        field(43; "Detail Table No."; Integer)
        {
            Caption = 'Detail Table No.';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Table));
        }
        field(44; CSV; Boolean)
        {
            Caption = 'CSV Format';
            ToolTip = 'Set to true when you want to import or export CSV Files instad of Excel Files. No Sheet functionality.';
        }
        field(48; XML; Boolean)
        {
            Caption = 'XML Format';
            ToolTip = 'Set to true when you want to import or export XML files. Use "XML Element Name" on mapping lines to define the XPath per field.';

            trigger OnValidate()
            begin
                if XML then begin
                    "No Header Info" := true;
                    if "First Data Row" = 0 then
                        "First Data Row" := 1;
                    if "XML Stylesheet URL" = '' then
                        "XML Stylesheet URL" := DelChr(Description, '=', ' ') + '.xsl';
                end;
            end;
        }
        field(49; "XML Stylesheet URL"; Text[250])
        {
            Caption = 'XML Stylesheet URL';
            ToolTip = 'Optional: URL oder Pfad zur XSL/CSS-Stylesheet-Datei. Wird als Processing Instruction in die XML-Ausgabe eingefuegt. Beispiel: style.xsl oder https://server/style.xsl';
        }
        field(51; "XML Namespace URL"; Text[250])
        {
            Caption = 'XML Namespace URL';
            ToolTip = 'Optional: Namespace-URI fuer das Root-Element. Beispiel: http://example.com/sales. Wird als xmlns-Attribut in das Root-Element eingefuegt.';
        }
        field(52; "XML Namespace Prefix"; Text[20])
        {
            Caption = 'XML Namespace Prefix';
            ToolTip = 'Optional: Praefix fuer den Namespace. Leer = Default-Namespace (xmlns=...). Mit Praefix z.B. "ns" ergibt xmlns:ns="...".';
        }
        field(53; "XML Encoding"; Option)
        {
            Caption = 'XML Encoding';
            InitValue = "UTF-8";
            OptionCaption = 'UTF-8,UTF-16,ISO-8859-1,Windows-1252';
            OptionMembers = "UTF-8","UTF-16","ISO-8859-1","Windows-1252";
            ToolTip = 'Encoding fuer die XML-Ausgabe. Standard: UTF-8. Beeinflusst nur den XML-Export, nicht Excel/CSV.';
        }
        field(45; Company; Text[50])
        {
            Caption = 'Company';
            TableRelation = Company.Name;
            ToolTip = 'Only available for Exports';
        }
        field(46; "CSV Delimiter"; Text[1])
        {
            Caption = 'CSV Delimiter';
            ToolTip = 'Possible Values: Semicolon [;], Comma [,] and Pipe [|]. Only used vor CSV Import/Export.';
        }
        field(47; "File Encoding"; Option)
        {
            Caption = 'File Encoding';
            InitValue = WINDOWS;
            OptionCaption = 'MS-DOS,UTF-8,UTF-16,WINDOWS';
            OptionMembers = "MS-DOS","UTF-8","UTF-16",WINDOWS;
        }
        field(50; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Offen,Freigegeben';
            OptionMembers = Open,Released;
        }
        field(60; "Import Only"; Boolean)
        {
            Caption = 'Import Only';
            ToolTip = 'Set to true if you want to import new Records. All destination primary key fields must be served with valid data. You can use features on Line level to calculate next Line No. or to get a Number out of a No. Series.';
        }
        field(61; "Run Insert Trigger"; Boolean)
        {
            Caption = 'Run Insert Trigger';
        }
        field(62; "Delayed Insert"; Boolean)
        {
            Caption = 'Delayed Insert';
        }
        field(65; "No Header Info"; Boolean)
        {
            Caption = 'No Header Info';
            ToolTip = 'Allows to Import Fields without Header Info Validation.';
        }
        field(70; "Pre-Processing Codeunit"; Integer)
        {
            Caption = 'Pre-Processing Codeunit';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Codeunit));
        }
        field(71; "Post-Processing Codeunit"; Integer)
        {
            Caption = 'Post-Processing Codeunit';
            TableRelation = AllObjWithCaption."Object ID";
        }
        field(79; "Header Row No."; Integer)
        {
            Caption = 'Herder Row No.';
        }
        field(80; "First Data Row"; Integer)
        {
            Caption = 'First Data Row';
            ToolTip = 'Specify the row number where the data container begins.';
        }
        field(81; "Import Reference Column No."; Integer)
        {
            Caption = 'Import Reference Column No.';
            ToolTip = 'Specify the comumn no, which contains data for every record. All records without data in this column will not be imported.';
        }
        field(82; "Import Sheet Name"; Text[30])
        {
            Caption = 'Import Sheet Name';
            ToolTip = 'Specify the Sheet name to be imported from an Excel file.';
        }
        field(85; "Decimal separator"; Text[1])
        {
            Caption = 'Decimal separator';
            ToolTip = 'Defines the Decimal Separator which will be converted to the local decimal format.';
        }
        field(90; "Debug Mode"; Boolean)
        {
            Caption = 'Debug Mode';
            ToolTip = 'If enabled, the Excel Buffer content is displayed before import/export for review. You can confirm or cancel the operation.';
        }
        field(100; "Page ID"; Integer)
        {
            Caption = 'Call from Page ID';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Page));
        }
        field(101; "Use Page Filter"; Boolean)
        {
            Caption = 'Use Page Filter';
            ToolTip = 'If enabled, the filter of the calling page record is merged into the View Formula when running the mapping.';
        }
    }

    keys
    {
        key(Key1; "Nr.")
        {
            Clustered = true;
        }
    }

    trigger OnDelete()
    var
        ExcelMapping: Record "HISExcel Mapping";
    begin
        ExcelMapping.SetRange("Report No.", "Nr.");
        ExcelMapping.DeleteAll();
    end;

    internal procedure ReadXMLDefinitionFromFile()
    var
        ExMapLine: Record "HISExcel Mapping";
        XmlDoc: XmlDocument;
        RootElement: XmlElement;
        RecordNode: XmlNode;
        RecordElement: XmlElement;
        XmlAttr: XmlAttribute;
        XmlNodeList: XmlNodeList;
        FileInStream: InStream;
        Filename: Text;
        RecordElementName: Text;
        AllObj: Record AllObjWithCaption;
        pos: Integer;
        i: Integer;
        ConfirmQst: Label 'All Mapping Lines will be replaced. Do you want to continue?';
        ErrNoRecordLbl: Label 'No record elements found in XML file.';
        ErrXMLLoad: Label 'XML file could not be loaded.';
    begin
        ExMapLine.SetRange("Report No.", Rec."Nr.");
        if not ExMapLine.IsEmpty then
            if not Confirm(ConfirmQst, true) then
                exit;
        ExMapLine.DeleteAll();

        if not UploadIntoStream('XML-Datei auswaehlen', '', 'XML-Dateien (*.xml)|*.xml', Filename, FileInStream) then
            exit;
        if not XmlDocument.ReadFrom(FileInStream, XmlDoc) then
            Error(ErrXMLLoad);

        // Record-Elementname bestimmen (analog Export/Import)
        AllObj.SetRange("Object Type", AllObj."Object Type"::Table);
        AllObj.SetRange("Object ID", Rec."Main Table No.");
        if AllObj.FindFirst() then
            RecordElementName := DelChr(AllObj."Object Name", '=', ' /\:*?"<>|&;,()[]{}#@!+=%^~`''')
        else
            RecordElementName := DelChr(Rec.Description, '=', ' ');

        // Ersten Record-Knoten suchen
        XmlDoc.GetRoot(RootElement);
        if not RootElement.SelectNodes(RecordElementName, XmlNodeList) then
            if not RootElement.AsXmlNode().SelectNodes('*', XmlNodeList) then
                Error(ErrNoRecordLbl);
        if XmlNodeList.Count = 0 then
            Error(ErrNoRecordLbl);

        XmlNodeList.Get(1, RecordNode);
        RecordElement := RecordNode.AsXmlElement();

        pos := 0;

        // Attribute des Record-Elements als Mapping-Zeilen
        for i := 1 to RecordElement.Attributes().Count do begin
            RecordElement.Attributes().Get(i, XmlAttr);
            pos += 1;
            ExMapLine.Init();
            ExMapLine."Report No." := Rec."Nr.";
            ExMapLine.Position := pos;
            ExMapLine."XML Element Name" := CopyStr('@' + XmlAttr.Name(), 1, MaxStrLen(ExMapLine."XML Element Name"));
            ExMapLine.Headline := CopyStr(
                RecordElement.Name() + '.' + XmlAttr.Name(),
                1, MaxStrLen(ExMapLine.Headline));
            if Rec."Main Table No." <> 0 then
                ExMapLine.Validate("Source Table No.", Rec."Main Table No.");
            ExMapLine.Insert();
        end;

        // Kindelemente des Record-Elements als Mapping-Zeilen (rekursiv)
        // Container-Zeile selbst wird NICHT angelegt, nur die Blattfelder mit Präfix
        CreateMappingLinesFromElement(RecordElement, 0, pos);
    end;

    local procedure CreateMappingLinesFromElement(ParentElement: XmlElement; ParentPosition: Integer; var pos: Integer)
    var
        ExMapLine: Record "HISExcel Mapping";
        XmlNodeList: XmlNodeList;
        ChildNode: XmlNode;
        ChildElement: XmlElement;
        GrandChildList: XmlNodeList;
        ContainerPos: Integer;
        AddedNames: List of [Text];
        ElementName: Text;
        i: Integer;
    begin
        ParentElement.AsXmlNode().SelectNodes('*', XmlNodeList);
        for i := 1 to XmlNodeList.Count do begin
            XmlNodeList.Get(i, ChildNode);
            if ChildNode.IsXmlElement() then begin
                ChildElement := ChildNode.AsXmlElement();
                ElementName := ChildElement.Name();
                ChildElement.AsXmlNode().SelectNodes('*', GrandChildList);
                if GrandChildList.Count > 0 then begin
                    // Container-Element: Zeile anlegen fuer Related to Position der Kinder
                    // Headline leer lassen - Container ist kein Datenfeld
                    if not AddedNames.Contains(ElementName) then begin
                        AddedNames.Add(ElementName);
                        pos += 1;
                        ContainerPos := pos;
                        ExMapLine.Init();
                        ExMapLine."Report No." := Rec."Nr.";
                        ExMapLine.Position := ContainerPos;
                        ExMapLine."Related to Position" := ParentPosition;
                        ExMapLine.Indent := GetIndentFromPosition(ParentPosition);
                        ExMapLine."XML Element Name" := CopyStr(ElementName, 1, MaxStrLen(ExMapLine."XML Element Name"));
                        ExMapLine.Headline := '';
                        if Rec."Detail Table No." <> 0 then begin
                            ExMapLine.Validate("Source Table No.", Rec."Detail Table No.");
                            // View Formula aus gemeinsamem Primaerschluessel ableiten
                            SetDetailViewFormula(ExMapLine);
                        end;
                        ExMapLine.Insert();
                        CreateMappingLinesFromElement(ChildElement, ContainerPos, pos);
                    end;
                end else begin
                    // Blatt-Element
                    if not AddedNames.Contains(ElementName) then begin
                        AddedNames.Add(ElementName);
                        pos += 1;
                        ExMapLine.Init();
                        ExMapLine."Report No." := Rec."Nr.";
                        ExMapLine.Position := pos;
                        ExMapLine."Related to Position" := ParentPosition;
                        ExMapLine.Indent := GetIndentFromPosition(ParentPosition);
                        ExMapLine."XML Element Name" := CopyStr(ElementName, 1, MaxStrLen(ExMapLine."XML Element Name"));
                        ExMapLine.Headline := CopyStr(
                            ParentElement.Name() + '.' + ElementName,
                            1, MaxStrLen(ExMapLine.Headline));
                        if ParentPosition <> 0 then begin
                            if Rec."Detail Table No." <> 0 then
                                ExMapLine.Validate("Source Table No.", Rec."Detail Table No.");
                        end else
                            if Rec."Main Table No." <> 0 then
                                ExMapLine.Validate("Source Table No.", Rec."Main Table No.");
                        ExMapLine.Insert();
                    end;
                end;
            end;
        end;
    end;

    local procedure SetDetailViewFormula(var ExMapLine: Record "HISExcel Mapping")
    var
        MainKeyRef: KeyRef;
        DetailKeyRef: KeyRef;
        MainRecRef: RecordRef;
        DetailRecRef: RecordRef;
        MainFieldRef: FieldRef;
        DetailFieldRef: FieldRef;
        WhereConstLbl: Label 'WHERE(%1=CONST(';
        ConstLbl: Label ',%1=CONST(';
        ViewFormula: Text[250];
        RelatedFieldIdx: Integer;
        m: Integer;
        d: Integer;
    begin
        // Primaerschluessel beider Tabellen lesen
        MainRecRef.Open(Rec."Main Table No.");
        DetailRecRef.Open(ExMapLine."Source Table No.");
        MainKeyRef := MainRecRef.KeyIndex(1);
        DetailKeyRef := DetailRecRef.KeyIndex(1);
        ViewFormula := '';
        RelatedFieldIdx := 1;

        // Detail-PK-Felder die auch im Main-PK vorkommen -> Related to Field No.
        for d := 1 to DetailKeyRef.FieldCount do begin
            DetailFieldRef := DetailKeyRef.FieldIndex(d);
            for m := 1 to MainKeyRef.FieldCount do begin
                MainFieldRef := MainKeyRef.FieldIndex(m);
                if DetailFieldRef.Name = MainFieldRef.Name then begin
                    // Gemeinsames Feld gefunden
                    case RelatedFieldIdx of
                        1:
                            begin
                                ExMapLine."Related to Field No." := DetailFieldRef.Number;
                                ViewFormula := CopyStr(
                                    StrSubstNo(WhereConstLbl, DetailFieldRef.Name) + '%1)',
                                    1, MaxStrLen(ViewFormula));
                            end;
                        2:
                            begin
                                ExMapLine."Related to Field No. 2" := DetailFieldRef.Number;
                                ViewFormula := CopyStr(
                                    ViewFormula + StrSubstNo(ConstLbl, DetailFieldRef.Name) + '%2)',
                                    1, MaxStrLen(ViewFormula));
                            end;
                        3:
                            begin
                                ExMapLine."Related to Field No. 3" := DetailFieldRef.Number;
                                ViewFormula := CopyStr(
                                    ViewFormula + StrSubstNo(ConstLbl, DetailFieldRef.Name) + '%3)',
                                    1, MaxStrLen(ViewFormula));
                            end;
                        4:
                            begin
                                ExMapLine."Related to Field No. 4" := DetailFieldRef.Number;
                                ViewFormula := CopyStr(
                                    ViewFormula + StrSubstNo(ConstLbl, DetailFieldRef.Name) + '%4)',
                                    1, MaxStrLen(ViewFormula));
                            end;
                    end;
                    RelatedFieldIdx += 1;
                end;
            end;
        end;

        if ViewFormula <> '' then begin
            ExMapLine."View Formula" := CopyStr(ViewFormula + ')', 1, MaxStrLen(ExMapLine."View Formula"));
            ExMapLine."Related to Table No." := ExMapLine."Source Table No.";
        end;

        MainRecRef.Close();
        DetailRecRef.Close();
    end;

    local procedure GetIndentFromPosition(ParentPosition: Integer): Integer
    var
        ExMapLine: Record "HISExcel Mapping";
    begin
        if ParentPosition = 0 then
            exit(0);
        if ExMapLine.Get(Rec."Nr.", ParentPosition) then
            exit(ExMapLine.Indent + 1);
        exit(1);
    end;

    internal procedure ReadDefinitionFromFile()
    var
        TempExcelBuf: Record "Excel Buffer" temporary;
        ExMapLine: Record "HISExcel Mapping";
        X2ExcelCSVHandler: Codeunit HISX2ExcelCSVHandler;
        ConfirmQst: Label 'All Mapping Lines will be replaced. Do you want to continue?';
    begin
        Rec.TestField("Header Row No.");
        ExMapLine.SetRange("Report No.", Rec."Nr.");
        if not ExMapLine.IsEmpty then
            if not Confirm(ConfirmQst, true) then
                exit;
        ExMapLine.DeleteAll();
        Clear(TempExcelBuf);
        TempExcelBuf.DeleteAll();
        if Rec.CSV then
            X2ExcelCSVHandler.ImportCSVToExcelBuffer(Rec, TempExcelBuf)
        else
            LocalImportExcelFileToExcelBuffer(TempExcelBuf);
        ExMapLine.Reset();
        TempExcelBuf.SetRange("Row No.", Rec."Header Row No.");
        if TempExcelBuf.FindSet() then
            repeat
                ExMapLine.Init();
                ExMapLine."Report No." := Rec."Nr.";
                ExMapLine.Validate(Position, TempExcelBuf."Column No.");
                ExMapLine.Headline := CopyStr(TempExcelBuf."Cell Value as Text", 1, MaxStrLen(ExMapLine.Headline));
                ExMapLine.Insert();
            until TempExcelBuf.Next() = 0;

        TempExcelBuf.CloseBook();
    end;

    internal procedure RunExcelDefinition(PageToExportID: Integer)
    var
        EmptyRecRef: RecordRef;
    begin
        RunExcelDefinitionWithFilter(PageToExportID, EmptyRecRef);
    end;

    internal procedure RunExcelDefinitionWithFilter(PageToExportID: Integer; var pSourceRecRef: RecordRef)
    var
        PageFilterRec: Record "HISExcel Mapping Header";
        X2Excel: Report HISX2Excel;
        ExcelMappingList: Page "HISExcel Mapping List";
        ErrNoMappingFoundLabel: Label 'No Excel Import/Export Definition found for page %1.';
    begin
        Rec.FilterGroup(2);
        Rec.SetRange("Page ID", PageToExportID);
        Rec.SetRange(Status, Rec.Status::Released);
        Rec.FilterGroup(0);
        if not Rec.FindFirst() then
            Error(ErrNoMappingFoundLabel, PageToExportID);

        // Check how many mappings have Use Page Filter set
        PageFilterRec.CopyFilters(Rec);
        PageFilterRec.SetRange("Use Page Filter", true);
        if (pSourceRecRef.Number <> 0) and (PageFilterRec.Count >= 1) then begin
            if PageFilterRec.Count > 1 then begin
                ExcelMappingList.SetTableView(PageFilterRec);
                ExcelMappingList.LookupMode(true);
                if ExcelMappingList.RunModal() <> Action::LookupOK then
                    exit;
                ExcelMappingList.GetRecord(Rec);
            end else begin
                PageFilterRec.FindFirst();
                Rec := PageFilterRec;
            end;
            Rec.CalcFields("Parameter Field Name", "Parameter Field Name 2");
            X2Excel.SetMainTable(Rec."Main Table No.", Rec."Main Field No.", Rec."Nr.", false,
                Rec."Parameter Field Value", Rec."Parameter Field Name",
                Rec."Parameter Field Value 2", Rec."Parameter Field Name 2");
            X2Excel.SetViewFromRecord(Rec."Nr.", pSourceRecRef);
            X2Excel.RunModal();
        end else begin
            ExcelMappingList.SetTableView(Rec);
            ExcelMappingList.RunModal();
        end;
    end;

    local procedure LocalImportExcelFileToExcelBuffer(TempExcelBuffer: Record "Excel Buffer" temporary)
    var
        FileManagement: Codeunit "File Management";
        TempBlob: Codeunit "Temp Blob";
        FileInStream: InStream;
        ImportFileLbl: Label 'Import file';
        ErrorMessage, SheetName : Text;
    begin
        // Select file and import the file to tempBlob
        FileManagement.BLOBImportWithFilter(TempBlob, ImportFileLbl, '', FileManagement.GetToFilterText('', '.xlsx'), 'xlsx');

        // Select sheet from the excel file
        TempBlob.CreateInStream(FileInStream);
        SheetName := TempExcelBuffer.SelectSheetsNameStream(FileInStream);

        // Open selected sheet
        TempBlob.CreateInStream(FileInStream);
        SheetName := Rec."Import Sheet Name";
        ErrorMessage := TempExcelBuffer.OpenBookStream(FileInStream, SheetName);
        if ErrorMessage <> '' then
            Error(ErrorMessage);

        TempExcelBuffer.ReadSheet();
    end;
}
