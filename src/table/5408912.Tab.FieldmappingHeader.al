table 5408912 "HISFieldmapping Header"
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
    // HAG/kh    Klaus Haslach
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create table ...
    // 001       2015-12-28  HAG/kh              Added Field 199 - "Field No. Schema Extension"
    // 002       2015-08-27  HAG/kh              Added Field 91 - "Hitlist Result Limit"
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
    // 001 2018-07-02  kha               New Field Fileplan Counter
    // 002 2019-05-17  kha               New Field OpenIndexMask

    Caption = 'Fieldmapping Header';
    LookupPageID = "Fieldmapping List";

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
        }
        field(20; "Action Type"; Option)
        {
            Caption = 'Action Type';
            OptionCaption = 'Archive,Query,Documents';
            OptionMembers = Archive,"Query",Category;

            trigger OnValidate()
            begin
                if "Action Type" = "Action Type"::Query then
                    Hide := false;
            end;
        }
        field(30; "Action Object"; Option)
        {
            Caption = 'Action Object';
            OptionCaption = 'Index,Report,Scan,File,Image,Tray,Print Document,Store Incoming,Update Incoming,Show Document,Incoming Documents,Check Document';
            OptionMembers = Index,"Report",Scan,File,Image,Tray,"Print Document","Store Incoming","Update Incoming","Show Document","Incoming Documents","Check Document";
        }
        field(40; Schema; Text[250])
        {
            Caption = 'Schema';
            TableRelation = "ECMBridge Schema" WHERE ("Schema Type" = FIELD ("Schema Type"));
        }
        field(60; "Table ID"; Integer)
        {
            Caption = 'Table ID';
            TableRelation = Object.ID WHERE (Type = CONST (Table));
        }
        field(70; Hide; Boolean)
        {
            Caption = 'Hide';
        }
        field(80; Description; Text[50])
        {
            Caption = 'Description';

            trigger OnLookup()
            begin
                LookUpTranslation;
            end;

            trigger OnValidate()
            begin
                CreateTranslation;
            end;
        }
        field(90; "Table Caption"; Text[249])
        {
            CalcFormula = Lookup (AllObjWithCaption."Object Caption" WHERE ("Object Type" = CONST (Table),
                                                                           "Object ID" = FIELD ("Table ID")));
            Caption = 'Table Caption';
            Editable = false;
            FieldClass = FlowField;
        }
        field(91; "Hitlist Result Limit"; Integer)
        {
            Caption = 'max. No. of documents in hitlist (-1 - no limit)';
            InitValue = -1;
        }
        field(110; "Multiple Archiving"; Option)
        {
            Caption = 'Multiple Archiving';
            OptionCaption = 'Yes,No,Ask';
            OptionMembers = Yes,No,Ask;

            trigger OnValidate()
            begin
                CheckMultipleArchiving;
            end;
        }
        field(130; Revision; Boolean)
        {
            Caption = 'Revision';
        }
        field(180; "Delayed Processing"; Boolean)
        {
            Caption = 'Delayed Processing';
        }
        field(190; Disabled; Boolean)
        {
            Caption = 'Disabled';
        }
        field(191; IsLocked; Boolean)
        {
            Caption = 'Locked';
        }
        field(194; "Changed by"; Text[50])
        {
            Caption = 'Changed by';
            Editable = false;
        }
        field(195; "Changed at"; Date)
        {
            Caption = 'Changed at';
            Editable = false;
        }
        field(196; "Changed on"; Time)
        {
            Caption = 'Changed on';
            Editable = false;
        }
        field(197; "Default Mapping"; Boolean)
        {
            Caption = 'Default Mapping for Table';

            trigger OnValidate()
            begin
                CheckDefaultMapping;
            end;
        }
        field(198; "Add Business Paper"; Boolean)
        {
            Caption = 'Add Business Paper';
        }
        field(199; "Field No. Schema Extension"; Integer)
        {
            Caption = 'Field No. Schema Extension';

            trigger OnLookup()
            begin
                Fields.SetRange(TableNo, "Table ID");
                Fields.SetRange(Type, Fields.Type::Option);
                if PAGE.RunModal(PAGE::Field, Fields) = ACTION::LookupOK then
                    "Field No. Schema Extension" := Fields."No.";
            end;
        }
        field(200; Mask; Text[50])
        {
            Caption = 'Mask';
            TableRelation = IF ("Action Type" = CONST (Archive)) Mask.Name WHERE ("DDC Name" = FIELD (Schema),
                                                                               Type = CONST ('Index'))
            ELSE
            IF ("Action Type" = CONST (Query)) Mask.Name WHERE ("DDC Name" = FIELD (Schema),
                                                                                                                                     Type = CONST ('Query'));
        }
        field(210; "Cursor Export"; Boolean)
        {
            Caption = 'Cursor export';
        }
        field(220; Filename; Text[250])
        {
            Caption = 'Filename';
        }
        field(230; Mode; Integer)
        {
            Caption = 'Mode';
        }
        field(240; "Query Mask"; Text[50])
        {
            Caption = 'QueryMask';
            TableRelation = Mask.Name WHERE ("DDC Name" = FIELD (Schema),
                                             Type = CONST ('Query'));
        }
        field(250; "Use MediaData"; Boolean)
        {
            Caption = 'Save only Query ';
        }
        field(260; "Only Search Data"; Boolean)
        {
            Caption = 'Save only Query ';
        }
        field(270; "Direct Query"; Boolean)
        {
            Caption = 'search Saperion direct';
        }
        field(280; "Delayed Archiving"; Boolean)
        {
            Caption = 'delayed archiving';
        }
        field(290; "Use Macros"; Boolean)
        {
            Caption = 'Use Macros';
        }
        field(300; "Next Mapping No."; Integer)
        {
            Caption = 'next fieldmapping';
            TableRelation = IF ("Action Type" = CONST (Query),
                                "Action Object" = CONST (Index)) "Fieldmapping Header"."Entry No." WHERE ("Action Object" = FILTER ("Show Document" | "Incoming Documents"))
            ELSE
            IF ("Action Object" = FILTER ("Store Incoming" | "Update Incoming")) "Fieldmapping Header"."Entry No." WHERE ("Action Object" = FILTER ("Show Document" | "Incoming Documents"));
        }
        field(310; "Business Paper Code"; Text[30])
        {
        }
        field(320; "ECMBridge Schema"; Text[250])
        {
            TableRelation = "ECMBridge Schema" WHERE ("Schema Type" = CONST (ECMBridge));
        }
        field(330; "PDF Name Template"; Text[250])
        {
            Caption = 'PDF name template';
        }
        field(340; "Fileplan Counter"; Boolean)
        {
            Caption = 'include counter in fileplan';
            InitValue = true;
        }
        field(350; OpenIndexMask; Boolean)
        {
            Caption = 'Open mask on indexing';
            InitValue = true;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        if IsLocked then
            Error(Text50001);
        FldMapLine.SetRange("Entry No.", "Entry No.");
        FldMapLine.DeleteAll;
        FldMapTrans.SetRange("Fieldmapping No.", "Entry No.");
        FldMapTrans.DeleteAll;

        LogChanges;
    end;

    trigger OnModify()
    begin
        if (Schema <> xRec.Schema) or ("Table ID" <> xRec."Table ID") then begin
            FldMapLine.SetRange("Entry No.", "Entry No.");
            if FldMapLine.FindFirst then
                if not Confirm(Text0001, false) then
                    Error(Text0002);
            FldMapLine.DeleteAll;
        end;

        LogChanges;
    end;

    trigger OnRename()
    begin
        FldMapLine.SetRange("Entry No.", xRec."Entry No.");
        if FldMapLine.FindFirst then
            repeat
                FldMapLine2 := FldMapLine;
                FldMapLine2.Rename("Entry No.");
            until FldMapLine.Next = 0;
        FldMapTrans.SetRange("Fieldmapping No.", xRec."Entry No.");
        if FldMapTrans.FindFirst then
            repeat
                FldMapTrans2 := FldMapTrans;
                FldMapTrans2.Rename("Entry No.");
            until FldMapTrans.Next = 0;

        LogChanges;
    end;

    var
        FldMapLine: Record "Fieldmapping Line";
        FldMapLine2: Record "Fieldmapping Line";
        Text0001: Label 'Because of this changes the lines will be deleted.\Continue?';
        Text0002: Label 'Canceled by user.';
        FldMapTrans: Record "Fieldmapping Translation";
        FldMapTrans2: Record "Fieldmapping Translation";
        Text50000: Label '%1/%2/%3';
        Text50001: Label 'Locked Fieldmappings must not be removed';
        Text50002: Label 'Fieldmapping no. %1 is already defined as standard mapping for table no. %2. Do you really want to define the current fieldmapping as standard mapping!';
        Text50003: Label 'For action object report only yes or no are allowed values for multiple archiving.';
        "Fields": Record "Field";

    [Scope('Internal')]
    procedure CreateTranslation()
    var
        ArchivingSetup: Record "ECMBridge Setup";
        FldMapTranslation: Record "Fieldmapping Translation";
    begin
        ArchivingSetup.Get;
        FldMapTranslation.Init;
        FldMapTranslation."Fieldmapping No." := Rec."Entry No.";
        FldMapTranslation."Language Code" := ArchivingSetup."Primary Language";
        FldMapTranslation.Description := Description;
        if not FldMapTranslation.Insert then
            FldMapTranslation.Modify;
    end;

    [Scope('Internal')]
    procedure LookUpTranslation()
    var
        FldMapTranslation: Record "Fieldmapping Translation";
        ArchivingSetup: Record "ECMBridge Setup";
    begin
        ArchivingSetup.Get;
        FldMapTranslation.SetRange("Fieldmapping No.", "Entry No.");
        if ArchivingSetup."Primary Language" <> '' then begin
            FldMapTranslation.SetRange("Language Code", ArchivingSetup."Primary Language");
            if FldMapTranslation.FindFirst then;
        end;

        if PAGE.RunModal(PAGE::"Fieldmapping Translation", FldMapTranslation) = ACTION::LookupOK then
            if FldMapTranslation."Language Code" = ArchivingSetup."Primary Language" then
                Description := FldMapTranslation.Description;
    end;

    [Scope('Internal')]
    procedure LogChanges()
    begin
        "Changed by" := CopyStr(UserId, 1, 50);
        "Changed at" := Today;
        "Changed on" := Time;
        Modify;
    end;

    [Scope('Internal')]
    procedure CheckDefaultMapping()
    var
        FldMapHdrLoc: Record "Fieldmapping Header";
    begin
        if "Default Mapping" then begin
            FldMapHdrLoc.SetRange("Default Mapping", true);
            FldMapHdrLoc.SetRange("Table ID", "Table ID");
            FldMapHdrLoc.SetRange("Action Type", "Action Type");
            FldMapHdrLoc.SetRange("Action Object", "Action Object");
            if FldMapHdrLoc.FindFirst then
                if Confirm(StrSubstNo(Text50002, FldMapHdrLoc."Entry No.", FldMapHdrLoc."Table ID"), false) then begin
                    FldMapHdrLoc."Default Mapping" := false;
                    FldMapHdrLoc.Modify;
                end else begin
                    "Default Mapping" := false;
                    Modify;
                end;
        end;
    end;

    [Scope('Internal')]
    procedure CheckMultipleArchiving()
    begin
        if ("Action Object" = "Action Object"::Report) and ("Schema Type" = "Schema Type"::ECMBridge) then
            if "Multiple Archiving" = "Multiple Archiving"::Ask then
                Error(Text50003);
    end;
}

