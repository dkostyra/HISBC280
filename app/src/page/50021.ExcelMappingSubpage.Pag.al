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
                    DrillDownPageId = "Fields Lookup";
                    Lookup = true;
                    LookupPageId = "Fields Lookup";
                    Style = StandardAccent;
                    StyleExpr = Style;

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
                    end;
                }
                field("Related to Field No."; Rec."Related to Field No.")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                    ToolTip = '%1';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field Name"; Rec."Related Field Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 2"; Rec."Related to Field No. 2")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                    ToolTip = '%2';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 2 Name"; Rec."Related Field 2 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 3"; Rec."Related to Field No. 3")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                    ToolTip = '%3';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 3 Name"; Rec."Related Field 3 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 4"; Rec."Related to Field No. 4")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                    ToolTip = '%4';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 4 Name"; Rec."Related Field 4 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 5"; Rec."Related to Field No. 5")
                {
                    Style = Favorable;
                    StyleExpr = RelatedStyle;
                    ToolTip = '%5';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 5 Name"; Rec."Related Field 5 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 6"; Rec."Related to Field No. 6")
                {
                    ToolTip = '%6';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 6 Name"; Rec."Related Field 6 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 7"; Rec."Related to Field No. 7")
                {
                    ToolTip = '%7';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula();
                    end;
                }
                field("Related Field 7 Name"; Rec."Related Field 7 Name")
                {
                    Visible = false;
                }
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
                    DrillDownPageId = "Fields Lookup";
                    Lookup = true;
                    LookupPageId = "Fields Lookup";
                }
                field("Destination Field Name"; Rec."Destination Field Name") { }
                field("Import Deletion"; Rec."Import Deletion") { }
                field("XML Element Name"; Rec."XML Element Name") { }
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
    begin
        ColID := GetxColID(Rec.Position);
        Style := false;
        InputStyle := false;
        RelatedStyle := false;
        if GlobalExcelMappingHeader.Get(Rec."Report No.") then
            if GlobalExcelMappingHeader."Detail Table No." <> 0 then
                Style := Rec."Source Table No." = GlobalExcelMappingHeader."Detail Table No.";
        if Rec."Field Type" = Rec."Field Type"::Input then
            InputStyle := true;
        if Rec."Related to Position" <> 0 then
            RelatedStyle := true;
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
        ConstTok: Label ',%1=CONST(', Locked = true;
        ErrText001: Label 'You cannot decrease Position 1.';
        Errtext002: Label 'It is not possible to edit released documents';

    local procedure CalcViewFormula(): Text[250]
    var
        RecRef: RecordRef;
        FieldRef: FieldRef;
        WhereConstLbl: Label 'WHERE(%1=CONST(';
        ViewFormula: Text;
    begin
        if Rec."Related to Table No." = 0 then
            exit('');

        RecRef.Open(Rec."Source Table No.");
        if RecRef.FindLast() then;
        Clear(FieldRef);

        if Rec."Related to Field No." <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No.");
            ViewFormula := StrSubstNo(WhereConstLbl, FieldRef.Name) + '%1)';
        end;

        if Rec."Related to Field No. 2" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 2");
            ViewFormula := ViewFormula + StrSubstNo(ConstTok, FieldRef.Name) + '%2)';
        end;

        if Rec."Related to Field No. 3" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 3");
            ViewFormula := ViewFormula + StrSubstNo(ConstTok, FieldRef.Name) + '%3)';
        end;
        if Rec."Related to Field No. 4" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 4");
            ViewFormula := ViewFormula + StrSubstNo(ConstTok, FieldRef.Name) + '%4)';
        end;
        if Rec."Related to Field No. 5" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 5");
            ViewFormula := ViewFormula + StrSubstNo(ConstTok, FieldRef.Name) + '%5)';
        end;
        if Rec."Related to Field No. 6" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 6");
            ViewFormula := ViewFormula + StrSubstNo(ConstTok, FieldRef.Name) + '%6)';
        end;
        if Rec."Related to Field No. 7" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 7");
            ViewFormula := ViewFormula + StrSubstNo(ConstTok, FieldRef.Name) + '%7)';
        end;
        ViewFormula := ViewFormula + ')';
        if StrLen(ViewFormula) > 250 then
            Message('Zu lang');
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
