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
            ToolTip = 'View Formula is only used for Export. Use for example "WHERE(field name=CONST(%1))". Placeholders: %1=Parameter Value, %6=Date Filter Value, %7=Period Filter Value';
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
            Caption = 'CSV Import';
            ToolTip = 'Set to true when you want to import or export CSV Files instad of Excel Files. No Sheet functionality.';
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
        field(100; "Page ID"; Integer)
        {
            Caption = 'Call from Page ID';
            TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Page));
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

    internal procedure RunExcelDefinition(PageToExportID: Integer)
    var
        ExcelMappingList: Page "HISExcel Mapping List";
        ErrNoMappingFoundLabel: Label 'No Excel Import/Export Definition found for page %1.';
    begin
        Rec.FilterGroup(2);
        Rec.SetRange("Page ID", PageToExportID);
        Rec.SetRange(Status, Rec.Status::Released);
        Rec.FilterGroup(0);
        if not Rec.FindFirst() then
            Error(ErrNoMappingFoundLabel, PageToExportID);

        ExcelMappingList.SetTableView(Rec);
        ExcelMappingList.RunModal();
    end;
}
