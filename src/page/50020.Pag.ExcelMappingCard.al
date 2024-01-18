page 50020 "HISExcel Mapping Card"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS105  2020-07-01  DAKO                 New Object.

    PageType = Card;
    SourceTable = "Excel Mapping Header";

    layout
    {
        area(content)
        {
            group("Main Table")
            {
                Caption = 'Haupttabelle';
                field("Nr."; "Nr.")
                {
                }
                field(Description; Description)
                {
                }
                field("Main Table No."; "Main Table No.")
                {

                    trigger OnValidate()
                    var
                        rObject: Record "Object";
                        rField: Record "Field";
                        RecRef: RecordRef;
                        FieldRef: FieldRef;
                        KeyRef: KeyRef;
                        KeyIndex: Integer;
                        j: Integer;
                        ExMap: Record "Excel Mapping";
                        ExHeader: Record "Excel Mapping Header";
                        ViewFormula: Text[250];
                    begin
                        if "Main Table No." = 0 then
                            exit;

                        RecRef.Open("Main Table No.");
                        Clear(KeyRef);

                        KeyIndex := 1;

                        RecRef.CurrentKeyIndex(KeyIndex);
                        KeyRef := RecRef.KeyIndex(KeyIndex);
                        if RecRef.FindLast then;
                        "Main Field No." := 0;
                        "Main Field 2 No." := 0;
                        "Main Field 3 No." := 0;
                        "Main Field 4 No." := 0;
                        "Main Field 5 No." := 0;
                        "Main Field 6 No." := 0;
                        "Main Field 7 No." := 0;
                        for j := 1 to KeyRef.FieldCount do begin
                            Clear(FieldRef);
                            FieldRef := KeyRef.FieldIndex(j);
                            if j = 1 then begin
                                "Main Field No." := FieldRef.Number;
                                ViewFormula := StrSubstNo('WHERE(%1=CONST(', FieldRef.Name) + '%1)';
                            end;
                            if j = 2 then begin
                                "Main Field 2 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%2)';
                            end;
                            if j = 3 then begin
                                "Main Field 3 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%3)';
                            end;
                            if j = 4 then begin
                                "Main Field 4 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%4)';
                            end;
                            if j = 5 then begin
                                "Main Field 5 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%5)';
                            end;
                            if j = 6 then begin
                                "Main Field 6 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%6)';
                            end;
                            if j = 7 then begin
                                "Main Field 7 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%7)';
                            end;
                        end;
                        ViewFormula := ViewFormula + ')';
                        for j := 1 to KeyRef.FieldCount do begin
                            Clear(FieldRef);
                            FieldRef := KeyRef.FieldIndex(j);
                            ExMap.Init;
                            ExMap."Report No." := Rec."Nr.";
                            ExMap.Position := j;
                            ExMap.Validate("Source Table No.", Rec."Main Table No.");
                            ExMap."View Formula" := ViewFormula;
                            ExMap.Validate("Source Field No.", FieldRef.Number);
                            ExMap.Insert(true);
                            /*
                            IF j = 1 THEN BEGIN
                              ExMap.INIT;
                              ExMap."Report No." := Rec."Nr.";
                              ExMap.Position := j;
                              ExMap.VALIDATE("Source Table No.",Rec."Main Table No.");
                              ExMap."View Formula" := ViewFormula;
                              ExMap.VALIDATE("Source Field No.",FieldRef.NUMBER);
                              ExMap.INSERT(TRUE);
                            END;
                            IF j = 2 THEN BEGIN
                              ExMap.INIT;
                              ExMap."Report No." := Rec."Nr.";
                              ExMap.Position := j;
                              ExMap.VALIDATE("Source Table No.",Rec."Main Table No.");
                              ExMap."View Formula" := ViewFormula;
                              ExMap.VALIDATE("Source Field No.",FieldRef.NUMBER);
                              ExMap.INSERT(TRUE);
                            END;
                            IF j = 3 THEN BEGIN
                              ExMap.INIT;
                              ExMap."Report No." := Rec."Nr.";
                              ExMap.Position := j;
                              ExMap.VALIDATE("Source Table No.",Rec."Main Table No.");
                              ExMap."View Formula" := ViewFormula;
                              ExMap.VALIDATE("Source Field No.",FieldRef.NUMBER);
                              ExMap.INSERT(TRUE);
                            END;
                            IF j = 4 THEN BEGIN
                              ExMap.INIT;
                              ExMap."Report No." := Rec."Nr.";
                              ExMap.Position := j;
                              ExMap.VALIDATE("Source Table No.",Rec."Main Table No.");
                              ExMap."View Formula" := ViewFormula;
                              ExMap.VALIDATE("Source Field No.",FieldRef.NUMBER);
                              ExMap.INSERT(TRUE);
                            END;
                            */
                        end;
                        CurrPage.Update;

                    end;
                }
                field("Main Table Description"; "Main Table Description")
                {
                }
                field("Key Index"; "Key Index")
                {
                }
                field("Key"; Key)
                {
                }
                field("View Formula"; "View Formula")
                {
                }
                field("Detail Table No."; "Detail Table No.")
                {
                }
                field("New Tab per Record"; "New Tab per Record")
                {
                }
                field("New Tab Main Field Ref."; "New Tab Main Field Ref.")
                {
                }
                field(Status; Status)
                {
                }
            }
            group("Filter and Integration")
            {
                field("Parameter Field No."; "Parameter Field No.")
                {
                    DrillDownPageID = "Fields Lookup";
                    Lookup = true;
                    LookupPageID = "Fields Lookup";

                    trigger OnValidate()
                    begin
                        ValidateViewFormula;
                        CurrPage.Update;
                    end;
                }
                field("Parameter Field Name"; "Parameter Field Name")
                {
                }
                field("Parameter Field Value"; "Parameter Field Value")
                {
                    ToolTip = '%1 for Header View Filter';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        RecRef: RecordRef;
                        VarRecRef: Variant;
                        FldRef: FieldRef;
                    begin
                        RecRef.Open("Main Table No.");
                        VarRecRef := RecRef;

                        if PAGE.RunModal(0, VarRecRef) = ACTION::LookupOK then begin
                            GlobalLanguage(1033);
                            RecRef := VarRecRef;
                            FldRef := RecRef.Field("Parameter Field No.");
                            "Parameter Field Value" := FldRef.Value;
                            GlobalLanguage(1031);
                        end;
                    end;

                    trigger OnValidate()
                    begin
                        ValidateViewFormula;
                    end;
                }
                field("Date Filter"; "Date Filter")
                {
                    ToolTip = '%6 for Header View Filter, %6 for Line View Filter ';
                }
                field("Period Filter"; "Period Filter")
                {
                    ToolTip = '%7 for Header View Filter, %7 for Line View Filter';
                }
                field("Pre-Processing Codeunit"; "Pre-Processing Codeunit")
                {
                }
                field("Post-Processing Codeunit"; "Post-Processing Codeunit")
                {
                }
                field("Page ID"; "Page ID")
                {
                }
                field(Company; Company)
                {
                }
            }
            group(Import)
            {
                field("Import Only"; "Import Only")
                {
                }
                field("Run Insert Trigger"; "Run Insert Trigger")
                {
                }
                field("Delayed Insert"; "Delayed Insert")
                {
                }
                field("First Data Row"; "First Data Row")
                {
                }
                field("No Header Info"; "No Header Info")
                {
                }
                field("Import Reference Column No."; "Import Reference Column No.")
                {
                }
                field("Import Sheet Name"; "Import Sheet Name")
                {
                }
            }
            group("Main Fields")
            {
                Caption = 'Haupttabelle Bezugsfelder';
                field("Main Field No."; "Main Field No.")
                {
                    DrillDownPageID = "Fields Lookup";
                    Lookup = true;
                    LookupPageID = "Fields Lookup";
                    ToolTip = '%1 for Line View Filter';

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Main Field 2 No."; "Main Field 2 No.")
                {
                    DrillDownPageID = "Fields Lookup";
                    Lookup = true;
                    LookupPageID = "Fields Lookup";
                    ToolTip = '%2 for Line View Filter';

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Main Field 3 No."; "Main Field 3 No.")
                {
                    DrillDownPageID = "Fields Lookup";
                    Lookup = true;
                    LookupPageID = "Fields Lookup";
                    ToolTip = '%3 for Line View Filter';

                    trigger OnValidate()
                    begin
                        CurrPage.Update;
                    end;
                }
                field("Main Field 4 No."; "Main Field 4 No.")
                {
                    DrillDownPageID = "Fields Lookup";
                    LookupPageID = "Fields Lookup";
                    ToolTip = '%4 for Line View Filter';
                }
                field("Main Field 5 No."; "Main Field 5 No.")
                {
                }
                field("Main Field 6 No."; "Main Field 6 No.")
                {
                }
                field("Main Field 7 No."; "Main Field 7 No.")
                {
                }
                field("Date Filter Field No."; "Date Filter Field No.")
                {
                    DrillDownPageID = "Fields Lookup";
                    Lookup = true;
                    LookupPageID = "Fields Lookup";

                    trigger OnValidate()
                    begin
                        ValidateViewFormula;
                        CurrPage.Update;
                    end;
                }
                field("Main Field Name"; "Main Field Name")
                {
                }
                field("Main Field 2 Name"; "Main Field 2 Name")
                {
                }
                field("Main Field 3 Name"; "Main Field 3 Name")
                {
                }
                field("Main Field 4 Name"; "Main Field 4 Name")
                {
                    Editable = false;
                }
                field("Main Field 5 Name"; "Main Field 5 Name")
                {
                }
                field("Main Field 6 Name"; "Main Field 6 Name")
                {
                }
                field("Main Field 7 Name"; "Main Field 7 Name")
                {
                }
                field("Date Filter Field Name"; "Date Filter Field Name")
                {
                }
            }
            part("Field Mapping"; "Excel Mapping Subpage")
            {
                Caption = 'Felder';
                SubPageLink = "Report No." = FIELD ("Nr.");
            }
        }
    }

    actions
    {
        area(creation)
        {
            action(Export)
            {
                Caption = 'Export';
                Image = Excel;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    rp50053: Report "X 2 Excel";
                begin
                    CalcFields("Parameter Field Name");
                    rp50053.SetMainTable("Main Table No.", "Main Field No.", Rec."Nr.", false, Rec."Parameter Field Value", Rec."Parameter Field Name");
                    rp50053.RunModal;
                end;
            }
            action(Release)
            {
                Caption = 'Release';
                Image = ReleaseDoc;
                Promoted = true;
                PromotedCategory = "Report";
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Status := Status::Released;
                    Modify;
                end;
            }
            action(Reopen)
            {
                Caption = 'Reopen';
                Image = ReOpen;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    Status := Status::Open;
                    Modify;
                end;
            }
            action(Import)
            {
                Caption = 'Import';
                Image = Import;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    rp50053: Report "X 2 Excel";
                begin
                    CalcFields("Parameter Field Name");
                    rp50053.SetMainTable("Main Table No.", "Main Field No.", Rec."Nr.", true, Rec."Parameter Field Value", Rec."Parameter Field Name");
                    rp50053.RunModal;
                end;
            }
            group(Edit)
            {
                Caption = 'Edit';
                Image = ExecuteBatch;
                action("Insert Fields")
                {
                    Caption = 'Insert all Fields';
                    Image = Insert;

                    trigger OnAction()
                    var
                        irObject: Record "Object";
                        irFields: Record "Field";
                        ExMap: Record "Excel Mapping";
                        ExMap2: Record "Excel Mapping";
                        pos: Integer;
                    begin
                        if "Main Table No." <> 0 then begin
                            ExMap.SetRange("Report No.", Rec."Nr.");
                            if ExMap.FindLast then
                                pos := ExMap.Position
                            else
                                pos := 0;
                            irObject.SetRange(Type, irObject.Type::Table);
                            irObject.SetRange(ID, "Main Table No.");
                            if irObject.FindFirst then begin
                                irFields.SetRange(TableNo, irObject.ID);
                                irFields.SetRange(Class, irFields.Class::Normal);
                                if irFields.FindSet then
                                    repeat
                                        ExMap2.Reset;
                                        ExMap2.SetRange("Report No.", Rec."Nr.");
                                        ExMap2.SetRange("Source Table No.", irObject.ID);
                                        ExMap2.SetRange("Source Field No.", irFields."No.");
                                        if not ExMap2.FindFirst then begin
                                            pos += 1;
                                            ExMap.Init;
                                            ExMap."Report No." := "Nr.";
                                            ExMap.Position := pos;
                                            if "Import Only" then
                                                ExMap."Field Type" := ExMap."Field Type"::Input;
                                            ExMap.Validate("Source Table No.", irObject.ID);
                                            ExMap.Validate("Source Field No.", irFields."No.");
                                            ExMap.Insert;
                                        end;
                                    until irFields.Next = 0;

                            end;
                        end;
                    end;
                }
                action("Export Mapping")
                {
                    Caption = 'Mapping Exportieren';

                    trigger OnAction()
                    var
                        xmlMapImEx: XMLport "Excel Mapping Definition ImEx";
                        irExMapHeader: Record "Excel Mapping Header";
                    begin
                        irExMapHeader.SetRange("Nr.", "Nr.");
                        xmlMapImEx.SetTableView(irExMapHeader);
                        xmlMapImEx.Run;
                    end;
                }
                action("Import Mapping")
                {
                    Caption = 'Mapping Importieren';

                    trigger OnAction()
                    var
                        xmlMapImEx: XMLport "Excel Mapping Definition ImEx";
                        irExMapHeader: Record "Excel Mapping Header";
                    begin
                        xmlMapImEx.Run;
                    end;
                }
                action("Copy Mapping")
                {
                    Caption = 'Mapping kopieren';

                    trigger OnAction()
                    begin
                        CopyMapping;
                    end;
                }
            }
        }
    }

    trigger OnModifyRecord(): Boolean
    begin
        if (Status = Status::Released) and (xRec.Status = xRec.Status::Released) then
            Error(Errtext001);
    end;

    var
        Errtext001: Label 'It is not possible to edit released documents';

    local procedure ValidateViewFormula()
    begin

        if "Main Table No." <> 0 then begin
            if "View Formula" <> '' then begin
                if not Confirm('Update View Formula ?', true) then
                    exit;
            end;
            "View Formula" := '';

            if "Parameter Field No." <> 0 then begin
                CalcFields("Parameter Field Name");
                "View Formula" := StrSubstNo('WHERE(%1=CONST(', "Parameter Field Name") + '%1)';
            end;
            if "Date Filter Field No." <> 0 then begin
                CalcFields("Date Filter Field Name");
                if "View Formula" = '' then
                    "View Formula" := StrSubstNo('WHERE(%1=FILTER(', "Date Filter Field Name") + '%6)'
                else
                    "View Formula" := "View Formula" + StrSubstNo(',%1=FILTER(', "Date Filter Field Name") + '%6)';
            end;
            if "View Formula" <> '' then
                "View Formula" := "View Formula" + ')';
        end;
    end;

    local procedure CopyMapping()
    var
        SourceHeader: Record "Excel Mapping Header";
        SourceLine: Record "Excel Mapping";
        DestinationHeader: Record "Excel Mapping Header";
        DestinationLine: Record "Excel Mapping";
        fMappingList: Page "Excel Mapping List";
    begin
        TestField("Nr.");
        TestField(Description, '');
        fMappingList.LookupMode(true);
        if fMappingList.RunModal = ACTION::LookupOK then begin
            fMappingList.GetRecord(SourceHeader);
            if not Confirm('Mapping %1 kopieren?', true, SourceHeader."Nr.") then
                exit;
            DestinationHeader := Rec;
            DestinationHeader.TransferFields(SourceHeader, false);
            DestinationHeader."Nr." := Rec."Nr.";
            DestinationHeader.Modify;
            SourceLine.SetRange("Report No.", SourceHeader."Nr.");
            if SourceLine.FindSet then
                repeat
                    DestinationLine.Init;
                    DestinationLine.TransferFields(SourceLine);
                    DestinationLine."Report No." := DestinationHeader."Nr.";
                    DestinationLine.Position := SourceLine.Position;
                    DestinationLine.Insert;
                until SourceLine.Next = 0;
        end;
    end;
}

