#pragma implicitwith disable
page 50021 "HISExcel Mapping Subpage"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS105  2020-07-01  DAKO                 New Object.

    Caption = 'Excel Mapping Subpage';
    DelayedInsert = true;
    PageType = ListPart;
    SourceTable = "HISExcel Mapping";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Report No."; Rec."Report No.")
                {
                    Visible = false;
                }
                field(ColID; ColID)
                {
                    Editable = false;
                }
                field(Control60003; Rec.Position) { }
                field(Headline; Rec.Headline) { }
                field("Field Type"; Rec."Field Type")
                {
                    Style = Attention;
                    StyleExpr = bInputStype;
                }
                field(Formula; Rec.Formula)
                {
                    Caption = 'Formula (%1=Curr. Line, %2=Main Line';
                }
                field("Source Table No."; Rec."Source Table No.")
                {
                    Style = StandardAccent;
                    StyleExpr = bStyle;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Source Table Name"; Rec."Source Table Name")
                {
                    Style = StandardAccent;
                    StyleExpr = bStyle;
                }
                field("Source Field No."; Rec."Source Field No.")
                {
                    DrillDownPageID = "Fields Lookup";
                    Lookup = true;
                    LookupPageID = "Fields Lookup";
                    Style = StandardAccent;
                    StyleExpr = bStyle;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Source Field Name"; Rec."Source Field Name")
                {
                    Style = StandardAccent;
                    StyleExpr = bStyle;
                }
                field("View Formula"; Rec."View Formula")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                }
                field("Related to Position"; Rec."Related to Position")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula;
                    end;
                }
                field("Related to Field No."; Rec."Related to Field No.")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                    ToolTip = '%1';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field Name"; Rec."Related Field Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 2"; Rec."Related to Field No. 2")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                    ToolTip = '%2';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field 2 Name"; Rec."Related Field 2 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 3"; Rec."Related to Field No. 3")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                    ToolTip = '%3';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field 3 Name"; Rec."Related Field 3 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 4"; Rec."Related to Field No. 4")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                    ToolTip = '%4';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field 4 Name"; Rec."Related Field 4 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 5"; Rec."Related to Field No. 5")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                    ToolTip = '%5';

                    trigger OnValidate()
                    begin
                        Rec."View Formula" := CalcViewFormula;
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
                        Rec."View Formula" := CalcViewFormula;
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
                        Rec."View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field 7 Name"; Rec."Related Field 7 Name")
                {
                    Visible = false;
                }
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
                        CurrPage.Update;
                    end;
                }
                field("Destination Table Name"; Rec."Destination Table Name")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Destination Field No."; Rec."Destination Field No.")
                {
                    DrillDownPageID = "Fields Lookup";
                    Lookup = true;
                    LookupPageID = "Fields Lookup";
                }
                field("Destination Field Name"; Rec."Destination Field Name") { }
                field("Import Deletion"; Rec."Import Deletion") { }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group(Position)
            {
                action("Increase Position")
                {
                    Caption = 'Increase Position';
                    Image = MoveDown;

                    trigger OnAction()
                    begin
                        IncreasePos;
                    end;
                }
                action("Decrease Position")
                {
                    Caption = 'Decrease Position';
                    Image = MoveUp;

                    trigger OnAction()
                    begin
                        DecreasePos;
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ColID := GetxColID(Rec.Position);
        bStyle := false;
        bInputStype := false;
        bRelatedStyle := false;
        if ExHeader.Get(Rec."Report No.") then
            if ExHeader."Detail Table No." <> 0 then
                bStyle := Rec."Source Table No." = ExHeader."Detail Table No.";
        if Rec."Field Type" = Rec."Field Type"::Input then
            bInputStype := true;
        if Rec."Related to Position" <> 0 then
            bRelatedStyle := true;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        ExHeader: Record "HISExcel Mapping Header";
        ExLine: Record "HISExcel Mapping";
    begin
        ExHeader.Get(Rec."Report No.");
        if Rec."Source Table No." = ExHeader."Main Table No." then begin
            if Rec."View Formula" = '' then begin
                if ExHeader."Main Field No." <> 0 then begin
                    ExHeader.CalcFields("Main Field Name", "Main Field 2 Name", "Main Field 3 Name", "Main Field 4 Name", "Main Field 5 Name", "Main Field 6 Name", "Main Field 7 Name");
                    Rec."View Formula" := StrSubstNo('WHERE(%1=CONST(', ExHeader."Main Field Name") + '%1)';
                end;
                if ExHeader."Main Field 2 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 2 Name") + '%2)';
                if ExHeader."Main Field 3 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 3 Name") + '%3)';
                if ExHeader."Main Field 4 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 4 Name") + '%4)';
                if ExHeader."Main Field 5 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 5 Name") + '%5)';
                if ExHeader."Main Field 6 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 6 Name") + '%6)';
                if ExHeader."Main Field 7 No." <> 0 then
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 7 Name") + '%7)';
                Rec."View Formula" := Rec."View Formula" + ')';
            end;
        end else begin
            if BelowxRec then
                if Rec."Source Table No." = xRec."Source Table No." then
                    if Rec."View Formula" = '' then
                        Rec."View Formula" := xRec."View Formula";
        end;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        ExHeader.Get(Rec."Report No.");
        if ExHeader.Status = ExHeader.Status::Released then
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
        ColID: Code[10];
        ExHeader: Record "HISExcel Mapping Header";
        ErrText001: Label 'You cannot decrease Position 1.';
        Errtext002: Label 'It is not possible to edit released documents';
        bStyle: Boolean;
        bInputStype: Boolean;
        bRelatedStyle: Boolean;
        tOptionCaptionImportOnly: Label 'Konstante,Import,Variable';
        tOptionCaptionExport: Label 'Export,Eingabe,Formel';
        tOptioncaption: Text[100];

    local procedure GetxColID(pColumn: Integer) pXColID: Text[10]
    var
        x: Integer;
        i: Integer;
        y: Integer;
        c: Char;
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
        lExMap: Record "HISExcel Mapping";
        lReportNo: Integer;
        lNewPos: Integer;
        OldPos: Integer;
    begin
        lReportNo := Rec."Report No.";
        lExMap.SetCurrentKey("Report No.", Position);
        lExMap.SetRange("Report No.", Rec."Report No.");
        lExMap.SetFilter(Position, '%1..', Rec.Position);
        if lExMap.FINDSET(TRUE) then begin
            lExMap.FindLast;
            repeat
                OldPos := lExMap.Position;
                lNewPos := lExMap.Position + 1;
                lExMap.Rename(lReportNo, lNewPos);
                ChangeRelation(OldPos, lNewPos);
            until lExMap.Next(-1) = 0;
        end;
    end;

    local procedure DecreasePos()
    var
        lExMap: Record "HISExcel Mapping";
        lReportNo: Integer;
        lNewPos: Integer;
        OldPos: Integer;
    begin
        lReportNo := Rec."Report No.";
        lExMap.SetCurrentKey("Report No.", Position);
        lExMap.SetRange("Report No.", Rec."Report No.");
        lExMap.SetFilter(Position, '%1..', Rec.Position);
        if lExMap.FINDSET(TRUE) then begin
            lExMap.FindFirst;
            if lExMap.Position = 1 then
                Error(ErrText001);
            repeat
                OldPos := lExMap.Position;
                lNewPos := lExMap.Position - 1;
                lExMap.Rename(lReportNo, lNewPos);
                ChangeRelation(OldPos, lNewPos);
            until lExMap.Next = 0;
        end;
    end;

    local procedure ChangeRelation(pOldPos: Integer; pNewPos: Integer)
    var
        lExMap: Record "HISExcel Mapping";
    begin
        lExMap.SetRange("Report No.", Rec."Report No.");
        lExMap.SetRange("Related to Position", pOldPos);
        if lExMap.FINDSET(TRUE) then
            repeat
                lExMap."Related to Position" := pNewPos;
                lExMap.Modify;
            until lExMap.Next = 0;
    end;

    local procedure CalcViewFormula(): Text[250]
    var
        FieldRef: FieldRef;
        RecRef: RecordRef;
        ViewFormula: Text[250];
    begin
        if Rec."Related to Table No." = 0 then
            exit('');

        RecRef.Open(Rec."Source Table No.");
        if RecRef.FindLast then;
        Clear(FieldRef);

        if Rec."Related to Field No." <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No.");
            ViewFormula := StrSubstNo('WHERE(%1=CONST(', FieldRef.Name) + '%1)';
        end;

        if Rec."Related to Field No. 2" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 2");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%2)';
        end;

        if Rec."Related to Field No. 3" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 3");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%3)';
        end;
        if Rec."Related to Field No. 4" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 4");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%4)';
        end;
        if Rec."Related to Field No. 5" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 5");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%5)';
        end;
        if Rec."Related to Field No. 6" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 6");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%6)';
        end;
        if Rec."Related to Field No. 7" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field(Rec."Related to Field No. 7");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%7)';
        end;
        ViewFormula := ViewFormula + ')';
        exit(ViewFormula);
    end;
}

#pragma implicitwith restore

