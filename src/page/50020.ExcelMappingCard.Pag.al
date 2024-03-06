#pragma implicitwith disable
page 50020 "HISExcel Mapping Card"
{
    ApplicationArea = All;
    Caption = 'Excel Mapping Card';
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS105  2020-07-01  DAKO                 New Object.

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
                        ExMap: Record "HISExcel Mapping";
                        RecRef: RecordRef;
                        FieldRef: FieldRef;
                        j: Integer;
                        KeyIndex: Integer;
                        KeyRef: KeyRef;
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
                                ViewFormula := StrSubstNo('WHERE(%1=CONST(', FieldRef.Name) + '%1)';
                            end;
                            if j = 2 then begin
                                Rec."Main Field 2 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%2)';
                            end;
                            if j = 3 then begin
                                Rec."Main Field 3 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%3)';
                            end;
                            if j = 4 then begin
                                Rec."Main Field 4 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%4)';
                            end;
                            if j = 5 then begin
                                Rec."Main Field 5 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%5)';
                            end;
                            if j = 6 then begin
                                Rec."Main Field 6 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%6)';
                            end;
                            if j = 7 then begin
                                Rec."Main Field 7 No." := FieldRef.Number;
                                ViewFormula := ViewFormula + StrSubstNo(',%1=CONST(', FieldRef.Name) + '%7)';
                            end;

                        end;
                        ViewFormula := ViewFormula + ')';
                        for j := 1 to KeyRef.FieldCount do begin
                            Clear(FieldRef);
                            FieldRef := KeyRef.FieldIndex(j);
                            ExMap.Init();
                            ExMap."Report No." := Rec."Nr.";
                            ExMap.Position := j;
                            ExMap.Validate("Source Table No.", Rec."Main Table No.");
                            ExMap."View Formula" := ViewFormula;
                            ExMap.Validate("Source Field No.", FieldRef.Number);
                            ExMap.Insert(true);

                            // if j = 1 then begin
                            //     ExMap.Init();
                            //     ExMap."Report No." := Rec."Nr.";
                            //     ExMap.Position := j;
                            //     ExMap.Validate("Source Table No.", Rec."Main Table No.");
                            //     ExMap."View Formula" := ViewFormula;
                            //     ExMap.Validate("Source Field No.", FieldRef.Number);
                            //     ExMap.Insert(true);
                            // end;
                            // if j = 2 then begin
                            //     ExMap.Init();
                            //     ExMap."Report No." := Rec."Nr.";
                            //     ExMap.Position := j;
                            //     ExMap.Validate("Source Table No.", Rec."Main Table No.");
                            //     ExMap."View Formula" := ViewFormula;
                            //     ExMap.Validate("Source Field No.", FieldRef.Number);
                            //     ExMap.Insert(true);
                            // end;
                            // if j = 3 then begin
                            //     ExMap.Init();
                            //     ExMap."Report No." := Rec."Nr.";
                            //     ExMap.Position := j;
                            //     ExMap.Validate("Source Table No.", Rec."Main Table No.");
                            //     ExMap."View Formula" := ViewFormula;
                            //     ExMap.Validate("Source Field No.", FieldRef.Number);
                            //     ExMap.Insert(true);
                            // end;
                            // if j = 4 then begin
                            //     ExMap.Init();
                            //     ExMap."Report No." := Rec."Nr.";
                            //     ExMap.Position := j;
                            //     ExMap.Validate("Source Table No.", Rec."Main Table No.");
                            //     ExMap."View Formula" := ViewFormula;
                            //     ExMap.Validate("Source Field No.", FieldRef.Number);
                            //     ExMap.Insert(true);
                            // end;

                        end;
                        //CurrPage.Update();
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
                    DrillDownPageId = "Fields Lookup";
                    Lookup = true;
                    LookupPageId = "Fields Lookup";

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

                    trigger OnValidate()
                    begin
                        ValidateViewFormula();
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
                field(Company; Rec.Company) { }
            }
            group(HISImport)
            {
                field("Import Only"; Rec."Import Only") { }
                field("Run Insert Trigger"; Rec."Run Insert Trigger") { }
                field("Delayed Insert"; Rec."Delayed Insert") { }
                field("First Data Row"; Rec."First Data Row") { }
                field("No Header Info"; Rec."No Header Info") { }
                field("Import Reference Column No."; Rec."Import Reference Column No.") { }
                field("Import Sheet Name"; Rec."Import Sheet Name") { }
            }
            group("Main Fields")
            {
                Caption = 'Haupttabelle Bezugsfelder';
                field("Main Field No."; Rec."Main Field No.")
                {
                    DrillDownPageId = "Fields Lookup";
                    Lookup = true;
                    LookupPageId = "Fields Lookup";
                    ToolTip = '%1 for Line View Filter';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Main Field 2 No."; Rec."Main Field 2 No.")
                {
                    DrillDownPageId = "Fields Lookup";
                    Lookup = true;
                    LookupPageId = "Fields Lookup";
                    ToolTip = '%2 for Line View Filter';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Main Field 3 No."; Rec."Main Field 3 No.")
                {
                    DrillDownPageId = "Fields Lookup";
                    Lookup = true;
                    LookupPageId = "Fields Lookup";
                    ToolTip = '%3 for Line View Filter';

                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
                field("Main Field 4 No."; Rec."Main Field 4 No.")
                {
                    DrillDownPageId = "Fields Lookup";
                    LookupPageId = "Fields Lookup";
                    ToolTip = '%4 for Line View Filter';
                }
                field("Main Field 5 No."; Rec."Main Field 5 No.") { }
                field("Main Field 6 No."; Rec."Main Field 6 No.") { }
                field("Main Field 7 No."; Rec."Main Field 7 No.") { }
                field("Date Filter Field No."; Rec."Date Filter Field No.")
                {
                    DrillDownPageId = "Fields Lookup";
                    Lookup = true;
                    LookupPageId = "Fields Lookup";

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
        area(Creation)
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
                    rp50053: Report HISX2Excel;
                begin
                    Rec.CalcFields("Parameter Field Name");
                    rp50053.SetMainTable(Rec."Main Table No.", Rec."Main Field No.", Rec."Nr.", false, Rec."Parameter Field Value", Rec."Parameter Field Name");
                    rp50053.RunModal();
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
                    Rec.Status := Rec.Status::Released;
                    Rec.Modify();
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
                    Rec.Status := Rec.Status::Open;
                    Rec.Modify();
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
                    rp50053: Report HISX2Excel;
                begin
                    Rec.CalcFields("Parameter Field Name");
                    rp50053.SetMainTable(Rec."Main Table No.", Rec."Main Field No.", Rec."Nr.", true, Rec."Parameter Field Value", Rec."Parameter Field Name");
                    rp50053.RunModal();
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
                        irObject: Record AllObjWithCaption;
                        //irTable: Record "Table Information";
                        irFields: Record "Field";
                        ExMap: Record "HISExcel Mapping";
                        ExMap2: Record "HISExcel Mapping";
                        pos: Integer;
                    begin
                        if Rec."Main Table No." <> 0 then begin
                            ExMap.SetRange("Report No.", Rec."Nr.");
                            if ExMap.FindLast() then
                                pos := ExMap.Position
                            else
                                pos := 0;
                            irObject.SetRange("Object Type", irObject."Object Type"::Table);
                            irObject.SetRange("Object ID", Rec."Main Table No.");
                            if irObject.FindFirst() then begin
                                irFields.SetRange(TableNo, irObject."Object ID");
                                irFields.SetRange(Class, irFields.Class::Normal);
                                if irFields.FindSet() then
                                    repeat
                                        ExMap2.Reset();
                                        ExMap2.SetRange("Report No.", Rec."Nr.");
                                        ExMap2.SetRange("Source Table No.", irObject."Object ID");
                                        ExMap2.SetRange("Source Field No.", irFields."No.");
                                        if not ExMap2.FindFirst() then begin
                                            pos += 1;
                                            ExMap.Init();
                                            ExMap."Report No." := Rec."Nr.";
                                            ExMap.Position := pos;
                                            if Rec."Import Only" then
                                                ExMap."Field Type" := ExMap."Field Type"::Input;
                                            ExMap.Validate("Source Table No.", irObject."Object ID");
                                            ExMap.Validate("Source Field No.", irFields."No.");
                                            ExMap.Insert();
                                        end;
                                    until irFields.Next() = 0;
                            end;
                        end;
                    end;
                }
                action("Export Mapping")
                {
                    Caption = 'Mapping Exportieren';

                    trigger OnAction()
                    var
                        irExMapHeader: Record "HISExcel Mapping Header";
                        xmlMapImEx: XmlPort "Excel Mapping Definition ImEx";
                    begin
                        irExMapHeader.SetRange("Nr.", Rec."Nr.");
                        xmlMapImEx.SetTableView(irExMapHeader);
                        xmlMapImEx.Run();
                    end;
                }
                action("Import Mapping")
                {
                    Caption = 'Mapping Importieren';

                    trigger OnAction()
                    var
                        xmlMapImEx: XmlPort "Excel Mapping Definition ImEx";
                    begin
                        xmlMapImEx.Run();
                    end;
                }
                action("Copy Mapping")
                {
                    Caption = 'Mapping kopieren';

                    trigger OnAction()
                    begin
                        CopyMapping();
                    end;
                }
            }
        }
    }

    trigger OnModifyRecord(): Boolean
    begin
        if (Rec.Status = Rec.Status::Released) and (xRec.Status = xRec.Status::Released) then
            Error(Errtext001);
    end;

    var
        Errtext001: Label 'It is not possible to edit released documents';

    local procedure ValidateViewFormula()
    begin

        if Rec."Main Table No." <> 0 then begin
            if Rec."View Formula" <> '' then
                if not Confirm('Update View Formula ?', true) then
                    exit;
            Rec."View Formula" := '';

            if Rec."Parameter Field No." <> 0 then begin
                Rec.CalcFields("Parameter Field Name");
                Rec."View Formula" := StrSubstNo('WHERE(%1=CONST(', Rec."Parameter Field Name") + '%1)';
            end;
            if Rec."Date Filter Field No." <> 0 then begin
                Rec.CalcFields("Date Filter Field Name");
                if Rec."View Formula" = '' then
                    Rec."View Formula" := StrSubstNo('WHERE(%1=FILTER(', Rec."Date Filter Field Name") + '%6)'
                else
                    Rec."View Formula" := Rec."View Formula" + StrSubstNo(',%1=FILTER(', Rec."Date Filter Field Name") + '%6)';
            end;
            if Rec."View Formula" <> '' then
                Rec."View Formula" := Rec."View Formula" + ')';
        end;
    end;

    local procedure CopyMapping()
    var
        DestinationLine: Record "HISExcel Mapping";
        SourceLine: Record "HISExcel Mapping";
        DestinationHeader: Record "HISExcel Mapping Header";
        SourceHeader: Record "HISExcel Mapping Header";
        fMappingList: Page "HISExcel Mapping List";
    begin
        Rec.TestField("Nr.");
        Rec.TestField(Description, '');
        fMappingList.LookupMode(true);
        if fMappingList.RunModal() = Action::LookupOK then begin
            fMappingList.GetRecord(SourceHeader);
            if not Confirm('Mapping %1 kopieren?', true, SourceHeader."Nr.") then
                exit;
            DestinationHeader := Rec;
            DestinationHeader.TransferFields(SourceHeader, false);
            DestinationHeader."Nr." := Rec."Nr.";
            DestinationHeader.Modify();
            SourceLine.SetRange("Report No.", SourceHeader."Nr.");
            if SourceLine.FindSet() then
                repeat
                    DestinationLine.Init();
                    DestinationLine.TransferFields(SourceLine);
                    DestinationLine."Report No." := DestinationHeader."Nr.";
                    DestinationLine.Position := SourceLine.Position;
                    DestinationLine.Insert();
                until SourceLine.Next() = 0;
        end;
    end;
}

#pragma implicitwith restore
