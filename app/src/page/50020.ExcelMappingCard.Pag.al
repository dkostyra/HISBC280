page 50020 "HISExcel Mapping Card"
{
    ApplicationArea = All;
    Caption = 'Excel Mapping Card';
    PageType = Card;
    SourceTable = "HISExcel Mapping Header";
    UsageCategory = Administration;
    layout
    {
        area(Content)
        {
            group("Main Table")
            {
                Caption = 'Haupttabelle';
                field("Nr."; Rec."Nr.") { }
                field(Description; Rec.Description) { }
                field("Main Table No."; Rec."Main Table No.")
                {
                    trigger OnValidate()
                    var
                        ExcelMappingLine: Record "HISExcel Mapping";
                        RecRef: RecordRef;
                        FieldRef: FieldRef;
                        j: Integer;
                        KeyIndex: Integer;
                        KeyRef: KeyRef;
                        ConstLbl: Label ',%1=CONST(';
                        WhereConstLbl: Label 'WHERE(%1=CONST(';
                        ViewFormula: Text[250];
                    begin
                        if Rec."Main Table No." = 0 then
                            exit;

                        RecRef.Open(Rec."Main Table No.");
                        Clear(KeyRef);

                        KeyIndex := 1;

                        RecRef.CurrentKeyIndex(KeyIndex);
                        KeyRef := RecRef.KeyIndex(KeyIndex);
                        if RecRef.FindLast() then;
                        Rec."Main Field No." := 0;
                        Rec."Main Field 2 No." := 0;
                        Rec."Main Field 3 No." := 0;
                        Rec."Main Field 4 No." := 0;
                        Rec."Main Field 5 No." := 0;
                        Rec."Main Field 6 No." := 0;
                        Rec."Main Field 7 No." := 0;
                        for j := 1 to KeyRef.FieldCount do begin
                            Clear(FieldRef);
                            FieldRef := KeyRef.FieldIndex(j);
                            if j = 1 then begin
                                Rec."Main Field No." := FieldRef.Number;
                                ViewFormula := StrSubstNo(WhereConstLbl, FieldRef.Name) + '%1)';
                            end;
                            if j = 2 then begin
                                Rec."Main Field 2 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(ConstLbl, FieldRef.Name) + '%2)';
                            end;
                            if j = 3 then begin
                                Rec."Main Field 3 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(ConstLbl, FieldRef.Name) + '%3)';
                            end;
                            if j = 4 then begin
                                Rec."Main Field 4 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(ConstLbl, FieldRef.Name) + '%4)';
                            end;
                            if j = 5 then begin
                                Rec."Main Field 5 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(ConstLbl, FieldRef.Name) + '%5)';
                            end;
                            if j = 6 then begin
                                Rec."Main Field 6 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(ConstLbl, FieldRef.Name) + '%6)';
                            end;
                            if j = 7 then begin
                                Rec."Main Field 7 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(ConstLbl, FieldRef.Name) + '%7)';
                            end;
                        end;
#Pragma warning disable AA0139
                        ViewFormula := ViewFormula + ')';
#Pragma warning restore
                        for j := 1 to KeyRef.FieldCount do begin
                            Clear(FieldRef);
                            FieldRef := KeyRef.FieldIndex(j);
                            ExcelMappingLine.Init();
                            ExcelMappingLine."Report No." := Rec."Nr.";
                            ExcelMappingLine.Position := j;
                            ExcelMappingLine.Validate("Source Table No.", Rec."Main Table No.");
                            ExcelMappingLine."View Formula" := ViewFormula;
                            ExcelMappingLine.Validate("Source Field No.", FieldRef.Number);
                            ExcelMappingLine.Insert(true);
                        end;
                    end;
                }
                field("Main Table Description"; Rec."Main Table Description") { }
                field("Key Index"; Rec."Key Index") { }
                field("Key"; Rec."Key") { }
                field("View Formula"; Rec."View Formula") { }
                field("Detail Table No."; Rec."Detail Table No.") { }
                field("New Tab per Record"; Rec."New Tab per Record") { }
                field("New Tab Main Field Ref."; Rec."New Tab Main Field Ref.") { }
                field(Status; Rec.Status) { }
            }
            group("Filter and Integration")
            {
                field("Parameter Field No."; Rec."Parameter Field No.")
                {
                    DrillDownPageId = "HISFields Lookup";
                    Lookup = true;
                    LookupPageId = "HISFields Lookup";

                    trigger OnValidate()
                    begin
                        ValidateViewFormula();
                        CurrPage.Update();
                    end;
                }
                field("Parameter Field Name"; Rec."Parameter Field Name") { }
                field("Parameter Field Value"; Rec."Parameter Field Value")
                {
                    ToolTip = '%1 for Header View Filter';

                    trigger OnValidate()
                    begin
                        ValidateViewFormula();
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        RecRef: RecordRef;
                        FldRef: FieldRef;
                        VarRecRef: Variant;
                    begin
                        RecRef.Open(Rec."Main Table No.");
                        VarRecRef := RecRef;

                        if Page.RunModal(0, VarRecRef) = Action::LookupOK then begin
                            GlobalLanguage(1033);
                            RecRef := VarRecRef;
                            FldRef := RecRef.Field(Rec."Parameter Field No.");
                            Rec."Parameter Field Value" := FldRef.Value;
                            GlobalLanguage(1031);
                        end;
                    end;
                }
                field("Parameter Field No. 2"; Rec."Parameter Field No. 2")
                {
                    DrillDownPageId = "HISFields Lookup";
                    Lookup = true;
                    LookupPageId = "HISFields Lookup";

                    trigger OnValidate()
                    begin
                        ValidateViewFormula();
                        CurrPage.Update();
                    end;
                }
                field("Parameter Field Name 2"; Rec."Parameter Field Name 2") { }
                field("Parameter Field Value 2"; Rec."Parameter Field Value 2")
                {
                    ToolTip = '%2 for Header View Filter';

                    trigger OnValidate()
                    begin
                        ValidateViewFormula();
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        RecRef: RecordRef;
                        FldRef: FieldRef;
                        VarRecRef: Variant;
                    begin
                        RecRef.Open(Rec."Main Table No.");
                        VarRecRef := RecRef;

                        if Page.RunModal(0, VarRecRef) = Action::LookupOK then begin
                            GlobalLanguage(1033);
                            RecRef := VarRecRef;
                            FldRef := RecRef.Field(Rec."Parameter Field No. 2");
                            Rec."Parameter Field Value 2" := FldRef.Value;
                            GlobalLanguage(1031);
                        end;
                    end;
                }
                field("Date Filter"; Rec."Date Filter")
                {
                    ToolTip = '%6 for Header View Filter, %6 for Line View Filter ';
                }
                field("Period Filter"; Rec."Period Filter")
                {
                    ToolTip = '%7 for Header View Filter, %7 for Line View Filter';
                }
                field("Pre-Processing Codeunit"; Rec."Pre-Processing Codeunit") { }
                field("Post-Processing Codeunit"; Rec."Post-Processing Codeunit") { }
                field("Page ID"; Rec."Page ID") { }
                field("Use Page Filter"; Rec."Use Page Filter") { }
                field(Company; Rec.Company) { }
            }
            group(HISImport)
            {
                field("Import Only"; Rec."Import Only")
                {
                    trigger OnValidate()
                    begin
                        if Rec."Import Only" then
                            SetLinesToImport();
                    end;
                }
                field("Run Insert Trigger"; Rec."Run Insert Trigger") { }
                field("Delayed Insert"; Rec."Delayed Insert") { }
                field("First Data Row"; Rec."First Data Row") { }
                field("Header Row No."; Rec."Header Row No.") { }
                field("No Header Info"; Rec."No Header Info") { }
                field("Import Reference Column No."; Rec."Import Reference Column No.") { }
                field("Import Sheet Name"; Rec."Import Sheet Name") { }
                field(CSV; Rec.CSV) { }
                field("CSV Delimiter"; Rec."CSV Delimiter") { }
                field("File Encoding"; Rec."File Encoding") { }
                field("Decimal separator"; Rec."Decimal separator") { }
                field(XML; Rec.XML) { }
                field("XML Stylesheet URL"; Rec."XML Stylesheet URL") { }
                field("XML Namespace URL"; Rec."XML Namespace URL") { }
                field("XML Namespace Prefix"; Rec."XML Namespace Prefix") { }
                field("XML Encoding"; Rec."XML Encoding") { }
                field("Debug Mode"; Rec."Debug Mode") { }
            }
            group("Main Fields")
            {
                Caption = 'Haupttabelle Bezugsfelder';
                field("Main Field No."; Rec."Main Field No.")
                {
                    DrillDownPageId = "HISFields Lookup";
                    Lookup = true;
                    LookupPageId = "HISFields Lookup";
                    ToolTip = '%1 for Line View Filter';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Main Field 2 No."; Rec."Main Field 2 No.")
                {
                    DrillDownPageId = "HISFields Lookup";
                    Lookup = true;
                    LookupPageId = "HISFields Lookup";
                    ToolTip = '%2 for Line View Filter';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Main Field 3 No."; Rec."Main Field 3 No.")
                {
                    DrillDownPageId = "HISFields Lookup";
                    Lookup = true;
                    LookupPageId = "HISFields Lookup";
                    ToolTip = '%3 for Line View Filter';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Main Field 4 No."; Rec."Main Field 4 No.")
                {
                    DrillDownPageId = "HISFields Lookup";
                    LookupPageId = "HISFields Lookup";
                    ToolTip = '%4 for Line View Filter';
                }
                field("Main Field 5 No."; Rec."Main Field 5 No.") { }
                field("Main Field 6 No."; Rec."Main Field 6 No.") { }
                field("Main Field 7 No."; Rec."Main Field 7 No.") { }
                field("Date Filter Field No."; Rec."Date Filter Field No.")
                {
                    DrillDownPageId = "HISFields Lookup";
                    Lookup = true;
                    LookupPageId = "HISFields Lookup";

                    trigger OnValidate()
                    begin
                        ValidateViewFormula();
                        CurrPage.Update();
                    end;
                }
                field("Main Field Name"; Rec."Main Field Name") { }
                field("Main Field 2 Name"; Rec."Main Field 2 Name") { }
                field("Main Field 3 Name"; Rec."Main Field 3 Name") { }
                field("Main Field 4 Name"; Rec."Main Field 4 Name")
                {
                    Editable = false;
                }
                field("Main Field 5 Name"; Rec."Main Field 5 Name") { }
                field("Main Field 6 Name"; Rec."Main Field 6 Name") { }
                field("Main Field 7 Name"; Rec."Main Field 7 Name") { }
                field("Date Filter Field Name"; Rec."Date Filter Field Name") { }
            }
            part("Field Mapping"; "HISExcel Mapping Subpage")
            {
                Caption = 'Felder';
                SubPageLink = "Report No." = field("Nr.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Export)
            {
                Caption = 'Export';
                Image = ExportToExcel;

                trigger OnAction()
                var
                    X2Excel: Report HISX2Excel;
                begin
                    Rec.CalcFields("Parameter Field Name");
                    X2Excel.SetMainTable(Rec."Main Table No.", Rec."Main Field No.", Rec."Nr.", false, Rec."Parameter Field Value", Rec."Parameter Field Name", Rec."Parameter Field Value 2", Rec."Parameter Field Name 2");
                    X2Excel.RunModal();
                end;
            }
            action(Release)
            {
                Caption = 'Release';
                Image = ReleaseDoc;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Released;
                    Rec.Modify();
                end;
            }
            action(Reopen)
            {
                Caption = 'Reopen';
                Image = ReOpen;

                trigger OnAction()
                begin
                    Rec.Status := Rec.Status::Open;
                    Rec.Modify();
                end;
            }
            action(Import)
            {
                Caption = 'Import';
                Image = ImportExcel;

                trigger OnAction()
                var
                    X2Excel: Report HISX2Excel;
                begin
                    Rec.CalcFields("Parameter Field Name");
                    X2Excel.SetMainTable(Rec."Main Table No.", Rec."Main Field No.", Rec."Nr.", true, Rec."Parameter Field Value", Rec."Parameter Field Name", Rec."Parameter Field Value 2", Rec."Parameter Field Name 2");
                    X2Excel.RunModal();
                end;
            }
            action(ReadHeadlines)
            {
                Caption = 'Read Headlines from File';
                Image = ImportLog;
                trigger OnAction()
                begin
                    Rec.ReadDefinitionFromFile();
                end;
            }
            action(ReadXMLDefinition)
            {
                Caption = 'Read Definition from XML File';
                Image = XMLFile;
                ToolTip = 'Reads element and attribute names from the first record of an XML file and creates mapping lines automatically.';
                trigger OnAction()
                begin
                    Rec.ReadXMLDefinitionFromFile();
                    CurrPage.Update();
                end;
            }
            group(Edit)
            {
                Caption = 'Edit';
                Image = ExecuteBatch;
                action(InsertFields)
                {
                    Caption = 'Insert all Fields';
                    Image = Insert;

                    trigger OnAction()
                    var
                        Objects: Record AllObjWithCaption;
                        Fields: Record "Field";
                        ExistingExcelMappingLine: Record "HISExcel Mapping";
                        NewExcelMappingLine: Record "HISExcel Mapping";
                        pos: Integer;
                    begin
                        if Rec."Main Table No." <> 0 then begin
                            NewExcelMappingLine.SetRange("Report No.", Rec."Nr.");
                            if NewExcelMappingLine.FindLast() then
                                pos := NewExcelMappingLine.Position
                            else
                                pos := 0;
                            Objects.SetRange("Object Type", Objects."Object Type"::Table);
                            Objects.SetRange("Object ID", Rec."Main Table No.");
                            if Objects.FindFirst() then begin
                                Fields.SetRange(TableNo, Objects."Object ID");
                                Fields.SetRange(Class, Fields.Class::Normal);
                                Fields.SetRange(ObsoleteState, Fields.ObsoleteState::No);
                                if Fields.FindSet() then
                                    repeat
                                        ExistingExcelMappingLine.Reset();
                                        ExistingExcelMappingLine.SetRange("Report No.", Rec."Nr.");
                                        ExistingExcelMappingLine.SetRange("Source Table No.", Objects."Object ID");
                                        ExistingExcelMappingLine.SetRange("Source Field No.", Fields."No.");
                                        if ExistingExcelMappingLine.IsEmpty then begin
                                            pos += 1;
                                            NewExcelMappingLine.Init();
                                            NewExcelMappingLine."Report No." := Rec."Nr.";
                                            NewExcelMappingLine.Position := pos;
                                            if Rec."Import Only" then
                                                NewExcelMappingLine."Field Type" := NewExcelMappingLine."Field Type"::Input;
                                            NewExcelMappingLine.Validate("Source Table No.", Objects."Object ID");
                                            NewExcelMappingLine.Validate("Source Field No.", Fields."No.");
                                            NewExcelMappingLine.Insert();
                                        end;
                                    until Fields.Next() = 0;
                            end;
                        end;
                    end;
                }
                action(SetAllFieldsToImport)
                {
                    Caption = 'Set all Fields to Type Import';
                    Image = ImportCodes;
                    trigger OnAction()
                    begin
                        SetLinesToImport();
                    end;
                }
                action(ExportMapping)
                {
                    Caption = 'Export Mapping';
                    Image = ImportExport;
                    trigger OnAction()
                    var
                        ExcelMappingHeader: Record "HISExcel Mapping Header";
                        MappingXMLPort: XmlPort HISExcelMappingDefinitionImEx;
                    begin
                        ExcelMappingHeader.SetRange("Nr.", Rec."Nr.");
                        MappingXMLPort.SetTableView(ExcelMappingHeader);
                        MappingXMLPort.Run();
                    end;
                }
                action(ImportMapping)
                {
                    Caption = 'Import Mapping';
                    Image = ImportExport;

                    trigger OnAction()
                    var
                        MappingXMLPort: XmlPort HISExcelMappingDefinitionImEx;
                    begin
                        MappingXMLPort.Run();
                    end;
                }
                action(CopyMappingAction)
                {
                    Caption = 'Mapping kopieren';
                    Image = CopyWorksheet;

                    trigger OnAction()
                    begin
                        CopyMapping();
                    end;
                }
            }
        }
        area(Promoted)
        {
            //group(Category_Process)
            //{
            //Caption = 'Category_Process';
            actionref(Export_Promoted; Export) { }
            actionref(Import_Promoted; Import) { }
            actionref(Release_Promoted; Release) { }
            actionref(Reopen_Promoted; Reopen) { }
            //}
        }
    }

    trigger OnModifyRecord(): Boolean
    begin
        if (Rec.Status = Rec.Status::Released) and (xRec.Status = xRec.Status::Released) then
            Error(ReleasedErr);
    end;

    var
        ReleasedErr: Label 'It is not possible to edit released documents';

    local procedure CopyMapping()
    var
        DestExcelMappingLine: Record "HISExcel Mapping";
        SourceExcelMappingLine: Record "HISExcel Mapping";
        DestExcelMappingHeader: Record "HISExcel Mapping Header";
        SourceExcelMappingHeader: Record "HISExcel Mapping Header";
        ExcelMappingList: Page "HISExcel Mapping List";
    begin
        Rec.TestField("Nr.");
        Rec.TestField(Description, '');
        ExcelMappingList.LookupMode(true);
        if ExcelMappingList.RunModal() = Action::LookupOK then begin
            ExcelMappingList.GetRecord(SourceExcelMappingHeader);
            if not Confirm('Mapping %1 kopieren?', true, SourceExcelMappingHeader."Nr.") then
                exit;
            DestExcelMappingHeader := Rec;
            DestExcelMappingHeader.TransferFields(SourceExcelMappingHeader, false);
            DestExcelMappingHeader."Nr." := Rec."Nr.";
            DestExcelMappingHeader.Modify();
            SourceExcelMappingLine.SetRange("Report No.", SourceExcelMappingHeader."Nr.");
            if SourceExcelMappingLine.FindSet() then
                repeat
                    DestExcelMappingLine.Init();
                    DestExcelMappingLine.TransferFields(SourceExcelMappingLine);
                    DestExcelMappingLine."Report No." := DestExcelMappingHeader."Nr.";
                    DestExcelMappingLine.Position := SourceExcelMappingLine.Position;
                    DestExcelMappingLine.Insert();
                until SourceExcelMappingLine.Next() = 0;
        end;
    end;

    local procedure SetLinesToImport()
    var
        ExMapLine: Record "HISExcel Mapping";
        ConfirmLabel: Label 'Do you want to set %1 Mapping Lines to Type "Import"?';
    begin
        ExMapLine.SetRange("Report No.", Rec."Nr.");
        ExMapLine.SetRange("Field Type", Enum::HISExcelMappingFieldType::Export);
        ExMapLine.SetRange(Formula, '');
        if ExMapLine.FindSet() then
            if Confirm(ConfirmLabel, false, ExMapLine.Count) then
                ExMapLine.ModifyAll("Field Type", Enum::HISExcelMappingFieldType::Input, true);
    end;

    local procedure ValidateViewFormula()
    var
        ConfUpdateQst: Label 'Update View Formula?';
        FilterLbl: Label ',%1=FILTER(';
        WhereConstLbl: Label 'WHERE(%1=CONST(';
        WhereFilterLbl: Label 'WHERE(%1=FILTER(';
    begin

        if Rec."Main Table No." <> 0 then begin
            if Rec."View Formula" <> '' then
                if not Confirm(ConfUpdateQst, true) then
                    exit;
            Rec."View Formula" := '';
            Rec.CalcFields("Parameter Field Name", "Parameter Field Name 2");
            if Rec."Parameter Field No." <> 0 then
                Rec."View Formula" := StrSubstNo(WhereConstLbl, Rec."Parameter Field Name") + '%1)';
            if Rec."Parameter Field No. 2" <> 0 then
                if Rec."View Formula" = '' then begin
                    Rec.CalcFields("Parameter Field Name 2");
                    Rec."View Formula" := StrSubstNo(WhereConstLbl, Rec."Parameter Field Name 2") + '%2)';
                end else
                    Rec."View Formula" := Rec."View Formula" + (StrSubstNo(FilterLbl, Rec."Parameter Field Name 2") + '%2)');

            if Rec."Date Filter Field No." <> 0 then begin
                Rec.CalcFields("Date Filter Field Name");
                if Rec."View Formula" = '' then
                    Rec."View Formula" := StrSubstNo(WhereFilterLbl, Rec."Date Filter Field Name") + '%6)'
                else
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(FilterLbl, Rec."Date Filter Field Name") + '%6)';
            end;
            if Rec."View Formula" <> '' then
                Rec."View Formula" := CopyStr(Rec."View Formula" + ')', 1, 250);
        end;
    end;
}
