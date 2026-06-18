table 50018 "HISExcel Mapping"
{
    Caption = 'Excel Mapping';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Report No."; Integer)
        {
            Caption = 'Report No.';
            Editable = false;
            ToolTip = 'Eindeutige Nummer des Excel-Mapping-Reports, der diese Zeile zugeordnet ist.';
        }
        field(2; Position; Integer)
        {
            Caption = 'Position';
            ToolTip = 'Spaltennummer in der Excel-Datei. Bestimmt die Reihenfolge der Spalten beim Export/Import.';
        }
        field(3; Headline; Text[100])
        {
            Caption = 'Headline';
            ToolTip = 'Überschrift der Spalte in der Excel-Datei. Wird als Spaltenüberschrift angezeigt.';
        }
        field(4; "Field Type"; Enum HISExcelMappingFieldType)
        {
            Caption = 'Field Type';

            trigger OnValidate()
            begin
                if "Field Type" = "Field Type"::Input then begin
                    "Destination Table No." := "Source Table No.";
                    "Destination Field No." := "Source Field No.";
                    Validation := true;
                end;
            end;
        }
        field(5; Formula; Text[200])
        {
            Caption = 'Excel Calculation Formula';
            ToolTip = 'Excel-Formel für Berechnungen in der Zelle. Verwenden Sie Excel-Syntax für mathematische Operationen.';
        }
        field(20; Bold; Boolean)
        {
            Caption = 'Bold';
            ToolTip = 'Formatiert den Text in der Spalte fett.';
        }
        field(21; Itallic; Boolean)
        {
            Caption = 'Itallic';
            ToolTip = 'Formatiert den Text in der Spalte kursiv.';
        }
        field(22; Underline; Boolean)
        {
            Caption = 'Underline';
            ToolTip = 'Formatiert den Text in der Spalte unterstrichen.';
        }
        field(25; "Change Sign"; Boolean)
        {
            Caption = 'Inverse Sign';
            ToolTip = 'Kehrt das Vorzeichen von numerischen Werten um (positiv wird negativ und umgekehrt).';
        }
        field(30; "Add Totals"; Boolean)
        {
            Caption = 'Add Totals';
            ToolTip = 'Creates a cell with the sum of the column.';
        }
        field(31; "Hide Column"; Boolean)
        {
            Caption = 'Hide Column';
            ToolTip = 'Versteckt die Spalte in der Excel-Ausgabe, aber behält die Daten für interne Berechnungen bei.';
        }
        field(40; "Decimal Conversion"; Boolean)
        {
            Caption = 'Decimal Conversion';
            ToolTip = 'Aktiviert die Dezimalkonvertierung für numerische Werte basierend auf den Systemeinstellungen.';
        }
        field(50; "Correction Factor"; Decimal)
        {
            Caption = 'Correction Factor';
            BlankZero = true;
            DecimalPlaces = 0 : 5;
            ToolTip = 'Multiplikationsfaktor für numerische Werte. Beispiel: 0,01 für Umrechnung von Cent in Euro.';
        }
        field(51; "Delete Character"; Text[5])
        {
            Caption = 'Delete Character';
            ToolTip = 'Zeichen, die aus dem Feldwert entfernt werden sollen (z.B. Leerzeichen, Sonderzeichen).';
        }
        field(100; "Source Table No."; Integer)
        {
            Caption = 'Source Table No.';
            ToolTip = 'Table No. of table to be exported.';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Table));

            trigger OnValidate()
            var
                ExcelMappingLine: Record "HISExcel Mapping";
                ExcelMappingHeader: Record "HISExcel Mapping Header";
                WhereConstLbl: Label 'WHERE(%1=CONST(';
                ConstLbl: Label ',%1=CONST(';
            begin
                ExcelMappingHeader.Get("Report No.");
                if "Source Table No." = ExcelMappingHeader."Main Table No." then begin
                    if ExcelMappingHeader."Main Field No." <> 0 then begin
                        ExcelMappingHeader.CalcFields("Main Field Name", "Main Field 2 Name", "Main Field 3 Name", "Main Field 4 Name");
                        "View Formula" := CopyStr(StrSubstNo(WhereConstLbl, ExcelMappingHeader."Main Field Name") + '%1)', 1, MaxStrLen("View Formula"));
                    end;
                    if ExcelMappingHeader."Main Field 2 No." <> 0 then
                        "View Formula" := "View Formula" + StrSubstNo(ConstLbl, ExcelMappingHeader."Main Field 2 Name") + '%2)';
                    if ExcelMappingHeader."Main Field 3 No." <> 0 then
                        "View Formula" := "View Formula" + StrSubstNo(ConstLbl, ExcelMappingHeader."Main Field 3 Name") + '%3)';
                    if ExcelMappingHeader."Main Field 4 No." <> 0 then
                        "View Formula" := "View Formula" + StrSubstNo(ConstLbl, ExcelMappingHeader."Main Field 4 Name") + '%4)';
                    if ExcelMappingHeader."Main Field 5 No." <> 0 then
                        "View Formula" := "View Formula" + StrSubstNo(ConstLbl, ExcelMappingHeader."Main Field 5 Name") + '%5)';
                    if ExcelMappingHeader."Main Field 6 No." <> 0 then
                        "View Formula" := "View Formula" + StrSubstNo(ConstLbl, ExcelMappingHeader."Main Field 6 Name") + '%6)';
                    if ExcelMappingHeader."Main Field 7 No." <> 0 then
                        "View Formula" := "View Formula" + StrSubstNo(ConstLbl, ExcelMappingHeader."Main Field 7 Name") + '%7)';
                    "View Formula" := CopyStr("View Formula" + ')', 1, MaxStrLen("View Formula"));
                end else begin
                    ExcelMappingLine.SetRange("Report No.", "Report No.");
                    ExcelMappingLine.SetRange("Source Table No.", "Source Table No.");
                    ExcelMappingLine.SetFilter("View Formula", '<>%1', '');
                    ExcelMappingLine.SetFilter(Position, '<>%1', Position);
                    if ExcelMappingLine.FindLast() then begin
                        "View Formula" := ExcelMappingLine."View Formula";
                        "Related to Position" := ExcelMappingLine."Related to Position";
                        "Related to Field No." := ExcelMappingLine."Related to Field No.";
                        "Related to Field No. 2" := ExcelMappingLine."Related to Field No. 2";
                        "Related to Field No. 3" := ExcelMappingLine."Related to Field No. 3";
                        "Related to Field No. 4" := ExcelMappingLine."Related to Field No. 4";
                        "Related to Field No. 5" := ExcelMappingLine."Related to Field No. 5";
                        "Related to Field No. 6" := ExcelMappingLine."Related to Field No. 6";
                        "Related to Field No. 7" := ExcelMappingLine."Related to Field No. 7";
                    end;
                end;
            end;
        }
        field(101; "Source Table Name"; Text[30])
        {
            CalcFormula = lookup(AllObjWithCaption."Object Name" where("Object Type" = const(Table),
                                                      "Object ID" = field("Source Table No.")));
            Caption = 'Source Table Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Name der Quelltabelle, aus der die Daten exportiert werden.';
        }
        field(102; "Source Field No."; Integer)
        {
            Caption = 'Source Field No.';
            ToolTip = 'Field No. of the field to be exported.';
            TableRelation = Field."No." where(TableNo = field("Source Table No."));

            trigger OnValidate()
            var
                Field: Record "Field";
            begin
                if Field.Get("Source Table No.", "Source Field No.") then begin
                    Headline := Field."Field Caption";
                    if "XML Element Name" = '' then
                        "XML Element Name" := CopyStr(
                            DelChr(Field."Field Caption", '=', ' /-()[]'),
                            1, MaxStrLen("XML Element Name"));
                end;
                if "Field Type" = "Field Type"::Input then begin
                    "Destination Table No." := "Source Table No.";
                    "Destination Field No." := "Source Field No.";
                    Validation := true;
                end;
            end;
        }
        field(103; "Source Field Name"; Text[80])
        {
            CalcFormula = lookup(Field."Field Caption" where(TableNo = field("Source Table No."),
                                                              "No." = field("Source Field No.")));
            Caption = 'Source Field Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Name des Quellfeldes, aus dem die Daten exportiert werden.';
        }
        field(104; "Destination Table No."; Integer)
        {
            Caption = 'Destination Table No.';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Table));
            ToolTip = 'Only relevant for Import. Specifies the destination Table No.';
        }
        field(105; "Destination Table Name"; Text[30])
        {
            CalcFormula = lookup(AllObjWithCaption."Object Name" where("Object Type" = const(Table), "Object ID" = field("Destination Table No.")));
            Caption = 'Destination Table Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Name der Zieltabelle, in die die Daten beim Import geschrieben werden.';
        }
        field(106; "Destination Field No."; Integer)
        {
            Caption = 'Destination Field No.';
            TableRelation = Field."No." where(TableNo = field("Destination Table No."));
            ToolTip = 'Only relevant for Import. Specifies the destination Field No.';
        }
        field(107; "Destination Field Name"; Text[80])
        {
            CalcFormula = lookup(Field."Field Caption" where(TableNo = field("Destination Table No."),
                                                              "No." = field("Destination Field No.")));
            Caption = 'Destination Field Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Name des Zielfeldes, in das die Daten beim Import geschrieben werden.';
        }
        field(108; Validation; Boolean)
        {
            Caption = 'Validation';
            ToolTip = 'Import with Field validation.';
        }
        field(109; "Detail Total"; Boolean)
        {
            Caption = 'Detail Total';
            ToolTip = 'Only relevant for Datail Table. Creates a Cell with sum of values.';

            trigger OnValidate()
            begin
                if "Detail Total" then
                    TestField("Related to Position");
            end;
        }
        field(110; "View Formula"; Text[250])
        {
            Caption = 'View Formula';
            ToolTip = 'Use WHERE statement. %1..%7 = Related To FieldNo of related Record, %8 = Datefilter, %9 = PeriodFilter';
        }
        field(111; "Find first Record"; Boolean)
        {
            Caption = 'Find first Record';
            ToolTip = 'Finds the first record in the table';
        }
        field(112; "Find last Record"; Boolean)
        {
            Caption = 'Find last Record';
            ToolTip = 'Finds the last record in the table.';
        }
        field(113; "Count"; Boolean)
        {
            Caption = 'Count';
            ToolTip = 'If this field is activated, the record count will be exported.';
        }
        field(115; "Skip Record when empty"; Boolean)
        {
            Caption = 'Skip Record when empty';
            ToolTip = 'Überspringt Datensätze beim Export, wenn das Feld leer ist.';
        }
        field(120; "Import Order"; Integer)
        {
            Caption = 'Import Order';
            ToolTip = 'Use Integer values to specify the import order.';
        }
        field(130; "Import Deletion"; Enum HISExcelMappingDeleteOption)
        {
            Caption = 'Import Deletion';
            ToolTip = 'Warning, this option can cause Data loss. Imported Records or Fields will be deleted in your Database.';
        }
        field(140; "Import No. Series Code"; Code[20])
        {
            Caption = 'Import No. Series Code';
            TableRelation = "No. Series".Code;
            ToolTip = 'Nummernserien-Code für die automatische Generierung von Nummern beim Import.';
        }
        field(200; "Related to Position"; Integer)
        {
            Caption = 'Related to Position';
            ToolTip = 'Specifies the Mapping line to which the current line is related. Use "Related to Field No." to use its value for relation.';

            trigger OnValidate()
            var
                ExcelMappingLine: Record "HISExcel Mapping";
            begin
                if "Related to Position" = 0 then
                    Indent := 0;
                ExcelMappingLine.SetRange("Report No.", "Report No.");
                ExcelMappingLine.SetRange(Position, "Related to Position");
                if ExcelMappingLine.FindFirst() then begin
                    Indent := ExcelMappingLine.Indent + 1;
                    "Related to Table No." := ExcelMappingLine."Source Table No.";
                end else begin
                    Indent := 0;
                    "Related to Table No." := 0;
                end;
            end;
        }
        field(201; "Related to Field No."; Integer)
        {
            Caption = 'Related to Field No.';
            ToolTip = 'Specifies the Fieldno. of the related record to use its value in the View Formula as %1.';

            trigger OnLookup()
            var
                FieldNumber: Integer;
            begin
                FieldNumber := LookUpRelated();
                if FieldNumber <> 0 then
                    "Related to Field No." := FieldNumber;
            end;
        }
        field(202; "Related to Field No. 2"; Integer)
        {
            Caption = 'Related to Field No. 2';
            ToolTip = 'Specifies the Fieldno. of the related record to use its value in the View Formula as %2.';

            trigger OnLookup()
            var
                FieldNumber: Integer;
            begin
                FieldNumber := LookUpRelated();
                if FieldNumber <> 0 then
                    "Related to Field No. 2" := FieldNumber;
            end;
        }
        field(203; "Related to Field No. 3"; Integer)
        {
            Caption = 'Related to Field No. 3';
            ToolTip = 'Specifies the Fieldno. of the related record to use its value in the View Formula as %3.';

            trigger OnLookup()
            var
                FieldNumber: Integer;
            begin
                FieldNumber := LookUpRelated();
                if FieldNumber <> 0 then
                    "Related to Field No. 3" := FieldNumber;
            end;
        }
        field(204; "Related to Field No. 4"; Integer)
        {
            Caption = 'Related to Field No. 4';
            ToolTip = 'Specifies the Fieldno. of the related record to use its value in the View Formula as %4.';

            trigger OnLookup()
            var
                FieldNumber: Integer;
            begin
                FieldNumber := LookUpRelated();
                if FieldNumber <> 0 then
                    "Related to Field No. 4" := FieldNumber;
            end;
        }
        field(205; "Related to Field No. 5"; Integer)
        {
            Caption = 'Related to Field No. 5';
            ToolTip = 'Specifies the Fieldno. of the related record to use its value in the View Formula as %5.';

            trigger OnLookup()
            var
                FieldNumber: Integer;
            begin
                FieldNumber := LookUpRelated();
                if FieldNumber <> 0 then
                    "Related to Field No. 5" := FieldNumber;
            end;
        }
        field(206; "Related to Field No. 6"; Integer)
        {
            Caption = 'Related to Field No. 6';
            ToolTip = 'Specifies the Fieldno. of the related record to use its value in the View Formula as %6.';
            trigger OnLookup()
            var
                FieldNumber: Integer;
            begin
                FieldNumber := LookUpRelated();
                if FieldNumber <> 0 then
                    "Related to Field No. 6" := FieldNumber;
            end;
        }
        field(207; "Related to Field No. 7"; Integer)
        {
            Caption = 'Related to Field No. 7';
            ToolTip = 'Specifies the Fieldno. of the related record to use its value in the View Formula as %7.';
            trigger OnLookup()
            var
                FieldNumber: Integer;
            begin
                FieldNumber := LookUpRelated();
                if FieldNumber <> 0 then
                    "Related to Field No. 7" := FieldNumber;
            end;
        }
        field(211; "Related Field Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Related to Table No."),
                                                        "No." = field("Related to Field No.")));
            Caption = 'Main Field Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Name des ersten verknüpften Feldes für die Beziehung zu anderen Datensätzen.';
        }
        field(212; "Related Field 2 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Related to Table No."),
                                                        "No." = field("Related to Field No. 2")));
            Caption = 'Main Field 2 Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Name des zweiten verknüpften Feldes für die Beziehung zu anderen Datensätzen.';
        }
        field(213; "Related Field 3 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Related to Table No."),
                                                        "No." = field("Related to Field No. 3")));
            Caption = 'Main Field 3 Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Name des dritten verknüpften Feldes für die Beziehung zu anderen Datensätzen.';
        }
        field(214; "Related Field 4 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Related to Table No."),
                                                        "No." = field("Related to Field No. 4")));
            Caption = 'Main Field 4 Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Name des vierten verknüpften Feldes für die Beziehung zu anderen Datensätzen.';
        }
        field(215; "Related Field 5 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Related to Table No."),
                                                        "No." = field("Related to Field No. 5")));
            Caption = 'Main Field 5 Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Name des fünften verknüpften Feldes für die Beziehung zu anderen Datensätzen.';
        }
        field(216; "Related Field 6 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Related to Table No."),
                                                        "No." = field("Related to Field No. 6")));
            Caption = 'Main Field 6 Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Name des sechsten verknüpften Feldes für die Beziehung zu anderen Datensätzen.';
        }
        field(217; "Related Field 7 Name"; Text[100])
        {
            CalcFormula = lookup(Field.FieldName where(TableNo = field("Related to Table No."),
                                                        "No." = field("Related to Field No. 7")));
            Caption = 'Main Field 7 Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Name des siebten verknüpften Feldes für die Beziehung zu anderen Datensätzen.';
        }
        field(220; "Related to Table No."; Integer)
        {
            Caption = 'Related to Table No.';
            ToolTip = 'Tabellennummer der verknüpften Tabelle für Beziehungen zwischen Datensätzen.';
        }
        field(300; Indent; Integer)
        {
            Caption = 'Indent';
            ToolTip = 'Einrückungsebene für hierarchische Darstellung der Mapping-Zeilen.';
        }
        field(310; "XML Element Name"; Text[250])
        {
            Caption = 'XML Element Name';
            ToolTip = 'Elementname fuer den XML-Export/-Import. Beispiele:\- Einfaches Element: "Belegart"\- Attribut: "@type" (liest das Attribut type="..." des Record-Elements)\- Namespace-ignorierend: einfach den lokalen Namen ohne Praefix eintragen, z.B. "Belegart" statt "ns:Belegart" - der Namespace wird automatisch ignoriert.\- Optional Root/Record-Namen definieren: "Belege/Beleg" (nur eine solche Zeile pro Mapping noetig).';
        }
    }

    keys
    {
        key(Key1; "Report No.", Position)
        {
            Clustered = true;
        }
        key(Key2; "Import Order") { }
    }

    local procedure LookUpRelated(): Integer
    var
        Field: Record "Field";
        ExcelMappingLine: Record "HISExcel Mapping";
        FieldList: Page "HISFields Lookup";
    begin
        if "Related to Position" = 0 then
            exit(0);
        if not ExcelMappingLine.Get("Report No.", "Related to Position") then
            exit(0);
        if ExcelMappingLine."Source Table No." = 0 then
            exit(0);
        Field.SetRange(TableNo, ExcelMappingLine."Source Table No.");
        Field.SetRange(Class, Field.Class::Normal);
        Field.SetRange(ObsoleteState, Field.ObsoleteState::No);
        FieldList.LookupMode(true);
        FieldList.SetTableView(Field);
        if FieldList.RunModal() = Action::LookupOK then begin
            FieldList.GetRecord(Field);
            exit(Field."No.");
        end;
        exit(0);
    end;
}
