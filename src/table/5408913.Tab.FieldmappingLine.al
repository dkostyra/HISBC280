table 5408913 "HISFieldmapping Line"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Table for ECMBridge
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create table ...
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2018-06-28  kha               New Flag IsFilter
    // 002 2018-07-06  kha               changed Fieldlength from 30 to 50: - 93 "Changed by"

    Caption = 'Fieldmapping Line';

    fields
    {
        field(10; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(15; "Schema Type"; Option)
        {
            OptionCaption = 'ECMBridge Schema,SAPERION DDC';
            OptionMembers = ECMBridge,SAPERION;
            TableRelation = "ECMBridge Schema";
        }
        field(20; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(30; "Table ID"; Integer)
        {
            Caption = 'Table ID';
            TableRelation = Object.ID WHERE (Type = CONST (Table));
        }
        field(40; Schema; Text[250])
        {
            Caption = 'Schema';
            TableRelation = "ECMBridge Schema";
        }
        field(50; "Schema Field No."; Integer)
        {
            Caption = 'Schema Field No.';
            TableRelation = "ECMBridge Schema Field"."No." WHERE ("Schema Name" = FIELD (Schema));
        }
        field(60; "Schema Field Name"; Text[250])
        {
            CalcFormula = Lookup ("ECMBridge Schema Field".Name WHERE ("Schema Name" = FIELD (Schema),
                                                                      "No." = FIELD ("Schema Field No.")));
            Caption = 'Schema Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "NAV Field No."; Integer)
        {
            Caption = 'NAV Field No.';

            trigger OnLookup()
            begin
                Fields.SetRange(TableNo, "Table ID");
                if PAGE.RunModal(PAGE::Field, Fields) = ACTION::LookupOK then
                    "NAV Field No." := Fields."No.";
            end;

            trigger OnValidate()
            begin
                FldMapHead.Get("Entry No.");
                if FldMapHead."Action Object" in [FldMapHead."Action Object"::Index, FldMapHead."Action Object"::Report,
                   FldMapHead."Action Object"::Scan, FldMapHead."Action Object"::File, FldMapHead."Action Object"::Image,
                   FldMapHead."Action Object"::Tray, FldMapHead."Action Object"::"Print Document"]
                  then
                    TestField("Alternative Value", '');
            end;
        }
        field(80; "NAV Field Caption"; Text[80])
        {
            CalcFormula = Lookup (Field."Field Caption" WHERE (TableNo = FIELD ("Table ID"),
                                                              "No." = FIELD ("NAV Field No.")));
            Caption = 'NAV Field Caption';
            Editable = false;
            FieldClass = FlowField;
        }
        field(90; "Alternative Value"; Text[50])
        {
            Caption = 'Alternative Value';
            TableRelation = "Fieldmapping Function" WHERE ("Schema Type" = FIELD ("Schema Type"));
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                FldMapHead.Get("Entry No.");
                if FldMapHead."Action Object" in [FldMapHead."Action Object"::Index, FldMapHead."Action Object"::Report,
                  FldMapHead."Action Object"::Scan, FldMapHead."Action Object"::File, FldMapHead."Action Object"::Image,
                  FldMapHead."Action Object"::Tray, FldMapHead."Action Object"::"Print Document"]
                  then
                    TestField("NAV Field No.", 0);
            end;
        }
        field(91; Editfield; Boolean)
        {
            Caption = 'Editable';
            InitValue = true;
        }
        field(92; Displayfield; Boolean)
        {
            Caption = 'Show';
            InitValue = true;
        }
        field(93; "Changed by"; Text[50])
        {
            Caption = 'Changed by';
        }
        field(94; "Changed at"; Date)
        {
            Caption = 'Changed at';
        }
        field(95; "Changed on"; Time)
        {
            Caption = 'Changed um';
        }
        field(96; IsKeyField; Boolean)
        {
            Caption = 'Key Field';
        }
        field(97; SortDirection; Option)
        {
            Caption = 'SortDirection';
            InitValue = "None";
            OptionCaption = 'none,ascending,descending';
            OptionMembers = "None","Ascending","Descending";
        }
        field(98; SortOrder; Integer)
        {
            Caption = 'Sort order';
            InitValue = 0;
        }
        field(100; Condition; Option)
        {
            OptionCaption = '=,<=,>=,><';
            OptionMembers = "=","<=",">=","><";
        }
        field(110; IsFilterField; Boolean)
        {
            Caption = 'Filter Field';
            InitValue = false;
        }
    }

    keys
    {
        key(Key1; "Entry No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        LogChanges;
    end;

    trigger OnModify()
    begin
        LogChanges;
    end;

    trigger OnRename()
    begin
        LogChanges;
    end;

    var
        FldMapHead: Record "Fieldmapping Header";
        "Fields": Record "Field";

    [Scope('Internal')]
    procedure LogChanges()
    begin
        "Changed by" := CopyStr(UserId, 1, 50);
        "Changed at" := Today;
        "Changed on" := Time;
        Modify;
    end;
}

