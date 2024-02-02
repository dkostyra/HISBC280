table 50017 "HISExcel Mapping Header"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS105  2020-07-01  DAKO                 New Object.

    DrillDownPageID = "HISExcel Mapping List";
    LookupPageID = "HISExcel Mapping List";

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
            //TableRelation = Object.ID WHERE(Type = CONST(Table));
            TableRelation = AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Table));
            //This property is currently not supported
            //TestTableRelation = false;
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                Validate("Key Index", 1);
            end;
        }
        field(4; "Main Table Description"; Text[100])
        {
            CalcFormula = Lookup(AllObjWithCaption."Object Name" WHERE("Object ID" = FIELD("Main Table No.")));
            Caption = 'Main Table Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Main Field No."; Integer)
        {
            Caption = 'Main Field No.';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Main Table No."));
        }
        field(6; "Main Field Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Main Table No."),
                                                        "No." = FIELD("Main Field No.")));
            Caption = 'Main Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Key Index"; Integer)
        {
            Caption = 'Key Index';
            TableRelation = Key."No." WHERE(TableNo = FIELD("Main Table No."));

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
        }
        field(11; "Date Filter"; Text[30])
        {
            Caption = 'Date Filter';

            trigger OnValidate()
            begin
                //AppMgt.MakeDateFilter("Date Filter");
            end;
        }
        field(12; "Date Filter Field No."; Integer)
        {
            Caption = 'Main Filter Field No.';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Main Table No."),
                                               Type = CONST(Date));
        }
        field(13; "Date Filter Field Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Main Table No."),
                                                        "No." = FIELD("Date Filter Field No.")));
            Caption = 'Main Filter Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(20; "Main Field 2 No."; Integer)
        {
            Caption = 'Main Field 2 No.';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Main Table No."));
        }
        field(21; "Main Field 2 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Main Table No."),
                                                        "No." = FIELD("Main Field 2 No.")));
            Caption = 'Main Field 2 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Main Field 3 No."; Integer)
        {
            Caption = 'Main Field 3 No.';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Main Table No."));
        }
        field(23; "Main Field 3 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Main Table No."),
                                                        "No." = FIELD("Main Field 3 No.")));
            Caption = 'Main Field 3 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Main Field 4 No."; Integer)
        {
            Caption = 'Main Field 4 No.';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Main Table No."));
        }
        field(25; "Main Field 4 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Main Table No."),
                                                        "No." = FIELD("Main Field 4 No.")));
            Caption = 'Main Field 4 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(26; "Main Field 5 No."; Integer)
        {
            Caption = 'Main Field 5 No.';
            DataClassification = ToBeClassified;
            TableRelation = Field."No." WHERE(TableNo = FIELD("Main Table No."));
        }
        field(27; "Main Field 5 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Main Table No."),
                                                        "No." = FIELD("Main Field 5 No.")));
            Caption = 'Main Field 5 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "Main Field 6 No."; Integer)
        {
            Caption = 'Main Field 6 No.';
            DataClassification = ToBeClassified;
            TableRelation = Field."No." WHERE(TableNo = FIELD("Main Table No."));
        }
        field(29; "Main Field 6 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Main Table No."),
                                                        "No." = FIELD("Main Field 6 No.")));
            Caption = 'Main Field 6 Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(30; "Parameter Field No."; Integer)
        {
            Caption = 'Parameter Field No.';
            TableRelation = Field."No." WHERE(TableNo = FIELD("Main Table No."));
        }
        field(31; "Parameter Field Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Main Table No."),
                                                        "No." = FIELD("Parameter Field No.")));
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
            DataClassification = ToBeClassified;
            TableRelation = Field."No." WHERE(TableNo = FIELD("Main Table No."));
        }
        field(34; "Main Field 7 Name"; Text[100])
        {
            CalcFormula = Lookup(Field.FieldName WHERE(TableNo = FIELD("Main Table No."),
                                                        "No." = FIELD("Main Field 7 No.")));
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
            TableRelation = AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Table));
        }
        field(45; Company; Text[50])
        {
            DataClassification = ToBeClassified;
            TableRelation = Company.Name;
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
        }
        field(61; "Run Insert Trigger"; Boolean)
        {
            Caption = 'Run Insert Trigger';
        }
        field(62; "Delayed Insert"; Boolean)
        {
            Caption = 'Delayed Insert';
            DataClassification = ToBeClassified;
        }
        field(65; "No Header Info"; Boolean)
        {
            Caption = 'No Header Info';
        }
        field(70; "Pre-Processing Codeunit"; Integer)
        {
            Caption = 'Pre-Processing Codeunit';
            TableRelation = AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Codeunit));
        }
        field(71; "Post-Processing Codeunit"; Integer)
        {
            Caption = 'Post-Processing Codeunit';
            TableRelation = AllObjWithCaption."Object ID";
        }
        field(80; "First Data Row"; Integer)
        {
            Caption = 'First Data Row';
            DataClassification = ToBeClassified;
        }
        field(81; "Import Reference Column No."; Integer)
        {
            Caption = 'Import Reference Column No.';
            DataClassification = ToBeClassified;
        }
        field(82; "Import Sheet Name"; Text[30])
        {
            Caption = 'Import Sheet Name';
            DataClassification = ToBeClassified;
        }
        field(100; "Page ID"; Integer)
        {
            Caption = 'Call from Page ID';
            TableRelation = AllObjWithCaption."Object ID" WHERE("Object Type" = CONST(Page));
        }
    }

    keys
    {
        key(Key1; "Nr.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        EXMap: Record "HISExcel Mapping";
    begin
        EXMap.SetRange("Report No.", "Nr.");
        EXMap.DeleteAll;
    end;
}

