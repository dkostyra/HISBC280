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
    SourceTable = "Excel Mapping";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Report No."; "Report No.")
                {
                    Visible = false;
                }
                field(ColID; ColID)
                {
                    Editable = false;
                }
                field(Control60003; Position)
                {
                }
                field(Headline; Headline)
                {
                }
                field("Field Type"; "Field Type")
                {
                    Style = Attention;
                    StyleExpr = bInputStype;
                }
                field(Formula; Formula)
                {
                    Caption = 'Formula (%1=Curr. Line, %2=Main Line';
                }
                field("Source Table No."; "Source Table No.")
                {
                    Style = StandardAccent;
                    StyleExpr = bStyle;

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Source Table Name"; "Source Table Name")
                {
                    Style = StandardAccent;
                    StyleExpr = bStyle;
                }
                field("Source Field No."; "Source Field No.")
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
                field("Source Field Name"; "Source Field Name")
                {
                    Style = StandardAccent;
                    StyleExpr = bStyle;
                }
                field("View Formula"; "View Formula")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                }
                field("Related to Position"; "Related to Position")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;

                    trigger OnValidate()
                    begin
                        "View Formula" := CalcViewFormula;
                    end;
                }
                field("Related to Field No."; "Related to Field No.")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                    ToolTip = '%1';

                    trigger OnValidate()
                    begin
                        "View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field Name"; "Related Field Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 2"; "Related to Field No. 2")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                    ToolTip = '%2';

                    trigger OnValidate()
                    begin
                        "View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field 2 Name"; "Related Field 2 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 3"; "Related to Field No. 3")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                    ToolTip = '%3';

                    trigger OnValidate()
                    begin
                        "View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field 3 Name"; "Related Field 3 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 4"; "Related to Field No. 4")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                    ToolTip = '%4';

                    trigger OnValidate()
                    begin
                        "View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field 4 Name"; "Related Field 4 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 5"; "Related to Field No. 5")
                {
                    Style = Favorable;
                    StyleExpr = bRelatedStyle;
                    ToolTip = '%5';

                    trigger OnValidate()
                    begin
                        "View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field 5 Name"; "Related Field 5 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 6"; "Related to Field No. 6")
                {
                    ToolTip = '%6';

                    trigger OnValidate()
                    begin
                        "View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field 6 Name"; "Related Field 6 Name")
                {
                    Visible = false;
                }
                field("Related to Field No. 7"; "Related to Field No. 7")
                {
                    ToolTip = '%7';

                    trigger OnValidate()
                    begin
                        "View Formula" := CalcViewFormula;
                    end;
                }
                field("Related Field 7 Name"; "Related Field 7 Name")
                {
                    Visible = false;
                }
                field("Detail Total"; "Detail Total")
                {
                }
                field("Find first Record"; "Find first Record")
                {
                }
                field("Find last Record"; "Find last Record")
                {
                }
                field("Skip Record when empty"; "Skip Record when empty")
                {
                }
                field("Count"; Count)
                {
                }
                field(Bold; Bold)
                {
                    Visible = false;
                }
                field(Itallic; Itallic)
                {
                    Visible = false;
                }
                field(Underline; Underline)
                {
                    Visible = false;
                }
                field("Add Totals"; "Add Totals")
                {
                }
                field("Change Sign"; "Change Sign")
                {
                }
                field(Validation; Validation)
                {
                }
                field("Hide Column"; "Hide Column")
                {
                }
                field("Import Order"; "Import Order")
                {
                }
                field("Import No. Series Code"; "Import No. Series Code")
                {
                }
                field("Destination Table No."; "Destination Table No.")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Destination Table Name"; "Destination Table Name")
                {

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Destination Field No."; "Destination Field No.")
                {
                    DrillDownPageID = "Fields Lookup";
                    Lookup = true;
                    LookupPageID = "Fields Lookup";
                }
                field("Destination Field Name"; "Destination Field Name")
                {
                }
                field("Import Deletion"; "Import Deletion")
                {
                }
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
        ColID := GetxColID(Position);
        bStyle := false;
        bInputStype := false;
        bRelatedStyle := false;
        if ExHeader.Get("Report No.") then
            if ExHeader."Detail Table No." <> 0 then
                bStyle := "Source Table No." = ExHeader."Detail Table No.";
        if "Field Type" = "Field Type"::Input then
            bInputStype := true;
        if "Related to Position" <> 0 then
            bRelatedStyle := true;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        ExHeader: Record "Excel Mapping Header";
        ExLine: Record "Excel Mapping";
    begin
        ExHeader.Get("Report No.");
        if "Source Table No." = ExHeader."Main Table No." then begin
            if "View Formula" = '' then begin
                if ExHeader."Main Field No." <> 0 then begin
                    ExHeader.CalcFields("Main Field Name", "Main Field 2 Name", "Main Field 3 Name", "Main Field 4 Name", "Main Field 5 Name", "Main Field 6 Name", "Main Field 7 Name");
                    "View Formula" := StrSubstNo('WHERE(%1=CONST(', ExHeader."Main Field Name") + '%1)';
                end;
                if ExHeader."Main Field 2 No." <> 0 then
                    "View Formula" := "View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 2 Name") + '%2)';
                if ExHeader."Main Field 3 No." <> 0 then
                    "View Formula" := "View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 3 Name") + '%3)';
                if ExHeader."Main Field 4 No." <> 0 then
                    "View Formula" := "View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 4 Name") + '%4)';
                if ExHeader."Main Field 5 No." <> 0 then
                    "View Formula" := "View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 5 Name") + '%5)';
                if ExHeader."Main Field 6 No." <> 0 then
                    "View Formula" := "View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 6 Name") + '%6)';
                if ExHeader."Main Field 7 No." <> 0 then
                    "View Formula" := "View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 7 Name") + '%7)';
                "View Formula" := "View Formula" + ')';
            end;
        end else begin
            if BelowxRec then
                if "Source Table No." = xRec."Source Table No." then
                    if "View Formula" = '' then
                        "View Formula" := xRec."View Formula";
        end;
    end;

    trigger OnModifyRecord(): Boolean
    begin
        ExHeader.Get("Report No.");
        if ExHeader.Status = ExHeader.Status::Released then
            Error(Errtext002);
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if BelowxRec then
            Position := xRec.Position + 1
        else
            Position := 1;
        if xRec."Source Table No." <> 0 then
            Validate("Source Table No.", xRec."Source Table No.");
    end;

    var
        ColID: Code[10];
        ExHeader: Record "Excel Mapping Header";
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
        lExMap: Record "Excel Mapping";
        lReportNo: Integer;
        lNewPos: Integer;
        OldPos: Integer;
    begin
        lReportNo := "Report No.";
        lExMap.SetCurrentKey("Report No.", Position);
        lExMap.SetRange("Report No.", "Report No.");
        lExMap.SetFilter(Position, '%1..', Position);
        if lExMap.FindSet(true, true) then begin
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
        lExMap: Record "Excel Mapping";
        lReportNo: Integer;
        lNewPos: Integer;
        OldPos: Integer;
    begin
        lReportNo := "Report No.";
        lExMap.SetCurrentKey("Report No.", Position);
        lExMap.SetRange("Report No.", "Report No.");
        lExMap.SetFilter(Position, '%1..', Position);
        if lExMap.FindSet(true, true) then begin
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
        lExMap: Record "Excel Mapping";
    begin
        lExMap.SetRange("Report No.", "Report No.");
        lExMap.SetRange("Related to Position", pOldPos);
        if lExMap.FindSet(true, false) then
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
        if "Related to Table No." = 0 then
            exit('');

        RecRef.Open("Source Table No.");
        if RecRef.FindLast then;
        Clear(FieldRef);

        if "Related to Field No." <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field("Related to Field No.");
            ViewFormula := StrSubstNo('WHERE(%1=CONST(', FieldRef.Name) + '%1)';
        end;

        if "Related to Field No. 2" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field("Related to Field No. 2");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%2)';
        end;

        if "Related to Field No. 3" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field("Related to Field No. 3");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%3)';
        end;
        if "Related to Field No. 4" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field("Related to Field No. 4");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%4)';
        end;
        if "Related to Field No. 5" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field("Related to Field No. 5");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%5)';
        end;
        if "Related to Field No. 6" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field("Related to Field No. 6");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%6)';
        end;
        if "Related to Field No. 7" <> 0 then begin
            Clear(FieldRef);
            FieldRef := RecRef.Field("Related to Field No. 7");
            ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%7)';
        end;
        ViewFormula := ViewFormula + ')';
        exit(ViewFormula);
    end;
}

