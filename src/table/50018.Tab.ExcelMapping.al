table 50018 "HISExcel Mapping"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS105  2020-07-01  DAKO                 New Object.

    Caption = 'Excel Mapping';

    fields
    {
        field(1; "Report No."; Integer)
        {
            Caption = 'Report No.';
            Editable = false;
        }
        field(2; Position; Integer)
        {
            Caption = 'Position';
        }
        field(3; Headline; Text[100])
        {
            Caption = 'Headline';
        }
        //field(4; "Field Type"; Option)
        field(4; "Field Type"; enum HISExcelMappingFieldTypes)
        {
            Caption = 'Field Type';
            // OptionCaption = 'Export,Input,Formula';
            // OptionMembers = Export,Input,Formula;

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
        }
        field(20; Bold; Boolean)
        {
            Caption = 'Bold';
        }
        field(21; Itallic; Boolean)
        {
            Caption = 'Itallic';
        }
        field(22; Underline; Boolean)
        {
            Caption = 'Underline';
        }
        field(25; "Change Sign"; Boolean)
        {
            Caption = 'Inverse Sign';
        }
        field(30; "Add Totals"; Boolean)
        {
            Caption = 'Add Totals';
        }
        field(31; "Hide Column"; Boolean)
        {
            Caption = 'Hide Column';
        }
        field(100; "Source Table No."; Integer)
        {
            Caption = 'Source Table No.';
            // TableRelation = Object.ID WHERE(Type = CONST(Table));
            //This property is currently not supported
            //TestTableRelation = false;
            // ValidateTableRelation = false;

            trigger OnValidate()
            var
                ExHeader: Record "HISExcel Mapping Header";
                lExMap: Record "HISExcel Mapping";
            begin
                ExHeader.Get("Report No.");
                if "Source Table No." = ExHeader."Main Table No." then begin
                    //IF "View Formula" = '' THEN BEGIN
                    if ExHeader."Main Field No." <> 0 then begin
                        ExHeader.CalcFields("Main Field Name", "Main Field 2 Name", "Main Field 3 Name", "Main Field 4 Name");
                        "View Formula" := StrSubstNo('WHERE(%1=CONST(', ExHeader."Main Field Name") + '%1)';
                    end;
                    if ExHeader."Main Field 2 No." <> 0 then
                        "View Formula" := "View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 2 Name") + '%2)';
                    if ExHeader."Main Field 3 No." <> 0 then
                        "View Formula" := "View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 3 Name") + '%3)';
                    if ExHeader."Main Field 4 No." <> 0 then
                        "View Formula" := "View Formula" + StrSubstNo(',%1=CONST(', ExHeader."Main Field 3 Name") + '%4)';
                    "View Formula" := "View Formula" + ')';
                    //END;
                end else begin
                    lExMap.SetRange("Report No.", "Report No.");
                    lExMap.SetRange("Source Table No.", "Source Table No.");
                    lExMap.SetFilter("View Formula", '<>%1', '');
                    lExMap.SetFilter(Position, '<>%1', Position);
                    if lExMap.FindLast then begin
                        "View Formula" := lExMap."View Formula";
                        "Related to Position" := lExMap."Related to Position";
                        "Related to Field No." := lExMap."Related to Field No.";
                        "Related to Field No. 2" := lExMap."Related to Field No. 2";
                        "Related to Field No. 3" := lExMap."Related to Field No. 3";
                        "Related to Field No. 4" := lExMap."Related to Field No. 4";
                        "Related to Field No. 5" := lExMap."Related to Field No. 5";
                    end;
                end;
            end;
        }
        field(101; "Source Table Name"; Text[30])
        {
            CalcFormula = Lookup(AllObjWithCaption."Object Name" WHERE("Object Type" = CONST(Table),
                                                      "Object ID" = FIELD("Source Table No.")));
            Caption = 'Source Table Name';
            Editable = false;
            FieldClass = FlowField;

        }
        field(102; "Source Field No."; Integer)
        {
            Caption = 'Source Field No.';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Source Table No."));

            trigger OnValidate()
            var
                rField: Record "Field";
            begin
                if rField.Get("Source Table No.", "Source Field No.") then
                    Headline := rField."Field Caption";
                if "Field Type" = "Field Type"::Input then begin
                    "Destination Table No." := "Source Table No.";
                    "Destination Field No." := "Source Field No.";
                    Validation := true;
                end;
            end;
        }
        field(103; "Source Field Name"; Text[80])
        {
            CalcFormula = Lookup(Field."Field Caption" WHERE(TableNo = FIELD("Source Table No."),
                                                              "No." = FIELD("Source Field No.")));
            Caption = 'Source Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "Destination Table No."; Integer)
        {
            Caption = 'Destination Table No.';
            TableRelation = AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Table));
            //This property is currently not supported
            //TestTableRelation = false;
            // ValidateTableRelation = false;
        }
        field(105; "Destination Table Name"; Text[30])
        {
            CalcFormula = Lookup(AllObjWithCaption."Object Name" WHERE("Object Type" = CONST(Table), "Object ID" = FIELD("Destination Table No.")));
            Caption = 'Destination Table Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "Destination Field No."; Integer)
        {
            Caption = 'Destination Field No.';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Destination Table No."));
        }
        field(107; "Destination Field Name"; Text[80])
        {
            CalcFormula = Lookup(Field."Field Caption" WHERE(TableNo = FIELD("Destination Table No."),
                                                              "No." = FIELD("Destination Field No.")));
            Caption = 'Destination Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(108; Validation; Boolean)
        {
            Caption = 'Validation';
        }
        field(109; "Detail Total"; Boolean)
        {
            Caption = 'Detail Total';

            trigger OnValidate()
            begin
                if "Detail Total" then
                    TestField("Related to Position");
            end;
        }
        field(110; "View Formula"; Text[250])
        {
            Caption = 'View Formula';
        }
        field(111; "Find first Record"; Boolean)
        {
            Caption = 'Find first Record';
        }
        field(112; "Find last Record"; Boolean)
        {
            Caption = 'Find last Record';
        }
        field(113; "Count"; Boolean)
        {
            Caption = 'Count';
        }
        field(115; "Skip Record when empty"; Boolean)
        {
            Caption = 'Skip Record when empty';
            DataClassification = ToBeClassified;
        }
        field(120; "Import Order"; Integer)
        {
            Caption = 'Import Order';
        }
        //field(130; "Import Deletion"; Option)
        field(130; "Import Deletion"; enum HISExcelMappingDeleteOptions)
        {
            Caption = 'Import Deletion';
            // OptionMembers = No,"Field Value","Record";
        }
        field(140; "Import No. Series Code"; Code[20])
        {
            Caption = 'Import No. Series Code';
            TableRelation = "No. Series".Code;
        }
        field(200; "Related to Position"; Integer)
        {
            Caption = 'Related to Position';

            trigger OnValidate()
            var
                lExMap: Record "HISExcel Mapping";
            begin
                if "Related to Position" = 0 then
                    Indent := 0;
                lExMap.SetRange("Report No.", "Report No.");
                lExMap.SetRange(Position, "Related to Position");
                if lExMap.FindFirst then begin
                    Indent := lExMap.Indent + 1;
                    "Related to Table No." := lExMap."Source Table No.";
                end else begin
                    Indent := 0;
                    "Related to Table No." := 0;
                end;
            end;
        }
        field(201; "Related to Field No."; Integer)
        {
            Caption = 'Related to Field No.';

            trigger OnLookup()
            var
                lFieldNo: Integer;
            begin
                lFieldNo := LookUpRelated;
                if lFieldNo <> 0 then
                    "Related to Field No." := lFieldNo;
            end;
        }
        field(202; "Related to Field No. 2"; Integer)
        {
            Caption = 'Related to Field No. 2';

            trigger OnLookup()
            var
                lFieldNo: Integer;
            begin
                lFieldNo := LookUpRelated;
                if lFieldNo <> 0 then
                    "Related to Field No. 2" := lFieldNo;
            end;
        }
        field(203; "Related to Field No. 3"; Integer)
        {
            Caption = 'Related to Field No. 3';

            trigger OnLookup()
            var
                lFieldNo: Integer;
            begin
                lFieldNo := LookUpRelated;
                if lFieldNo <> 0 then
                    "Related to Field No. 3" := lFieldNo;
            end;
        }
        field(204; "Related to Field No. 4"; Integer)
        {
            Caption = 'Related to Field No. 4';

            trigger OnLookup()
            var
                lFieldNo: Integer;
            begin
                lFieldNo := LookUpRelated;
                if lFieldNo <> 0 then
                    "Related to Field No. 4" := lFieldNo;
            end;
        }
        field(205; "Related to Field No. 5"; Integer)
        {
            Caption = 'Related to Field No. 5';

            trigger OnLookup()
            var
                lFieldNo: Integer;
            begin
                lFieldNo := LookUpRelated;
                if lFieldNo <> 0 then
                    "Related to Field No. 5" := lFieldNo;
            end;
        }
        field(206; "Related to Field No. 6"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(207; "Related to Field No. 7"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(211; "Related Field Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Related to Table No."),
                                                        "No." = FIELD("Related to Field No.")));
            Caption = 'Main Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(212; "Related Field 2 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Related to Table No."),
                                                        "No." = FIELD("Related to Field No. 2")));
            Caption = 'Main Field 2 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(213; "Related Field 3 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Related to Table No."),
                                                        "No." = FIELD("Related to Field No. 3")));
            Caption = 'Main Field 3 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(214; "Related Field 4 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Related to Table No."),
                                                        "No." = FIELD("Related to Field No. 4")));
            Caption = 'Main Field 4 Name';
            FieldClass = FlowField;
        }
        field(215; "Related Field 5 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Related to Table No."),
                                                        "No." = FIELD("Related to Field No. 5")));
            Caption = 'Main Field 5 Name';
            FieldClass = FlowField;
        }
        field(216; "Related Field 6 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Related to Table No."),
                                                        "No." = FIELD("Related to Field No. 6")));
            Caption = 'Main Field 6 Name';
            FieldClass = FlowField;
        }
        field(217; "Related Field 7 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Related to Table No."),
                                                        "No." = FIELD("Related to Field No. 7")));
            Caption = 'Main Field 7 Name';
            FieldClass = FlowField;
        }
        field(220; "Related to Table No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(300; Indent; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Report No.", Position)
        {
            Clustered = true;
        }
        key(Key2; "Import Order")
        {
        }
    }

    fieldgroups
    {
    }

    local procedure LookUpRelated(): Integer
    var
        lExMap: Record "HISExcel Mapping";
        lRecRef: RecordRef;
        lFieldRef: FieldRef;
        VarRecRef: Variant;
        rField: Record "Field";
        lFieldPage: Page "Fields Lookup";
    begin
        if "Related to Position" <> 0 then begin
            lExMap.Get("Report No.", "Related to Position");
            if lExMap."Source Table No." <> 0 then begin
                rField.SetRange(TableNo, lExMap."Source Table No.");
                lFieldPage.LookupMode(true);
                lFieldPage.SetTableView(rField);
                if lFieldPage.RunModal = ACTION::LookupOK then begin
                    lFieldPage.GetRecord(rField);
                    exit(rField."No.")
                end else
                    exit(0);
            end;
        end;
    end;
}

