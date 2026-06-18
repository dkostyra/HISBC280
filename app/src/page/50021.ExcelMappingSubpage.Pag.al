page 50021 "HISExcel Mapping Subpage"
{
    ApplicationArea = All;
    Caption = 'Excel Mapping Subpage';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "HISExcel Mapping";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Report No."; Rec."Report No.")
                {
                    Visible = false;
                }
                field(ColID; ColID)
                {
                    Caption = 'ColID';
                    Editable = false;
                }
                field(Control60003; Rec.Position) { }
                field(Headline; Rec.Headline) { }
                field("Field Type"; Rec."Field Type")
                {
                    Style = Attention;
                    StyleExpr = InputStyle;
                }
                field(Formula; Rec.Formula)
                {
                    Caption = 'Formula (%1=Curr. Line, %2=Main Line';
                }
                field("Source Table No."; Rec."Source Table No.")
                {
                    Style = StandardAccent;
                    StyleExpr = Style;
                    TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Table));
                    LookupPageId = "All Objects with Caption";

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Source Table Name"; Rec."Source Table Name")
                {
                    Style = StandardAccent;
                    StyleExpr = Style;
                }
                field("Source Field No."; Rec."Source Field No.")
                {
                    DrillDownPageId = "HISFields Lookup";
                    Lookup = true;
                    LookupPageId = "HISFields Lookup";
                    Style = StandardAccent;
                    StyleExpr = Style;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Field: Record "Field";
                        FieldList: Page "HISFields Lookup";
                    begin
                        Field.SetRange(TableNo, Rec."Source Table No.");
                        Field.SetRange(Class, Field.Class::Normal);
                        Field.SetRange(ObsoleteState, Field.ObsoleteState::No);
                        FieldList.SetTableView(Field);
                        FieldList.LookupMode(true);
                        if FieldList.RunModal() = Action::LookupOK then begin
                            FieldList.GetRecord(Field);
                            Rec.Validate("Source Field No.", Field."No.");
                            CurrPage.Update();
                        end;
                        exit(false);
                    end;

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Source Field Name"; Rec."Source Field Name")
                {
                    Style = StandardAccent;
                    StyleExpr = Style;
                }
                field("View Formula"; Rec."View Formula")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                }
                field("Related to Position"; Rec."Related to Position")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                        CurrPage.Update();
                    end;
                }
                field(RelatedTableName; RelatedTableName)
                {
                    Caption = 'Related Table Name';
                    Editable = false;
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                    Visible = false;
                }
                field("Related to Field No."; Rec."Related to Field No.")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                    ToolTip = '%1';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec."Related to Field No." := LookupRelatedField();
                        Rec."View Formula" := CalcViewFormula();
                        CurrPage.Update();
                        exit(false);
                    end;

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field Name"; Rec."Related Field Name") { Visible = false; }
                field("Related to Field No. 2"; Rec."Related to Field No. 2")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                    ToolTip = '%2';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec."Related to Field No. 2" := LookupRelatedField();
                        Rec."View Formula" := CalcViewFormula();
                        CurrPage.Update();
                        exit(false);
                    end;

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 2 Name"; Rec."Related Field 2 Name") { Visible = false; }
                field("Related to Field No. 3"; Rec."Related to Field No. 3")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                    ToolTip = '%3';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec."Related to Field No. 3" := LookupRelatedField();
                        Rec."View Formula" := CalcViewFormula();
                        CurrPage.Update();
                        exit(false);
                    end;

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 3 Name"; Rec."Related Field 3 Name") { Visible = false; }
                field("Related to Field No. 4"; Rec."Related to Field No. 4")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                    ToolTip = '%4';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec."Related to Field No. 4" := LookupRelatedField();
                        Rec."View Formula" := CalcViewFormula();
                        CurrPage.Update();
                        exit(false);
                    end;

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 4 Name"; Rec."Related Field 4 Name") { Visible = false; }
                field("Related to Field No. 5"; Rec."Related to Field No. 5")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                    ToolTip = '%5';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec."Related to Field No. 5" := LookupRelatedField();
                        Rec."View Formula" := CalcViewFormula();
                        CurrPage.Update();
                        exit(false);
                    end;

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 5 Name"; Rec."Related Field 5 Name") { Visible = false; }
                field("Related to Field No. 6"; Rec."Related to Field No. 6")
                {
                    ToolTip = '%6';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec."Related to Field No. 6" := LookupRelatedField();
                        Rec."View Formula" := CalcViewFormula();
                        CurrPage.Update();
                        exit(false);
                    end;

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 6 Name"; Rec."Related Field 6 Name") { Visible = false; }
                field("Related to Field No. 7"; Rec."Related to Field No. 7")
                {
                    ToolTip = '%7';

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        Rec."Related to Field No. 7" := LookupRelatedField();
                        Rec."View Formula" := CalcViewFormula();
                        CurrPage.Update();
                        exit(false);
                    end;

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 7 Name"; Rec."Related Field 7 Name") { Visible = false; }
                field("Decimal Convertion"; Rec."Decimal Conversion") { }
                field("Correction Factor"; Rec."Correction Factor") { }
                field("Delete Character"; Rec."Delete Character") { }
                field("Detail Total"; Rec."Detail Total") { }
                field("Find first Record"; Rec."Find first Record") { }
                field("Find last Record"; Rec."Find last Record") { }
                field("Skip Record when empty"; Rec."Skip Record when empty") { }
                field("Count"; Rec.Count) { }
                field(Bold; Rec.Bold)
                {
                    Visible = false;
                }
                field(Itallic; Rec.Itallic)
                {
                    Visible = false;
                }
                field(Underline; Rec.Underline)
                {
                    Visible = false;
                }
                field("Add Totals"; Rec."Add Totals") { }
                field("Change Sign"; Rec."Change Sign") { }
                field(Validation; Rec.Validation) { }
                field("Hide Column"; Rec."Hide Column") { }
                field("Import Order"; Rec."Import Order") { }
                field("Import No. Series Code"; Rec."Import No. Series Code") { }
                field("Destination Table No."; Rec."Destination Table No.")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Destination Table Name"; Rec."Destination Table Name")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Destination Field No."; Rec."Destination Field No.")
                {
                    DrillDownPageId = "HISFields Lookup";
                    Lookup = true;
                    LookupPageId = "HISFields Lookup";

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Field: Record "Field";
                        FieldList: Page "HISFields Lookup";
                    begin
                        Field.SetRange(TableNo, Rec."Destination Table No.");
                        Field.SetRange(Class, Field.Class::Normal);
                        Field.SetRange(ObsoleteState, Field.ObsoleteState::No);
                        FieldList.SetTableView(Field);
                        FieldList.LookupMode(true);
                        if FieldList.RunModal() = Action::LookupOK then begin
                            FieldList.GetRecord(Field);
                            Rec.Validate("Destination Field No.", Field."No.");
                            CurrPage.Update();
                        end;
                        exit(false);
                    end;
                }
                field("Destination Field Name"; Rec."Destination Field Name") { }
                field("Import Deletion"; Rec."Import Deletion") { }
                field("XML Element Name"; Rec."XML Element Name") { }
                field(Indent; Rec.Indent) { }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(IncreasePosition)
            {
                Caption = 'Increase Position';
                Image = MoveDown;

                trigger OnAction()
                begin
                    IncreasePos();
                end;
            }
            action(DecreasePosition)
            {
                Caption = 'Decrease Position';
                Image = MoveUp;

                trigger OnAction()
                begin
                    DecreasePos();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        AllObj: Record AllObjWithCaption;
    begin
        ColID := GetxColID(Rec.Position);
        Style := false;
        InputStyle := false;
        RelatedStyle := false;
        RelatedTableName := '';
        if GlobalExcelMappingHeader.Get(Rec."Report No.") then
            if GlobalExcelMappingHeader."Detail Table No." <> 0 then
                Style := Rec."Source Table No." = GlobalExcelMappingHeader."Detail Table No.";
        if Rec."Field Type" = Rec."Field Type"::Input then
            InputStyle := true;
        if Rec."Related to Position" <> 0 then begin
            RelatedStyle := true;
            if Rec."Related to Table No." <> 0 then begin
                AllObj.SetRange("Object Type", AllObj."Object Type"::Table);
                AllObj.SetRange("Object ID", Rec."Related to Table No.");
                if AllObj.FindFirst() then
                    RelatedTableName := AllObj."Object Name";
            end;
        end;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        ExcelMappingHeader: Record "HISExcel Mapping Header";
        WhereTok: Label 'WHERE(%1=CONST(', Locked = true;
    begin
#pragma warning disable AA0139
        ExcelMappingHeader.Get(Rec."Report No.");
        if Rec."Source Table No." = ExcelMappingHeader."Main Table No." then begin
            if Rec."View Formula" = '' then begin
                if ExcelMappingHeader."Main Field No." <> 0 then begin
                    ExcelMappingHeader.CalcFields("Main Field Name", "Main Field 2 Name", "Main Field 3 Name", "Main Field 4 Name", "Main Field 5 Name", "Main Field 6 Name", "Main Field 7 Name");
                    Rec."View Formula" := StrSubstNo(WhereTok, ExcelMappingHeader."Main Field Name") + '%1)';
                end;
                if ExcelMappingHeader."Main Field 2 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(ConstTok, ExcelMappingHeader."Main Field 2 Name") + '%2)';
                if ExcelMappingHeader."Main Field 3 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(ConstTok, ExcelMappingHeader."Main Field 3 Name") + '%3)';
                if ExcelMappingHeader."Main Field 4 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(ConstTok, ExcelMappingHeader."Main Field 4 Name") + '%4)';
                if ExcelMappingHeader."Main Field 5 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(ConstTok, ExcelMappingHeader."Main Field 5 Name") + '%5)';
                if ExcelMappingHeader."Main Field 6 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(ConstTok, ExcelMappingHeader."Main Field 6 Name") + '%6)';
                if ExcelMappingHeader."Main Field 7 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(ConstTok, ExcelMappingHeader."Main Field 7 Name") + '%7)';
                Rec."View Formula" := Rec."View Formula" + ')';
            end;
        end else
            if BelowxRec then
                if Rec."Source Table No." = xRec."Source Table No." then
                    if Rec."View Formula" = '' then
                        Rec."View Formula" := xRec."View Formula";
#pragma warning restore
    end;

    trigger OnModifyRecord(): Boolean
    begin
        GlobalExcelMappingHeader.Get(Rec."Report No.");
        if GlobalExcelMappingHeader.Status = GlobalExcelMappingHeader.Status::Released then
            Error(Errtext002);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if BelowxRec then
            Rec.Position := xRec.Position + 1
        else
            Rec.Position := 1;
        if xRec."Source Table No." <> 0 then
            Rec.Validate("Source Table No.", xRec."Source Table No.");
    end;

    var
        GlobalExcelMappingHeader: Record "HISExcel Mapping Header";
        InputStyle: Boolean;
        RelatedStyle: Boolean;
        Style: Boolean;
        ColID: Code[10];
        RelatedTableName: Text[100];
        ConstTok: Label ',%1=CONST(', Locked = true;
        ErrText001: Label 'You cannot decrease Position 1.';
        Errtext002: Label 'It is not possible to edit released documents';

    local procedure LookupRelatedField(): Integer
    var
        Field: Record "Field";
        FieldList: Page "HISFields Lookup";
        RefLine: Record "HISExcel Mapping";
    begin
        if Rec."Related to Position" = 0 then
            exit(0);
        if not RefLine.Get(Rec."Report No.", Rec."Related to Position") then
            exit(0);
        if RefLine."Source Table No." = 0 then
            exit(0);
        Field.SetRange(TableNo, RefLine."Source Table No.");
        Field.SetRange(Class, Field.Class::Normal);
        Field.SetRange(ObsoleteState, Field.ObsoleteState::No);
        FieldList.SetTableView(Field);
        FieldList.LookupMode(true);
        if FieldList.RunModal() = Action::LookupOK then begin
            FieldList.GetRecord(Field);
            exit(Field."No.");
        end;
        exit(0);
    end;

    local procedure CalcViewFormula(): Text[250]
    var
        RelatedRecRef: RecordRef;
        SourceField: Record "Field";
        RelatedFieldRef: FieldRef;
        ParentLine: Record "HISExcel Mapping";
        ParentTableNo: Integer;
        WhereConstLbl: Label 'WHERE(%1=CONST(';
        ViewFormula: Text;
    begin
        if Rec."Related to Field No." = 0 then
            exit('');
        if Rec."Source Table No." = 0 then
            exit('');

        // Parent-Tabelle ermitteln:
        // - Normale Zeile: Related to Table No. gesetzt
        // - Container-Zeile (Source Field No. = 0): Parent via Related to Position
        if Rec."Related to Table No." <> 0 then
            ParentTableNo := Rec."Related to Table No."
        else begin
            if Rec."Related to Position" = 0 then
                exit('');
            if not ParentLine.Get(Rec."Report No.", Rec."Related to Position") then
                exit('');
            ParentTableNo := ParentLine."Source Table No.";
            if ParentTableNo = 0 then
                exit('');
        end;

        RelatedRecRef.Open(ParentTableNo);
        SourceField.SetRange(TableNo, Rec."Source Table No.");

        // Feldname aus Parent-Tabelle -> gleichnamiges Feld in Source-Tabelle suchen
        RelatedFieldRef := RelatedRecRef.Field(Rec."Related to Field No.");
        SourceField.SetRange(FieldName, RelatedFieldRef.Name);
        if SourceField.FindFirst() then
            ViewFormula := StrSubstNo(WhereConstLbl, SourceField.FieldName) + '%1)'
        else
            ViewFormula := StrSubstNo(WhereConstLbl, RelatedFieldRef.Name) + '%1)';

        if Rec."Related to Field No. 2" <> 0 then begin
            RelatedFieldRef := RelatedRecRef.Field(Rec."Related to Field No. 2");
            SourceField.SetRange(FieldName, RelatedFieldRef.Name);
            if SourceField.FindFirst() then
                ViewFormula += StrSubstNo(ConstTok, SourceField.FieldName) + '%2)'
            else
                ViewFormula += StrSubstNo(ConstTok, RelatedFieldRef.Name) + '%2)';
        end;
        if Rec."Related to Field No. 3" <> 0 then begin
            RelatedFieldRef := RelatedRecRef.Field(Rec."Related to Field No. 3");
            SourceField.SetRange(FieldName, RelatedFieldRef.Name);
            if SourceField.FindFirst() then
                ViewFormula += StrSubstNo(ConstTok, SourceField.FieldName) + '%3)'
            else
                ViewFormula += StrSubstNo(ConstTok, RelatedFieldRef.Name) + '%3)';
        end;
        if Rec."Related to Field No. 4" <> 0 then begin
            RelatedFieldRef := RelatedRecRef.Field(Rec."Related to Field No. 4");
            SourceField.SetRange(FieldName, RelatedFieldRef.Name);
            if SourceField.FindFirst() then
                ViewFormula += StrSubstNo(ConstTok, SourceField.FieldName) + '%4)'
            else
                ViewFormula += StrSubstNo(ConstTok, RelatedFieldRef.Name) + '%4)';
        end;
        if Rec."Related to Field No. 5" <> 0 then begin
            RelatedFieldRef := RelatedRecRef.Field(Rec."Related to Field No. 5");
            SourceField.SetRange(FieldName, RelatedFieldRef.Name);
            if SourceField.FindFirst() then
                ViewFormula += StrSubstNo(ConstTok, SourceField.FieldName) + '%5)'
            else
                ViewFormula += StrSubstNo(ConstTok, RelatedFieldRef.Name) + '%5)';
        end;
        if Rec."Related to Field No. 6" <> 0 then begin
            RelatedFieldRef := RelatedRecRef.Field(Rec."Related to Field No. 6");
            SourceField.SetRange(FieldName, RelatedFieldRef.Name);
            if SourceField.FindFirst() then
                ViewFormula += StrSubstNo(ConstTok, SourceField.FieldName) + '%6)'
            else
                ViewFormula += StrSubstNo(ConstTok, RelatedFieldRef.Name) + '%6)';
        end;
        if Rec."Related to Field No. 7" <> 0 then begin
            RelatedFieldRef := RelatedRecRef.Field(Rec."Related to Field No. 7");
            SourceField.SetRange(FieldName, RelatedFieldRef.Name);
            if SourceField.FindFirst() then
                ViewFormula += StrSubstNo(ConstTok, SourceField.FieldName) + '%7)'
            else
                ViewFormula += StrSubstNo(ConstTok, RelatedFieldRef.Name) + '%7)';
        end;
        RelatedRecRef.Close();

        ViewFormula += ')';
        exit(CopyStr(ViewFormula, 1, 250));
    end;

    local procedure ChangeRelation(pOldPos: Integer; pNewPos: Integer)
    var
        ExcelMappingLine: Record "HISExcel Mapping";
    begin
        ExcelMappingLine.SetRange("Report No.", Rec."Report No.");
        ExcelMappingLine.SetRange("Related to Position", pOldPos);
        if ExcelMappingLine.FindSet(true) then
            repeat
                ExcelMappingLine."Related to Position" := pNewPos;
                ExcelMappingLine.Modify();
            until ExcelMappingLine.Next() = 0;
    end;

    local procedure DecreasePos()
    var
        ExcelMappingLine: Record "HISExcel Mapping";
        NewPosition: Integer;
        OldPosition: Integer;
        ReportNumber: Integer;
    begin
        ReportNumber := Rec."Report No.";
        ExcelMappingLine.SetCurrentKey("Report No.", Position);
        ExcelMappingLine.SetRange("Report No.", Rec."Report No.");
        ExcelMappingLine.SetFilter(Position, '%1..', Rec.Position);
        if not ExcelMappingLine.IsEmpty then begin
            ExcelMappingLine.FindFirst();
            if ExcelMappingLine.Position = 1 then
                Error(ErrText001);
            repeat
                OldPosition := ExcelMappingLine.Position;
                NewPosition := ExcelMappingLine.Position - 1;
                ExcelMappingLine.Rename(ReportNumber, NewPosition);
                ChangeRelation(OldPosition, NewPosition);
            until ExcelMappingLine.Next() = 0;
        end;
    end;

    local procedure GetxColID(pColumn: Integer) pXColID: Text[10]
    var
        c: Char;
        i: Integer;
        x: Integer;
        y: Integer;
        t: Text[30];
    begin
        pXColID := '';
        x := pColumn;
        while x > 26 do begin
            y := x mod 26;
            if y = 0 then
                y := 26;
            c := 64 + y;
            i := i + 1;
            t[i] := c;
            x := (x - y) div 26;
        end;
        if x > 0 then begin
            c := 64 + x;
            i := i + 1;
            t[i] := c;
        end;
        for x := 1 to i do
            pXColID[x] := t[1 + i - x];
    end;

    local procedure IncreasePos()
    var
        ExcelMappingLine: Record "HISExcel Mapping";
        NewPosition: Integer;
        OldPosition: Integer;
        ReportNumber: Integer;
    begin
        ReportNumber := Rec."Report No.";
        ExcelMappingLine.SetCurrentKey("Report No.", Position);
        ExcelMappingLine.SetRange("Report No.", Rec."Report No.");
        ExcelMappingLine.SetFilter(Position, '%1..', Rec.Position);
        if not ExcelMappingLine.IsEmpty then begin
            ExcelMappingLine.FindLast();
            repeat
                OldPosition := ExcelMappingLine.Position;
                NewPosition := ExcelMappingLine.Position + 1;
                ExcelMappingLine.Rename(ReportNumber, NewPosition);
                ChangeRelation(OldPosition, NewPosition);
            until ExcelMappingLine.Next(-1) = 0;
        end;
    end;
}
