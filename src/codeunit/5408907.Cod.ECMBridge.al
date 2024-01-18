codeunit 5408907 HISECMBridge
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Codeunit to manage ECMBridge (Windows-) clientside functionality
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/sr    Stefan Reck
    // HAG/kh    Klaus Haslach
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2012-12-17  HAG/sr              Create codeunit to manage ECMBridge Addin
    // 001       2014-04-08  HAG/kh              Set Server URL in SendCompany
    // 002       2015-01-28  HAG/kh              GetDocType replace Hardcoded Translate with Table 5408926 ECMBridge DocType Translation
    // 003       2015-03-03  HAG/kh              SendCompany: NAV Authentication
    // 004       2015-05-08  HAG/kh              SetIndexFields: CreationDate, CreationTime and User added
    // 005       2015-05-21  HAG/kh              SetIndexFields: Use Companyname from ECMBridge Setup
    // 006       2015-06-10  HAG/kh              PerformMapping: ignore missing Description in Fieldmapping Record
    // 007       2015-06-19  HAG/kh              InitECMBridge: return the correct result value
    // 008       2015-08-10  HAG/kh              PerformDefaultMapping: Filter added
    //                                           PerformDefaultMappingAktenplan: Filter added
    //                                           PerformMappingAktenplan: Filter added
    // 009       2015-08-27  HAG/kh              StartArchiveOrQuery: Property HitlistResultLimit added
    // 010       2015-09-18  HAG/kh              StartArchiveOrQuery: Remove value Formatting for correct locale handling
    // 011       2015-09-30  HAG/kh              StartArchiveOrQuery: add field, even if value is empty
    // 012       2015-10-08  HAG/kh              functions GetCompanyName and CheckFieldmappingExsistForPage added
    // 013       2015-10-20  HAG/kh              Implementing SAPERION DIrect Access
    // 014       2015-11-17  HAG/kh              correct language settings
    // 015       2015-11-21  HAG/kh              SetIndexFields: ServerUrl added
    // 016       2016-02-09  HAG/kh              extend parameters and functionality of function SetIndexFields
    //                                           ==> new function SetIndexFieldsExt
    // 017       2016-02-16  HAG/kh              Function ViewDocument added
    // 018       2016-02-16  HAG/kh              all Mapping functions: add property "AllowDocumentsOnlyAtLeaveLevel"
    // 019       2016-05-25  HAG/kh              new function NormalizeDate
    //                                           SetIndexFieldsExt: normalize Date Fields
    // 020       2016-06-30  HAG/kh              StartSaperion: no trim for numeric datatypes
    // 021       2016-07-21  HAG/kh              Implementation of EcmBridgeSetup.DatabaseCode
    // 022       2016-07-26  HAG/kh              Optimized handling of Fieldmapping Lines when reload ECMBridge Schema Configuration
    // 023       2016-07-28  HAG/kh              SetIndexFieldsExt: Normalize Number Fields
    // 024       2016-08-04  HAG/kh              SetIndexFieldsExt: Template für PDF Namensgebung
    // 025       2016-10-05  HAG/kh              NormalizeDate: Prüfung auf leeres Datumsfeld
    // 026       2016-10-06  HAG/kh              use client sessions
    // 027       2017-03-16  KVS/kh              supress writeHistory on reports
    // 028       2017-04-05  KVS/kh              ArchiveFile added
    // 029       2017-05-12  KVS/kh              use empty return value of AlternativeValue
    // 030       2017-06-22  KVS/mf              PerformDefaultMappingBericht, ArchiveReport: new functions
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECMBRIDGE
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // mfe Michael Feise
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2017-08-09  mfe               New Functions "CheckNUpdateBarocdeDoc", "SetValuetoArray"
    // 002 2017-09-04  kha               use internal document processing alternative to PrintPortal
    // 003 2017-09-20  kha               neue Funktion PerformMappingActionObject
    // 004 2018-06-08  kha               Auflösung von Optionsfedlwerten in StartArchiveOrQuery
    // 005 2018-06-19  kha               remove empty date fields in SetIndexFieldsExt
    // 006 2018-06-28  kha               new function GetDefaultFieldMapNo
    //                                   GetDynamicFilter: Use Fieldmapping
    // 007 2018-08-29  kha               SendCompany: InstanceId check added
    // 008 2019-06-04  kha               new function: ArchiveReportFromStream
    // 009 2019-06-19  kha               add Multi Value to Schema Field
    // 010 2019-12-06  kha               add Security when connecting
    // 011 2019-12-13  kha               alternative logon with windows user
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-09  stw                 add Simple NAV Authentication
    // 002 2023-03-10  mfe                 For global search, set DocumentFilter to documentdate=WORKDATE, if DocumentFilter is ""


    trigger OnRun()
    begin
        InitECMBridge;
        InitDirectAccess;
    end;

    var
        Text0001: Label 'Keine Zuordnung für Tabelle %1 gefunden.';
        Text0002: Label 'Archivierung ist nicht aktiv oder ECMBridge Direct Access nicht installiert.';
        Text0004: Label 'Field %1 in table %2 is not present.';
        Text0005: Label 'Dateiauswahl';
        Text0006: Label 'Databases';
        Text0007: Label 'Fields';
        Text0008: Label 'Masken';
        Text0009: Label 'This action deletes the existing\setup. Continue anyway?';
        Window: Dialog;
        [RunOnClient]
        ECMBridgeParamBuilder: DotNet ParameterBuilder;
        [RunOnClient]
        ECMBridgeConfig: DotNet Configuration;
        Text0010: Label 'Dieser Vorgang wurde bereits archiviert. Fortfahren?';
        Text0011: Label 'Doppelarchivierung abgebrochen durch Benutzer';
        Text0012: Label 'Doppelarchivierung abgebrochen';
        Text0013: Label 'Bilddatei';
        Text0014: Label 'Korbdokument';
        Text0015: Label 'Diese Feldzuordnung ist inaktiv.';
        Text0016: Label 'Aktion nicht unterstützt.';
        Text0017: Label 'Es wurde keine Datei ausgewählt! Archivierung abgebrochen';
        Text0022: Label 'No Default - Mapping for this table available! Please define a Default - Mapping.';
        [RunOnClient]
        ECMBridgeQuery: DotNet Query;
        ECMBridgeSetup: Record "ECMBridge Setup";
        Text0024: Label 'Error while retrieving ECMBridge configuration';
        Text0030: Label 'No matching documents found';
        [RunOnClient]
        Saperion: DotNet EcmBridgeSaperion;
        SqlCond: Text[1024];
        RUID: Text[1024];
        Print: Codeunit "ECMBridge Print";
        Text0031: Label 'ECMBridge license not valid';
        DFEntry: array[5, 1024] of Text[1024];
        Text0032: Label 'Es konnten keine passenden Dokumente gefunden werden';
        Text0033: Label 'Es konnten nicht alle Fieldmappings angepasst werden.\Bitte prüfen Sie die nachfolgend aufgeführten Mappings:\%1';
        SessionManager: Codeunit "ECMBridge Session Management";
        ClientSession: Text;
        Text0044: Label 'Archiving is deactivated!\Please check ECMBridge Setup';

    [Scope('Internal')]
    procedure ArchivingActive(): Boolean
    begin
        if not ECMBridgeSetup.Get then
            exit(false);
        exit(ECMBridgeSetup."Archiving Active");
    end;

    local procedure BuildSchemaList()
    var
        ECMBridgeDefLoc: Record "ECMBridge Schema";
        [RunOnClient]
        SchemaArrayLoc: DotNet Array;
        iLoc: Integer;
        LengthLoc: Integer;
    begin
        //013.HAG/kh start
        ECMBridgeDefLoc.SetRange("Schema Type", ECMBridgeDefLoc."Schema Type"::ECMBridge);
        //013.HAG/kh end
        ECMBridgeDefLoc.DeleteAll;
        Window.Update(1, Text0006);
        //026.HAG/kh start
        //ECMBridgeConfig := ECMBridgeConfig.Configuration;
        //026.HAG/kh end
        SchemaArrayLoc := ECMBridgeConfig.Categories;
        LengthLoc := SchemaArrayLoc.Length - 1;

        for iLoc := 0 to LengthLoc do begin
            Window.Update(2, Round(iLoc / (SchemaArrayLoc.Length - 1) * 10000, 1));
            ECMBridgeDefLoc.Init;
            //013.HAG/kh start
            ECMBridgeDefLoc."Schema Type" := ECMBridgeDefLoc."Schema Type"::ECMBridge;
            //013.HAG/kh end
            ECMBridgeDefLoc.Name := SchemaArrayLoc.GetValue(iLoc);
            if not ECMBridgeDefLoc.Insert then
                ECMBridgeDefLoc.Modify;
        end;
    end;

    local procedure BuildFieldList()
    var
        ECMBridgeDefLoc: Record "ECMBridge Schema";
        ECMBridgeFieldLoc: Record "ECMBridge Schema Field";
        iLoc: Integer;
        [RunOnClient]
        FieldArrayLoc: DotNet Array;
        [RunOnClient]
        FieldDescLoc: DotNet FieldDescription;
        FieldTempLoc: Record "ECMBridge Schema Field" temporary;
        MustRelocateFieldNos: Boolean;
        FMHeaderLoc: Record "Fieldmapping Header";
        FMLineLoc: Record "Fieldmapping Line";
        FMtoCheck: Text;
    begin
        //022 start
        //013.HAG/kh start
        //ECMBridgeFieldLoc.SETRANGE("Schema Type", ECMBridgeDefLoc."Schema Type"::ECMBridge);
        //013.HAG/kh end
        //ECMBridgeFieldLoc.DELETEALL;
        //022 end
        ECMBridgeDefLoc.SetRange("Schema Type", ECMBridgeDefLoc."Schema Type"::ECMBridge);
        if ECMBridgeDefLoc.FindSet then
            repeat
                Window.Update(1, Text0007 + ':' + ECMBridgeDefLoc.Name);
                //022 start
                Clear(FieldTempLoc);
                FieldTempLoc.DeleteAll;
                Clear(ECMBridgeFieldLoc);
                ECMBridgeFieldLoc.SetRange("Schema Type", ECMBridgeDefLoc."Schema Type"::ECMBridge);
                ECMBridgeFieldLoc.SetRange("Schema Name", ECMBridgeDefLoc.Name);
                if ECMBridgeFieldLoc.FindSet then begin
                    repeat
                        FieldTempLoc.Init;
                        FieldTempLoc."No." := ECMBridgeFieldLoc."No.";
                        FieldTempLoc.Name := ECMBridgeFieldLoc.Name;
                        FieldTempLoc.Length := 0; // use length for new Fieldno.
                                                  // Start 009 KVS/kh
                        FieldTempLoc."Multi Value" := ECMBridgeFieldLoc."Multi Value";
                        // Stop 009 KVS/kh
                        FieldTempLoc.Insert;
                    until ECMBridgeFieldLoc.Next = 0;
                    ECMBridgeFieldLoc.DeleteAll;
                end;
                MustRelocateFieldNos := false;
                //022 end
                FieldArrayLoc := ECMBridgeConfig.Fields(ECMBridgeDefLoc.Name);
                for iLoc := 0 to (FieldArrayLoc.Length - 1) do begin
                    Window.Update(2, Round(iLoc / (FieldArrayLoc.Length - 1) * 10000, 1));
                    FieldDescLoc := FieldDescLoc.FieldDescription;
                    FieldDescLoc := FieldArrayLoc.GetValue(iLoc);
                    ECMBridgeFieldLoc.Init;
                    ECMBridgeFieldLoc."Schema Name" := ECMBridgeDefLoc.Name;
                    ECMBridgeFieldLoc."No." := iLoc + 1;
                    ECMBridgeFieldLoc.Name := FieldDescLoc.Name;
                    ECMBridgeFieldLoc.Type := FieldDescLoc.DataType;
                    ECMBridgeFieldLoc.Length := FieldDescLoc.MaxLength;
                    // Start 009 KVS/kh
                    ECMBridgeFieldLoc."Multi Value" := FieldDescLoc.MultiValue;
                    // Stop 009 KVS/kh
                    if not ECMBridgeFieldLoc.Insert then
                        ECMBridgeFieldLoc.Modify;
                    //022 start
                    // attach new Fieldno to temp
                    Clear(FieldTempLoc);
                    FieldTempLoc.Init;
                    FieldTempLoc.SetRange(Name, ECMBridgeFieldLoc.Name);
                    if FieldTempLoc.FindFirst then begin
                        FieldTempLoc.Length := ECMBridgeFieldLoc."No.";
                        FieldTempLoc.Modify;
                        if FieldTempLoc."No." <> FieldTempLoc.Length then
                            MustRelocateFieldNos := true;
                    end;
                    if not MustRelocateFieldNos then begin
                        Clear(FieldTempLoc);
                        FieldTempLoc.SetRange(Length, 0);
                        if FieldTempLoc.FindFirst then
                            MustRelocateFieldNos := true;
                    end;

                    //022 end
                end;
                //022 start
                // update all fieldmapping lines for current schema
                if MustRelocateFieldNos then begin
                    FMHeaderLoc.Init;
                    FMHeaderLoc.SetRange("Schema Type", ECMBridgeDefLoc."Schema Type"::ECMBridge);
                    FMHeaderLoc.SetRange(Schema, ECMBridgeDefLoc.Name);
                    if FMHeaderLoc.FindSet then
                        repeat
                            FMLineLoc.Init;
                            FMLineLoc.SetRange("Schema Type", ECMBridgeDefLoc."Schema Type"::ECMBridge);
                            FMLineLoc.SetRange("Entry No.", FMHeaderLoc."Entry No.");
                            if FMLineLoc.FindSet then
                                repeat
                                    Clear(FieldTempLoc);
                                    FieldTempLoc.Init;
                                    FieldTempLoc.SetRange("No.", FMLineLoc."Schema Field No.");
                                    if FieldTempLoc.FindFirst then begin
                                        if FieldTempLoc.Length = 0 then
                                            FMtoCheck += Format(FMHeaderLoc."Entry No.") + ' - '
                                        else begin
                                            if FieldTempLoc."No." <> FieldTempLoc.Length then begin
                                                FMLineLoc."Schema Field No." := FieldTempLoc.Length;
                                                FMLineLoc.CalcFields("Schema Field Name");
                                                FMLineLoc.Modify;
                                            end;
                                        end;
                                    end;
                                until FMLineLoc.Next = 0;
                        until FMHeaderLoc.Next = 0;
                end;
                //022 end
            until ECMBridgeDefLoc.Next = 0;
        //022 start
        if FMtoCheck <> '' then
            Message(Text0033, FMtoCheck);
        //022 end
    end;

    [Scope('Internal')]
    procedure GetDocType(RecRefPar: RecordRef; SchemaPar: Text[250]; TableIDPar: Integer; DocTypeFieldNoPar: Integer) DocType: Text[250]
    var
        FirstStrLoc: Text[80];
        DocTypeGerLoc: Text[250];
        FldRefLoc: FieldRef;
        OptionNoLoc: Integer;
        DocTypeTranslationLoc: Record "DocType Translation";
    begin
        //002.HAG/kh start
        //FldRefLoc := RecRefPar.FIELD(1);
        //OptionNoLoc := FldRefLoc.VALUE;
        //002.HAG/kh end

        FirstStrLoc := CopyStr(SchemaPar, StrPos(SchemaPar, '/') + 1);
        //002.HAG/kh start
        if (DocTypeFieldNoPar = 0) or (StrPos(FirstStrLoc, '/') > 0) then
            DocType := SchemaPar
        else begin
            FldRefLoc := RecRefPar.Field(DocTypeFieldNoPar);
            OptionNoLoc := FldRefLoc.Value;
            DocTypeTranslationLoc.Init;
            DocTypeTranslationLoc.SetRange("Table ID", TableIDPar);
            DocTypeTranslationLoc.SetRange("Document Type", OptionNoLoc);
            if DocTypeTranslationLoc.FindFirst then
                DocTypeGerLoc := DocTypeTranslationLoc."Schema Extension";

            /*
            //CASE FORMAT(RecRefPar.FIELD(1)) OF
            CASE OptionNoLoc OF
              //'Quote':
              0:
                IF TableIDPar = DATABASE::"Sales Header" THEN
                  DocTypeGerLoc := 'Angebot'
                ELSE
                  DocTypeGerLoc := 'Anfrage';
              //'Order':
              1:
                IF TableIDPar = DATABASE::"Sales Header" THEN
                  DocTypeGerLoc := 'Auftrag'
                ELSE
                  DocTypeGerLoc := 'Bestellung';
              //'Invoice':
              2:
                DocTypeGerLoc := 'Rechnung';
              //'Credit Memo':
              3:
                DocTypeGerLoc := 'Gutschrift';
              //'Blanket Order':
              4:
                IF TableIDPar = DATABASE::"Sales Header" THEN
                  DocTypeGerLoc := 'Rahmenauftrag'
                ELSE
                  DocTypeGerLoc := 'Rahmenbestellung';
              //'Return Order':
              5:
                DocTypeGerLoc := 'Reklamation';
              ELSE
                DocTypeGerLoc := FORMAT(RecRefPar.FIELD(1));
            END;
            */
            //002.HAG/kh end
            DocType := SchemaPar + '/' + DocTypeGerLoc;
        end;

        exit(DocType);

    end;

    [Scope('Internal')]
    procedure GetECMSetup()
    begin
        InitECMBridge;
        //026.HAG/kh start
        //ECMBridgeConfig := ECMBridgeConfig.Configuration;
        ECMBridgeConfig := ECMBridgeConfig.Configuration(ClientSession);
        //026.HAG/kh end
        if ECMBridgeConfig.IsConnected then begin
            if not Confirm(Text0009, true) then
                exit;
            Window.Open('#1###################################\' + '@2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
            BuildSchemaList;
            BuildFieldList;

            Window.Close;
        end else
            Error(Text0024);
    end;

    [Scope('Internal')]
    procedure GetTableID("Table Name": Text[250]): Integer
    var
        "Object": Record "Object";
    begin
        Object.SetRange(Type, Object.Type::Table);
        Object.SetRange("Company Name", CompanyName);
        Object.SetRange(Name, "Table Name");

        if Object.FindFirst then
            exit(Object.ID)
        else begin
            Object.SetRange("Company Name");
            if Object.FindFirst then
                exit(Object.ID)
            else
                exit(0);
        end;
    end;

    [Scope('Internal')]
    procedure GetTableName(TableID: Integer) TableName: Text[250]
    var
        "Object": Record "Object";
    begin
        if Object.Get(Object.Type::Table, '', TableID) then
            exit(Object.Name)
        else
            exit('');
    end;

    [Scope('Internal')]
    procedure InitECMBridge() ok: Text
    begin
        //026.KVS/kh, start
        //IF NOT ArchivingActive THEN
        //  EXIT(false);
        //IF NOT ECMBridgeSetup.GET THEN
        //  EXIT(false);
        if not ArchivingActive then
            exit('');
        if not ECMBridgeSetup.Get then
            exit('');

        //SendCompany;
        //007.HAG/kh, start
        //EXIT(TRUE);
        exit(SendCompany);
        //007.HAG/kh, end
        //026.KVS/kh, end
    end;

    [Scope('Internal')]
    procedure IsFlowField(TableID: Integer; FieldID: Integer): Boolean
    var
        "Field": Record "Field";
    begin
        Field.Get(TableID, FieldID);
        exit(Field.Class = Field.Class::FlowField);
    end;

    [Scope('Internal')]
    procedure PerformMapping(ActionTypePar: Option Archive,"Query",Category; TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer) RetValToAddin: Text
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
        FldMapTranslationLoc: Record "Fieldmapping Translation";
        WinLanLoc: Record "Windows Language";
        TempStandardTextLoc: Record "Standard Text" temporary;
        IntegerLoc: Integer;
        CategoryLoc: Text[1024];
        DescriptionLoc: Text;
    begin
        if ArchivingSetupLoc.Get then;
        if WinLanLoc.Get(GlobalLanguage) then;

        TableIDLoc := GetTableID(TableNamePar);

        if FieldMapNoPar <> 0 then begin
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Entry No.", FieldMapNoPar);
            if FldMapHeadLoc.FindFirst then;
        end else begin
            FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
            FldMapHeadLoc.SetRange(Hide, false);
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Action Type", ActionTypePar);
            if FldMapHeadLoc.FindSet then begin
                if FldMapHeadLoc.Count > 1 then begin
                    IntegerLoc := 0;
                    repeat
                        //006.HAG/kh start
                        //        IF NOT FldMapTranslationLoc.GET(FldMapHeadLoc."Entry No.",WinLanLoc."Abbreviated Name") THEN
                        //          FldMapTranslationLoc.GET(FldMapHeadLoc."Entry No.",ArchivingSetupLoc."Primary Language");
                        if FldMapTranslationLoc.Get(FldMapHeadLoc."Entry No.", WinLanLoc."Abbreviated Name") then
                            DescriptionLoc := FldMapTranslationLoc.Description
                        else
                            if FldMapTranslationLoc.Get(FldMapHeadLoc."Entry No.", ArchivingSetupLoc."Primary Language") then
                                DescriptionLoc := FldMapTranslationLoc.Description;
                        //006.HAG/kh end
                        TempStandardTextLoc.Init;
                        TempStandardTextLoc.Code := Format(IntegerLoc);
                        //006.HAG/kh start
                        //TempStandardTextLoc.Description := FldMapTranslationLoc.Description;
                        TempStandardTextLoc.Description := DescriptionLoc;
                        //006.HAG/kh end
                        TempStandardTextLoc.Insert;
                        IntegerLoc += 1;
                    until FldMapHeadLoc.Next = 0;
                    if PAGE.RunModal(5408921, TempStandardTextLoc) = ACTION::LookupOK then begin
                        FldMapHeadLoc.FindFirst;
                        Evaluate(IntegerLoc, TempStandardTextLoc.Code);
                        FldMapHeadLoc.Next(IntegerLoc);
                    end;
                end;
            end;
        end;
        CategoryLoc := '';
        RetValToAddin := StartArchiveOrQuery(TableIDLoc, FldMapHeadLoc, RecPositionPar, CategoryLoc);
    end;

    [Scope('Internal')]
    procedure PerformMappingActionObject(ActionTypePar: Option Archive,"Query",Category; ActionObjectPar: Option Index,"Report",Scan,File,Image,Tray,"Print Document","Store Incoming","Update Incoming","Show Document","Incoming Documents","Check Document"; TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer) RetValToAddin: Text
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
        FldMapTranslationLoc: Record "Fieldmapping Translation";
        WinLanLoc: Record "Windows Language";
        TempStandardTextLoc: Record "Standard Text" temporary;
        IntegerLoc: Integer;
        CategoryLoc: Text[1024];
        DescriptionLoc: Text;
    begin
        if ArchivingSetupLoc.Get then;
        if WinLanLoc.Get(GlobalLanguage) then;

        TableIDLoc := GetTableID(TableNamePar);

        if FieldMapNoPar <> 0 then begin
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Entry No.", FieldMapNoPar);
            if FldMapHeadLoc.FindFirst then;
        end else begin
            FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
            FldMapHeadLoc.SetRange(Hide, false);
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Action Type", ActionTypePar);
            FldMapHeadLoc.SetRange("Action Object", ActionObjectPar);
            if FldMapHeadLoc.FindSet then begin
                if FldMapHeadLoc.Count > 1 then begin
                    IntegerLoc := 0;
                    repeat
                        if FldMapTranslationLoc.Get(FldMapHeadLoc."Entry No.", WinLanLoc."Abbreviated Name") then
                            DescriptionLoc := FldMapTranslationLoc.Description
                        else
                            if FldMapTranslationLoc.Get(FldMapHeadLoc."Entry No.", ArchivingSetupLoc."Primary Language") then
                                DescriptionLoc := FldMapTranslationLoc.Description;
                        TempStandardTextLoc.Init;
                        TempStandardTextLoc.Code := Format(IntegerLoc);
                        TempStandardTextLoc.Description := DescriptionLoc;
                        TempStandardTextLoc.Insert;
                        IntegerLoc += 1;
                    until FldMapHeadLoc.Next = 0;
                    if PAGE.RunModal(5408921, TempStandardTextLoc) = ACTION::LookupOK then begin
                        FldMapHeadLoc.FindFirst;
                        Evaluate(IntegerLoc, TempStandardTextLoc.Code);
                        FldMapHeadLoc.Next(IntegerLoc);
                    end;
                end;
            end;
        end;
        CategoryLoc := '';
        RetValToAddin := StartArchiveOrQuery(TableIDLoc, FldMapHeadLoc, RecPositionPar, CategoryLoc);
    end;

    [Scope('Internal')]
    procedure PerformMappingAktenplan(ActionTypePar: Option Archive,"Query",Category; TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer; CategoryPar: Text[1024]) RetValToAddin: Text
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
        FldMapTranslationLoc: Record "Fieldmapping Translation";
        WinLanLoc: Record "Windows Language";
        TempStandardTextLoc: Record "Standard Text" temporary;
        IntegerLoc: Integer;
    begin
        if ArchivingSetupLoc.Get then;
        if WinLanLoc.Get(GlobalLanguage) then;

        TableIDLoc := GetTableID(TableNamePar);

        if FieldMapNoPar <> 0 then begin
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Entry No.", FieldMapNoPar);
            if FldMapHeadLoc.FindFirst then;
        end else begin
            FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
            FldMapHeadLoc.SetRange(Hide, false);
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Action Type", ActionTypePar);
            //008.HAG/kh start
            FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::Index);
            //008.HAG/kh end
            if FldMapHeadLoc.FindSet then
                if FldMapHeadLoc.Count > 1 then begin
                    IntegerLoc := 0;
                    repeat
                        if not FldMapTranslationLoc.Get(FldMapHeadLoc."Entry No.", WinLanLoc."Abbreviated Name") then
                            FldMapTranslationLoc.Get(FldMapHeadLoc."Entry No.", ArchivingSetupLoc."Primary Language");
                        TempStandardTextLoc.Init;
                        TempStandardTextLoc.Code := Format(IntegerLoc);
                        TempStandardTextLoc.Description := FldMapTranslationLoc.Description;
                        TempStandardTextLoc.Insert;
                        IntegerLoc += 1;
                    until FldMapHeadLoc.Next = 0;
                    if PAGE.RunModal(5408921, TempStandardTextLoc) = ACTION::LookupOK then begin
                        FldMapHeadLoc.FindFirst;
                        Evaluate(IntegerLoc, TempStandardTextLoc.Code);
                        FldMapHeadLoc.Next(IntegerLoc);
                    end;
                end;
        end;
        RetValToAddin := StartArchiveOrQuery(TableIDLoc, FldMapHeadLoc, RecPositionPar, CategoryPar);
    end;

    local procedure DefaultMappingExists(ActionTypePar: Option Archive,"Query",Category; TableNamePar: Text[250]): Boolean
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
    begin
        TableIDLoc := GetTableID(TableNamePar);
        FldMapHeadLoc.SetRange("Default Mapping", true);
        FldMapHeadLoc.SetRange(Disabled, false);
        FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
        FldMapHeadLoc.SetRange("Action Type", ActionTypePar);
        exit(FldMapHeadLoc.FindFirst);
    end;

    [Scope('Internal')]
    procedure PerformDefaultMapping(ActionTypePar: Option Archive,"Query",Category; TableNamePar: Text[250]; RecPositionPar: Text[1024]) RetValToAddin: Text
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
        CategoryLoc: Text[1024];
    begin
        TableIDLoc := GetTableID(TableNamePar);
        CategoryLoc := '';
        FldMapHeadLoc.SetRange("Default Mapping", true);
        FldMapHeadLoc.SetRange(Disabled, false);
        FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
        FldMapHeadLoc.SetRange("Action Type", ActionTypePar);
        //008.HAG/kh start
        FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::Index);
        //008.HAG/kh end
        if FldMapHeadLoc.FindFirst then
            RetValToAddin := StartArchiveOrQuery(TableIDLoc, FldMapHeadLoc, RecPositionPar, CategoryLoc)
        else
            Error(Text0022, TableIDLoc, ActionTypePar);
    end;

    [Scope('Internal')]
    procedure PerformDefaultMappingAktenplan(ActionTypePar: Option Archive,"Query",Category; TableNamePar: Text[250]; RecPositionPar: Text[1024]; CategoryPar: Text[1024]) RetValToAddin: Text
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
    begin
        TableIDLoc := GetTableID(TableNamePar);
        FldMapHeadLoc.SetRange("Default Mapping", true);
        FldMapHeadLoc.SetRange(Disabled, false);
        FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
        FldMapHeadLoc.SetRange("Action Type", ActionTypePar);
        //008.HAG/kh start
        FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::Index);
        //008.HAG/kh end
        if FldMapHeadLoc.FindFirst then
            RetValToAddin := StartArchiveOrQuery(TableIDLoc, FldMapHeadLoc, RecPositionPar, CategoryPar)
        else
            Error(Text0022, TableIDLoc, ActionTypePar);
    end;

    [Scope('Internal')]
    procedure PerformDefaultMappingBericht(TableNamePar: Text[250]; RecPositionPar: Text[1024]) RetValToAddin: Text
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
    begin
        // 030.KVS/mf start
        TableIDLoc := GetTableID(TableNamePar);
        FldMapHeadLoc.SetRange("Default Mapping", true);
        FldMapHeadLoc.SetRange(Disabled, false);
        FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
        FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
        FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::Report);
        if FldMapHeadLoc.FindFirst then
            RetValToAddin := StartArchiveOrQuery(TableIDLoc, FldMapHeadLoc, RecPositionPar, '')
        else
            Error(Text0022, TableIDLoc, FldMapHeadLoc."Action Type"::Archive);
        // 030.KVS/mf stop
    end;

    [Scope('Internal')]
    procedure PerformMappingBericht(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer) RetValToAddin: Text
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
    begin
        //KVS002.kha start
        if FieldMapNoPar = 0 then begin
            RetValToAddin := PerformDefaultMappingBericht(TableNamePar, RecPositionPar);
            exit;
        end;

        FldMapHeadLoc.SetRange(Disabled, false);
        FldMapHeadLoc.SetRange("Entry No.", FieldMapNoPar);
        if FldMapHeadLoc.FindFirst then begin
            TableIDLoc := GetTableID(TableNamePar);
            RetValToAddin := StartArchiveOrQuery(TableIDLoc, FldMapHeadLoc, RecPositionPar, '');
        end
        else
            Error(Text0022, TableIDLoc, FldMapHeadLoc."Action Type"::Archive);
        //KVS002.kha stop
    end;

    [Scope('Internal')]
    procedure SendCompany(): Text
    var
        [RunOnClient]
        ECMBridgeConnectLoc: DotNet Connect;
        IdentityManagementLoc: Codeunit "Identity Management";
        WindowsUserNameLoc: Text[208];
        UserLoc: Record User;
        WindowsIdLoc: Text;
    begin
        //001.HAG/kh start
        //026.KVS/kh, start
        //IF NOT ECMBridgeSetup.GET THEN
        //  EXIT;
        //IF NOT ECMBridgeSetup."Archiving Active" THEN
        //  EXIT('');
        if not ECMBridgeSetup.Get then
            exit;
        if not ECMBridgeSetup."Archiving Active" then
            exit('');
        //KVS007.kha start
        if not ECMBridgeSetup.IsInstanceIdValid then begin
            ECMBridgeSetup."Archiving Active" := false;
            ECMBridgeSetup.Modify;
            Error(Text0044);
            exit('');
        end;
        //KVS007.kha end
        //026.KVS/kh, start
        //026.HAG/kh start
        ClientSession := SessionManager.CreateSession;
        //ECMBridgeConnectLoc := ECMBridgeConnectLoc.Connect;
        ECMBridgeConnectLoc := ECMBridgeConnectLoc.Connect(ClientSession);
        //026.HAG/kh end
        // Start KVS009.kha
        if ECMBridgeSetup."Enhanced Security" then
            ECMBridgeConnectLoc.SetSecurity();
        // Stop KVS009.kha

        ECMBridgeConnectLoc.ServerUrl := ECMBridgeSetup.URL;
        //001.HAG/kh end
        ECMBridgeConnectLoc.Client := ECMBridgeSetup."Company Name";
        //014.HAG/kh start
        //ECMBridgeConnectLoc.Language := FORMAT(GLOBALLANGUAGE);
        ECMBridgeConnectLoc.SetLanguage(Format(WindowsLanguage), Format(GlobalLanguage));
        //014.HAG/kh end
        //003.HAG/kh start
        // Start KVS011.kha
        // IF ECMBridgeSetup."NAV Authentication" THEN
        //  ECMBridgeConnectLoc.UserName := COPYSTR(USERID,1,50);
        if ECMBridgeSetup."NAV Authentication" then begin
            // START KVS001.stw
            if ECMBridgeSetup."NAV Authentication Simple" and
               (ECMBridgeSetup."NAV Authentication Simple User" <> '')
            then begin
                ECMBridgeConnectLoc.UserName := ECMBridgeSetup."NAV Authentication Simple User";
            end else begin
                // STOP KVS001.stw
                if ECMBridgeSetup."Use Windows User" then begin
                    UserLoc.SetRange("User Name", UserId);
                    UserLoc.FindFirst();
                    WindowsIdLoc := UserLoc."Windows Security ID";
                    WindowsUserNameLoc := IdentityManagementLoc.UserName(WindowsIdLoc);
                    ECMBridgeConnectLoc.UserName := CopyStr(WindowsUserNameLoc, 1, 50);
                end else
                    ECMBridgeConnectLoc.UserName := CopyStr(UserId, 1, 50);
                // START KVS001.stw
            end;
            // STOP KVS001.stw
        end;
        // Stop KVS011.kha
        ECMBridgeConnectLoc.LogOn;
        //003.HAG/kh end
        //026.KVS/kh, start
        exit(ClientSession);
        //026.KVS/kh, end
    end;

    [Scope('Internal')]
    procedure StartArchiveOrQuery(TableIDPar: Integer; FldMapHeadPar: Record "Fieldmapping Header"; RecPositionPar: Text[1024]; CategoryPar: Text[1024]) RetValToAddin: Text
    var
        FldValArrayLoc: array[100] of Text;
        SchemaFldNameArrayLoc: array[100] of Text;
        DisplayfieldArrayLoc: array[100] of Boolean;
        EditfieldArrayLoc: array[100] of Boolean;
        IsKeyfieldArrayLoc: array[100] of Boolean;
        LineNoArrayLoc: array[100] of Integer;
        DataTypeArrayLoc: array[100] of Text;
        SchemaFiedLoc: Record "ECMBridge Schema Field";
        RecRefLoc: RecordRef;
        FldRefLoc: FieldRef;
        FldMapLineLoc: Record "Fieldmapping Line";
        LoopCountLoc: Integer;
        StartCountLoc: Integer;
        OldFldMapLineLoc: Record "Fieldmapping Line";
        FldMapFunctionLoc: Record "Fieldmapping Function";
        ReturnValueLoc: array[1000] of Text;
        DocTypeLoc: Text[250];
        UIDLoc: Text[50];
        OptionNoLoc: Integer;
        SortDirectionArrayLoc: array[100] of Integer;
        SortOrderArrayLoc: array[100] of Integer;
        OptionValueAsTextLoc: Text[250];
    begin
        Clear(FldValArrayLoc);
        Clear(SchemaFldNameArrayLoc);
        Clear(DisplayfieldArrayLoc);
        Clear(EditfieldArrayLoc);
        Clear(LineNoArrayLoc);
        Clear(IsKeyfieldArrayLoc);
        Clear(ECMBridgeParamBuilder);
        Clear(DataTypeArrayLoc);
        Clear(SortDirectionArrayLoc);
        Clear(SortOrderArrayLoc);

        if ECMBridgeSetup.Get then;
        ECMBridgeParamBuilder := ECMBridgeParamBuilder.ParameterBuilder;
        RecRefLoc.Open(TableIDPar);
        RecRefLoc.SetPosition(RecPositionPar);
        if RecRefLoc.Get(RecRefLoc.RecordId) then;
        FldMapLineLoc.SetRange("Entry No.", FldMapHeadPar."Entry No.");
        if FldMapLineLoc.FindSet then begin
            LoopCountLoc := 0;
            repeat
                FldMapLineLoc.CalcFields("Schema Field Name");
                if OldFldMapLineLoc."Schema Field No." <> FldMapLineLoc."Schema Field No." then begin
                    LoopCountLoc := LoopCountLoc + 1;
                    FldValArrayLoc[LoopCountLoc] := '';
                end;

                SchemaFldNameArrayLoc[LoopCountLoc] := FldMapLineLoc."Schema Field Name";
                DisplayfieldArrayLoc[LoopCountLoc] := FldMapLineLoc.Displayfield;
                EditfieldArrayLoc[LoopCountLoc] := FldMapLineLoc.Editfield;
                LineNoArrayLoc[LoopCountLoc] := FldMapLineLoc."Line No.";
                IsKeyfieldArrayLoc[LoopCountLoc] := FldMapLineLoc.IsKeyField;
                if SchemaFiedLoc.Get(FldMapHeadPar.Schema, FldMapHeadPar."Schema Type", FldMapLineLoc."Schema Field No.") then
                    DataTypeArrayLoc[LoopCountLoc] := SchemaFiedLoc.Type;
                SortDirectionArrayLoc[LoopCountLoc] := FldMapLineLoc.SortDirection;
                SortOrderArrayLoc[LoopCountLoc] := FldMapLineLoc.SortOrder;

                if FldMapLineLoc."NAV Field No." = 0 then begin
                    FldValArrayLoc[LoopCountLoc] := FldMapLineLoc."Alternative Value";
                    //011.HAG/kh, start
                    if FldMapLineLoc."Alternative Value" <> '' then begin
                        //011.HAG/kh, end
                        if FldMapFunctionLoc.Get(FldMapLineLoc."Alternative Value", FldMapLineLoc."Schema Type") then begin
                            Clear(ReturnValueLoc);
                            FldMapFunctionLoc.GetAlternativeValue(FldMapHeadPar."Entry No.",
                                                    TableIDPar,
                                                    RecPositionPar,
                                                    FldMapHeadPar."Action Object",
                                                    FldMapHeadPar."Action Type",
                                                    '',
                                                    '',
                                                    ReturnValueLoc);
                            //029.KVS/kh, start
                            for StartCountLoc := 1 to 1000 do
                                if ((StartCountLoc = 1) and (FldMapHeadPar."Action Type" = FldMapHeadPar."Action Type"::Archive)) or (ReturnValueLoc[StartCountLoc] <> '') then
                                    ECMBridgeParamBuilder.AddField(SchemaFldNameArrayLoc[LoopCountLoc], ReturnValueLoc[StartCountLoc], DisplayfieldArrayLoc[LoopCountLoc], EditfieldArrayLoc[LoopCountLoc],
                                                                   LineNoArrayLoc[LoopCountLoc], IsKeyfieldArrayLoc[LoopCountLoc], DataTypeArrayLoc[LoopCountLoc]);
                            //029.KVS/kh, end
                        end else
                            ECMBridgeParamBuilder.AddField(SchemaFldNameArrayLoc[LoopCountLoc], FldValArrayLoc[LoopCountLoc], DisplayfieldArrayLoc[LoopCountLoc], EditfieldArrayLoc[LoopCountLoc],
                                                           LineNoArrayLoc[LoopCountLoc], IsKeyfieldArrayLoc[LoopCountLoc], DataTypeArrayLoc[LoopCountLoc]);
                        //011.HAG/kh, start
                    end else begin
                        if FldMapHeadPar."Action Type" = FldMapHeadPar."Action Type"::Archive then
                            ECMBridgeParamBuilder.AddField(SchemaFldNameArrayLoc[LoopCountLoc], '', DisplayfieldArrayLoc[LoopCountLoc], EditfieldArrayLoc[LoopCountLoc],
                                                      LineNoArrayLoc[LoopCountLoc], IsKeyfieldArrayLoc[LoopCountLoc], DataTypeArrayLoc[LoopCountLoc]);
                    end;
                    //011.HAG/kh, send
                end else begin
                    FldRefLoc := RecRefLoc.Field(FldMapLineLoc."NAV Field No.");
                    if IsFlowField(FldMapLineLoc."Table ID", FldMapLineLoc."NAV Field No.") then
                        FldRefLoc.CalcField;

                    //KVS004.kha, start
                    OptionValueAsTextLoc := GetOptionValue(RecRefLoc.Number, FldRefLoc.Number, RecRefLoc.GetPosition(false));
                    if OptionValueAsTextLoc <> '' then
                        ECMBridgeParamBuilder.AddField(SchemaFldNameArrayLoc[LoopCountLoc], OptionValueAsTextLoc, DisplayfieldArrayLoc[LoopCountLoc], EditfieldArrayLoc[LoopCountLoc],
                                                      LineNoArrayLoc[LoopCountLoc], IsKeyfieldArrayLoc[LoopCountLoc], DataTypeArrayLoc[LoopCountLoc])
                    else
                        //KVS004.kha, end

                        //010.HAG/kh, start
                        //      ECMBridgeParamBuilder.AddField(SchemaFldNameArrayLoc[LoopCountLoc], FORMAT(FldRefLoc.VALUE), DisplayfieldArrayLoc[LoopCountLoc], EditfieldArrayLoc[LoopCountLoc],
                        //                                    LineNoArrayLoc[LoopCountLoc], IsKeyfieldArrayLoc[LoopCountLoc], DataTypeArrayLoc[LoopCountLoc]);
                        ECMBridgeParamBuilder.AddField(SchemaFldNameArrayLoc[LoopCountLoc], FldRefLoc.Value, DisplayfieldArrayLoc[LoopCountLoc], EditfieldArrayLoc[LoopCountLoc],
                                              LineNoArrayLoc[LoopCountLoc], IsKeyfieldArrayLoc[LoopCountLoc], DataTypeArrayLoc[LoopCountLoc]);
                    //010.HAG/kh, end
                end;

                if SortDirectionArrayLoc[LoopCountLoc] <> FldMapLineLoc.SortDirection::None then
                    ECMBridgeParamBuilder.AddSortItem(SchemaFldNameArrayLoc[LoopCountLoc], SortDirectionArrayLoc[LoopCountLoc], SortOrderArrayLoc[LoopCountLoc]);

                OldFldMapLineLoc := FldMapLineLoc;

            until FldMapLineLoc.Next = 0;
        end;
        if CategoryPar <> '' then
            DocTypeLoc := CopyStr(CategoryPar, 1, 250)
        else begin
            DocTypeLoc := FldMapHeadPar.Schema;
            //002.HAG/kh start
            //IF (((TableIDPar = DATABASE::"Sales Header") OR (TableIDPar = DATABASE::"Purchase Header") OR (TableIDPar = DATABASE::"Sales Header Archive") OR (TableIDPar = DATABASE::"Purchase Header Archive"))
            //  AND (FldMapHeadPar."Action Type" = FldMapHeadPar."Action Type"::Archive)) THEN
            if FldMapHeadPar."Action Type" = FldMapHeadPar."Action Type"::Archive then
                DocTypeLoc := GetDocType(RecRefLoc, FldMapHeadPar.Schema, TableIDPar, FldMapHeadPar."Field No. Schema Extension");
            //002.HAG/kh end
        end;
        ECMBridgeParamBuilder.Category := DocTypeLoc;
        ECMBridgeParamBuilder.AddProperty('FldMappingNo', FldMapHeadPar."Entry No.");
        ECMBridgeParamBuilder.AddProperty('ActionObject', FldMapHeadPar."Action Object");
        OptionNoLoc := FldMapHeadPar."Multiple Archiving";
        ECMBridgeParamBuilder.AddProperty('MultipleArchiving', OptionNoLoc);
        ECMBridgeParamBuilder.AddProperty('Revision', FldMapHeadPar.Revision);
        ECMBridgeParamBuilder.AddProperty('Image', ECMBridgeSetup."Archiving Image");
        ECMBridgeParamBuilder.ExpandLevel := ECMBridgeSetup."Fileplan Expansion Level";
        //009.HAG/kh start
        ECMBridgeParamBuilder.AddProperty('HitlistResultLimit', FldMapHeadPar."Hitlist Result Limit");
        //009.HAG/kh end
        //018.HAG/kh start
        ECMBridgeParamBuilder.AddProperty('AllowDocumentsOnlyAtLeaveLevel', ECMBridgeSetup.AllowDocsOnlyAtLeaveLevel);
        //018.HAG/kh end
        RetValToAddin := ECMBridgeParamBuilder.GetParameterString;
    end;

    [Scope('Internal')]
    procedure GetContextId(ObjectIdPar: Text): Text
    begin
        if ObjectIdPar = '' then
            exit(UserId)
        else
            exit(UserId + '_' + ObjectIdPar);
    end;

    [Scope('Internal')]
    procedure GetFileUrl(SearchStringPar: Text): Text
    var
        NoOfDocLoc: Integer;
        FileUrlLoc: Text;
    begin
        //026.HAG/kh start
        //ECMBridgeQuery := ECMBridgeQuery.Query;
        ECMBridgeQuery := ECMBridgeQuery.Query(ClientSession);
        //026.HAG/kh end
        if ECMBridgeQuery.IsConnected then begin
            ECMBridgeQuery.SetFieldValues(SearchStringPar);
            NoOfDocLoc := ECMBridgeQuery.Search;
            if NoOfDocLoc <> 0 then begin
                FileUrlLoc := ECMBridgeQuery.GetValue('$Id');
                exit(FileUrlLoc);
            end else
                if GuiAllowed then
                    Error(Text0030);
        end else
            if GuiAllowed then
                Error(Text0024);
    end;

    [Scope('Internal')]
    procedure GetDocumentFilter() RetValToAddIn: Text
    var
        FilterLoc: Record "ECMBridge Filter";
        FilterNoLoc: Integer;
        FilterLineLoc: Record "ECMBridge Filter Line";
        [RunOnClient]
        ParamBuilder: DotNet ParameterBuilder;
        SchemaFieldLoc: Record "ECMBridge Schema Field";
        ValueLoc: Text;
        DynamicFilterLoc: Page "ECMBridge Dynamic Filter";
        DynamicFilterActionLoc: Action;
        DynamicUsedLoc: Boolean;
        IndexLoc: Integer;
        FilterIndexLoc: Integer;
    begin
        FilterNoLoc := SelectDocumentFilter;
        if FilterNoLoc < 0 then begin
            RetValToAddIn := '';
            exit;
        end;

        ParamBuilder := ParamBuilder.ParameterBuilder;
        FilterLoc.Get(FilterNoLoc);

        FilterLineLoc.SetRange("Entry No.", FilterLoc."Entry No.");
        if FilterLineLoc.FindSet then begin
            repeat
                FilterLineLoc.CalcFields("Schema Field Name");
                if SchemaFieldLoc.Get('', 0, FilterLineLoc."Schema Field No.") then
                    if FilterLineLoc."Filter Value" = '?' then begin
                        DynamicUsedLoc := true;
                        DynamicFilterLoc.InitField(SchemaFieldLoc.Type, FilterLineLoc."Schema Field Name", FilterLineLoc."Schema Field Name", '');
                    end;
            until FilterLineLoc.Next = 0;

            if DynamicUsedLoc then begin
                DynamicFilterActionLoc := DynamicFilterLoc.RunModal;
                if DynamicFilterActionLoc <> ACTION::OK then begin
                    RetValToAddIn := '';
                    exit;
                end;
            end;

            FilterLineLoc.FindFirst;
            repeat
                FilterLineLoc.CalcFields("Schema Field Name");
                if SchemaFieldLoc.Get('', 0, FilterLineLoc."Schema Field No.") then begin
                    if FilterLineLoc."Filter Value" = '?' then begin
                        IndexLoc += 1;
                        ValueLoc := DynamicFilterLoc.GetField(IndexLoc);
                    end else
                        ValueLoc := FilterLineLoc."Filter Value";
                    if ValueLoc <> '' then begin
                        FilterIndexLoc += 1;
                        ParamBuilder.AddField(FilterLineLoc."Schema Field Name", ValueLoc, true, true,
                                                     FilterIndexLoc, true, SchemaFieldLoc.Type);
                    end;
                end;
            until FilterLineLoc.Next = 0;

        end;

        RetValToAddIn := ParamBuilder.GetParameterString;
    end;

    [Scope('Internal')]
    procedure GetDynamicFilter(FilterValuesPar: Text; FieldMapNoPar: Integer) RetValToAddIn: Text
    var
        FilterLoc: Record "ECMBridge Filter";
        FilterNoLoc: Integer;
        FilterLineLoc: Record "ECMBridge Filter Line";
        [RunOnClient]
        ParamBuilder: DotNet ParameterBuilder;
        SchemaFieldLoc: Record "ECMBridge Schema Field";
        ValueLoc: Text;
        DynamicFilterLoc: Page "ECMBridge Dynamic Filter";
        DynamicFilterActionLoc: Action;
        IndexLoc: Integer;
        [RunOnClient]
        InitValuesLoc: DotNet ParameterBuilder;
        FieldMapLineLoc: Record "Fieldmapping Line";
        NameLoc: Text[250];
        TypeLoc: Text[50];
        DisplayNameLoc: Text[250];
        [RunOnClient]
        FieldArrayLoc: DotNet Array;
        [RunOnClient]
        FieldDescLoc: DotNet FieldDescription;
        iLoc: Integer;
        FilterIsEmptyLoc: Boolean;
    begin
        InitValuesLoc := InitValuesLoc.ParameterBuilder;
        if FilterValuesPar <> '' then
            InitValuesLoc.ParseParameterString(FilterValuesPar);

        ParamBuilder := ParamBuilder.ParameterBuilder;

        //KVS006.kha start
        ECMBridgeConfig := ECMBridgeConfig.Configuration(ClientSession);
        FieldArrayLoc := ECMBridgeConfig.Fields('');

        IndexLoc := 1;
        FieldMapLineLoc.SetRange("Entry No.", FieldMapNoPar);
        if FieldMapLineLoc.FindSet then begin
            repeat
                if FieldMapLineLoc.IsFilterField then begin
                    FieldMapLineLoc.CalcFields("Schema Field Name");
                    SchemaFieldLoc.SetRange("Schema Name", '');
                    SchemaFieldLoc.SetRange("Schema Type", SchemaFieldLoc."Schema Type"::ECMBridge);
                    SchemaFieldLoc.SetRange(Name, FieldMapLineLoc."Schema Field Name");
                    if SchemaFieldLoc.FindFirst then begin
                        NameLoc := SchemaFieldLoc.Name;
                        TypeLoc := SchemaFieldLoc.Type;
                    end else begin
                        NameLoc := FieldMapLineLoc."Schema Field Name";
                        TypeLoc := 'String';
                    end;
                    if FilterValuesPar <> '' then
                        ValueLoc := InitValuesLoc.GetFieldByName(NameLoc);
                    DisplayNameLoc := NameLoc;
                    for iLoc := 0 to (FieldArrayLoc.Length - 1) do begin
                        FieldDescLoc := FieldDescLoc.FieldDescription;
                        FieldDescLoc := FieldArrayLoc.GetValue(iLoc);
                        if FieldDescLoc.Name = NameLoc then
                            DisplayNameLoc := FieldDescLoc.DisplayName;
                    end;
                    DynamicFilterLoc.InitField(TypeLoc, NameLoc, DisplayNameLoc, ValueLoc);
                    IndexLoc += 1;
                end;
            until (FieldMapLineLoc.Next = 0) and (IndexLoc <= 10);
        end;
        DynamicFilterActionLoc := DynamicFilterLoc.RunModal;
        // start KVS002.mfe
        FilterIsEmptyLoc := true;
        // stop KVS002.mfe
        if DynamicFilterActionLoc = ACTION::OK then begin
            for IndexLoc := 1 to 10 do begin
                ValueLoc := DynamicFilterLoc.GetField(IndexLoc);
                NameLoc := DynamicFilterLoc.GetFieldId(IndexLoc);
                TypeLoc := DynamicFilterLoc.GetFieldType(IndexLoc);
                // start KVS002.mfe
                //    IF ValueLoc <> '' THEN
                //      ParamBuilder.AddField(NameLoc,ValueLoc,TRUE,TRUE,
                //                                IndexLoc,TRUE,TypeLoc);
                if ValueLoc <> '' then begin
                    ParamBuilder.AddField(NameLoc, ValueLoc, true, true,
                                             IndexLoc, true, TypeLoc);
                    FilterIsEmptyLoc := false;
                end;
                // stop KVS002.mfe
            end;
            // start KVS002.mfe
        end else begin
            FilterIsEmptyLoc := true;
            // start KVS002.mfe
        end;
        //KVS006.kha stop

        // start KVS002.mfe
        // RetValToAddIn := ParamBuilder.GetParameterString;
        if FilterIsEmptyLoc then
            RetValToAddIn := ''
        else
            RetValToAddIn := ParamBuilder.GetParameterString;
        // stop KVS002.mfe
    end;

    [Scope('Internal')]
    procedure SelectDocumentFilter() FilterNo: Integer
    var
        TempStandardTextLoc: Record "Standard Text" temporary;
        IntegerLoc: Integer;
        FilterLoc: Record "ECMBridge Filter";
    begin
        FilterNo := -1;
        FilterLoc.SetRange(User, UserId);
        if FilterLoc.FindSet then begin
            if FilterLoc.Count = 1 then
                FilterNo := FilterLoc."Entry No.";
            if FilterLoc.Count > 1 then begin
                IntegerLoc := 0;
                repeat
                    TempStandardTextLoc.Init;
                    TempStandardTextLoc.Code := Format(IntegerLoc);
                    TempStandardTextLoc.Description := FilterLoc.Description;
                    TempStandardTextLoc.Insert;
                    IntegerLoc += 1;
                until FilterLoc.Next = 0;
                if PAGE.RunModal(5408941, TempStandardTextLoc) = ACTION::LookupOK then begin
                    FilterLoc.FindFirst;
                    Evaluate(IntegerLoc, TempStandardTextLoc.Code);
                    FilterLoc.Next(IntegerLoc);
                end else
                    exit;
                FilterNo := FilterLoc."Entry No.";
            end;
        end;
    end;

    [Scope('Internal')]
    procedure GetCompanyName(): Text
    begin
        //012.HAG/kh start
        if ECMBridgeSetup.Get then begin
            if ECMBridgeSetup."Company Name" <> '' then begin
                exit(ECMBridgeSetup."Company Name");
            end;
        end;

        exit(CompanyName);
        //012.HAG/kh end
    end;

    [Scope('Internal')]
    procedure CheckFieldmappingExsistForPage(tableNoPar: Integer): Boolean
    var
        fieldmappingHeaderLoc: Record "Fieldmapping Header";
    begin
        //012.HAG/kh start
        // Um sicherzustellen das die ECM Addins nicht auf Pages Aktiv sind
        // Für die es kein Standard Fieldmapping gibt
        // Muss geprüft werden ob für eine Tabelle die Fieldmappings für Recherche, Archivierung und Aktenplan gibt

        // Prüfen Aktenplan
        fieldmappingHeaderLoc.Reset;
        fieldmappingHeaderLoc.SetRange("Table ID", tableNoPar);
        fieldmappingHeaderLoc.SetRange("Action Type", fieldmappingHeaderLoc."Action Type"::Category);
        fieldmappingHeaderLoc.SetRange("Default Mapping", true);
        if fieldmappingHeaderLoc.IsEmpty then begin
            exit(false);
        end;

        // Prüfen Recherche
        fieldmappingHeaderLoc.Reset;
        fieldmappingHeaderLoc.SetRange("Table ID", tableNoPar);
        fieldmappingHeaderLoc.SetRange("Action Type", fieldmappingHeaderLoc."Action Type"::Query);
        fieldmappingHeaderLoc.SetRange("Default Mapping", true);
        if fieldmappingHeaderLoc.IsEmpty then begin
            exit(false);
        end;

        // Prüfen Archivierung
        fieldmappingHeaderLoc.Reset;
        fieldmappingHeaderLoc.SetRange("Table ID", tableNoPar);
        fieldmappingHeaderLoc.SetRange("Action Type", fieldmappingHeaderLoc."Action Type"::Archive);
        fieldmappingHeaderLoc.SetRange("Default Mapping", true);
        if fieldmappingHeaderLoc.IsEmpty then begin
            exit(false);
        end;


        // Alle Fieldmappings sind vorhanden die Addins dürfen angezeigt werden.
        exit(true)
        //012.HAG/kh end
    end;

    [Scope('Internal')]
    procedure ViewDocument(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer)
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
        FldMapTranslationLoc: Record "Fieldmapping Translation";
        WinLanLoc: Record "Windows Language";
        TempStandardTextLoc: Record "Standard Text" temporary;
        IntegerLoc: Integer;
        CategoryLoc: Text[1024];
        DescriptionLoc: Text;
        [RunOnClient]
        QueryLoc: DotNet Query;
        ParamsLoc: Text;
    begin
        if ArchivingSetupLoc.Get then;
        if WinLanLoc.Get(GlobalLanguage) then;

        TableIDLoc := GetTableID(TableNamePar);

        FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Query);
        if FieldMapNoPar <> 0 then begin
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Entry No.", FieldMapNoPar);
            if FldMapHeadLoc.FindFirst then;
        end else begin
            FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
            FldMapHeadLoc.SetRange(Hide, false);
            FldMapHeadLoc.SetRange(Disabled, false);
            if FldMapHeadLoc.FindSet then begin
                if FldMapHeadLoc.Count > 1 then begin
                    IntegerLoc := 0;
                    repeat
                        if FldMapTranslationLoc.Get(FldMapHeadLoc."Entry No.", WinLanLoc."Abbreviated Name") then
                            DescriptionLoc := FldMapTranslationLoc.Description
                        else
                            if FldMapTranslationLoc.Get(FldMapHeadLoc."Entry No.", ArchivingSetupLoc."Primary Language") then
                                DescriptionLoc := FldMapTranslationLoc.Description;
                        TempStandardTextLoc.Init;
                        TempStandardTextLoc.Code := Format(IntegerLoc);
                        TempStandardTextLoc.Description := DescriptionLoc;
                        TempStandardTextLoc.Insert;
                        IntegerLoc += 1;
                    until FldMapHeadLoc.Next = 0;
                    if PAGE.RunModal(5408921, TempStandardTextLoc) = ACTION::LookupOK then begin
                        FldMapHeadLoc.FindFirst;
                        Evaluate(IntegerLoc, TempStandardTextLoc.Code);
                        FldMapHeadLoc.Next(IntegerLoc);
                    end;
                end;
            end;
        end;
        CategoryLoc := '';
        ParamsLoc := StartArchiveOrQuery(TableIDLoc, FldMapHeadLoc, RecPositionPar, CategoryLoc);
        //026.HAG/kh start
        //SendCompany;
        //QueryLoc := QueryLoc.Query;
        QueryLoc := QueryLoc.Query(ClientSession);
        //026.HAG/kh start
        QueryLoc.SetFieldValues(ParamsLoc);
        if QueryLoc.Search() > 0 then
            QueryLoc.ShowDocument
        else
            Message(Text0032);
    end;

    [Scope('Internal')]
    procedure ArchiveFile(FileNamePar: Text[250]; TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer) DocumentId: Text
    var
        ParameterStringLoc: Text;
        [RunOnClient]
        IndexArchivingLoc: DotNet IndexArchiving;
    begin
        InitECMBridge;
        IndexArchivingLoc := IndexArchivingLoc.IndexArchiving(ClientSession);
        ParameterStringLoc := PerformMapping(0, TableNamePar, RecPositionPar, FieldMapNoPar);
        IndexArchivingLoc.SetFieldValues(ParameterStringLoc);
        IndexArchivingLoc.AddFile(FileNamePar);
        DocumentId := IndexArchivingLoc.Save;
    end;

    [Scope('Internal')]
    procedure GetClientSession(): Text
    begin
        //026.KVS/kh start
        exit(ClientSession);
        //026.KVS/kh end
    end;

    [Scope('Internal')]
    procedure ArchiveReport(FileNamePar: array[100] of Text[255]; TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer) DocumentId: Text
    var
        ParameterStringLoc: Text;
        [RunOnClient]
        IndexArchivingLoc: DotNet IndexArchiving;
        iLoc: Integer;
    begin
        // 030.KVS/mf start
        InitECMBridge;
        IndexArchivingLoc := IndexArchivingLoc.IndexArchiving(ClientSession);
        if FieldMapNoPar = 0 then
            ParameterStringLoc := PerformDefaultMappingBericht(TableNamePar, RecPositionPar)
        else
            ParameterStringLoc := PerformMapping(0, TableNamePar, RecPositionPar, FieldMapNoPar);
        if ParameterStringLoc <> '' then begin
            IndexArchivingLoc.SetFieldValues(ParameterStringLoc);
            for iLoc := 1 to 99 do begin
                if FileNamePar[iLoc] <> '' then
                    IndexArchivingLoc.AddFile(FileNamePar[iLoc]);
            end;
            DocumentId := IndexArchivingLoc.Save;
        end;
        // 030.KVS/mf stop
    end;

    [Scope('Internal')]
    procedure ArchiveReportFromStream(FileNamePar: array[100] of Text[250]; FileStreamPar: array[100] of DotNet MemoryStream; TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer) DocumentId: Text
    var
        ParameterStringLoc: Text;
        [RunOnClient]
        IndexArchivingLoc: DotNet IndexArchiving;
        iLoc: Integer;
    begin
        // 008.KVS/kh start
        InitECMBridge;
        IndexArchivingLoc := IndexArchivingLoc.IndexArchiving(ClientSession);
        if FieldMapNoPar = 0 then
            ParameterStringLoc := PerformDefaultMappingBericht(TableNamePar, RecPositionPar)
        else
            ParameterStringLoc := PerformMapping(0, TableNamePar, RecPositionPar, FieldMapNoPar);
        if ParameterStringLoc <> '' then begin
            IndexArchivingLoc.SetFieldValues(ParameterStringLoc);
            for iLoc := 1 to 99 do begin
                if FileNamePar[iLoc] <> '' then
                    IndexArchivingLoc.AddFileAsStream(FileNamePar[iLoc], FileStreamPar[iLoc]);
            end;
            DocumentId := IndexArchivingLoc.Save;
        end;
        // 008.KVS/kh stop
    end;

    [Scope('Internal')]
    procedure CheckNUpdateBarocdeDoc(TablenamePar: Text[250]; RecPositionPar: Text[250]; FieldmappingNrPar: Integer; arrayRecFieldNoPar: array[10] of Text[20]; FieldNameVorgangPar: Text[50]) ReturnValue: Boolean
    var
        [RunOnClient]
        QueryLoc: DotNet Query;
        [RunOnClient]
        ECMBridgeParamBuilderLoc: DotNet ParameterBuilder;
        [RunOnClient]
        ECMFieldList: DotNet List_Of_T;
        [RunOnClient]
        ECMField: DotNet Field;
        iLoc: Integer;
        jLoc: Integer;
        kLoc: Integer;
        lLoc: Integer;
        countMaxLoc: Integer;
        BarcodeDocFouncLoc: Boolean;
        UpdateOkLoc: Boolean;
        ParameterLoc: Text;
        ParameterLoc2: Text;
        ParameterUpdLoc: Text;
        ParameterNewLoc: Text;
        arrayCurrVorgangsNrLoc: array[1000] of Text;
        MyFieldValueLoc: Text;
        NewVorgangsNrLoc: Text[100];
        ERROR001: Label 'More then one document found.';
        ERROR002: Label 'Error while updating the document.';
        ERROR003: Label 'No connection to ECMBridge';
        RecRefLoc: RecordRef;
        FldRefLoc: FieldRef;
        TableIDLoc: Integer;
        FldNoLoc: Integer;
        HitlistLoc: Page HitlistByButton;
        DocIdLoc: Text;
        DocIdCurrentLoc: Text;
        NeedUpdateLoc: Boolean;
        IsValueModifiedLoc: Boolean;
    begin
        // KVS001.mfe start
        // *********************
        // Function checks, if there is a document with a Barcode in Fieldmapping "FieldmappingNrPar" (Barcodehülle).
        // If a document is found, the values in "arrayRecFieldNoPar" (max. 10) are added to the process-field (multivalue)
        // with the name in "FieldNameVorgangPar".
        // The returns a boolean:
        //    TRUE:  A document found an the process-values are added
        //    FALSE: No document found.
        //
        // Example:
        //    FldNoLoc[1] := '1';
        //    FldNoLoc[2] := '2';
        //    IF CheckNUpdateBarocdeDoc(RecDebitorLoc.TABLENAME, RecDebitorLoc.GETPOSITION(FALSE), 64, FldNoLoc )THEN BEGIN
        //      MESSAGE('ok');
        //      DoNothing();
        //    END ELSE BEGIN
        //      MESSAGE('nok');
        //      CreateBarcodeDoc();
        //    END;
        // **********************

        Clear(ParameterLoc);
        Clear(arrayCurrVorgangsNrLoc);
        Clear(ParameterLoc2);
        Clear(ParameterNewLoc);
        Clear(ParameterUpdLoc);

        IsValueModifiedLoc := false;

        InitECMBridge;
        ParameterLoc := PerformMapping(1, TablenamePar, RecPositionPar, FieldmappingNrPar);
        QueryLoc := QueryLoc.Query(ClientSession);

        if QueryLoc.IsConnected then begin
            QueryLoc.SetFieldValues(ParameterLoc);
            iLoc := QueryLoc.Search();

            if iLoc > 0 then begin
                BarcodeDocFouncLoc := true;
                if iLoc > 1 then begin
                    // mehr als ein Dokument gefunden.
                    HitlistLoc.InitECMBridgeQueryParams(ParameterLoc, 0, true, '');
                    HitlistLoc.RunModal;
                    DocIdLoc := HitlistLoc.GetIdOfFirstSelected();
                    while QueryLoc.GetValue('$Id') <> DocIdLoc do begin
                        if QueryLoc.Next() = false then begin
                            Error(ERROR001);
                            exit(false);
                        end;
                    end;
                end;

                ParameterLoc2 := QueryLoc.GetIndexValues;
                ECMBridgeParamBuilderLoc := ECMBridgeParamBuilderLoc.ParameterBuilder;

                ECMBridgeParamBuilderLoc.Clear;
                countMaxLoc := ECMBridgeParamBuilderLoc.ParseParameterString(ParameterLoc2);
                ECMFieldList := ECMBridgeParamBuilderLoc.Fields;

                kLoc := 0;
                for iLoc := 0 to countMaxLoc - 1 do begin
                    ECMField := ECMFieldList.Item(iLoc);
                    if ECMField.Name = FieldNameVorgangPar then begin
                        kLoc += 1;
                        arrayCurrVorgangsNrLoc[kLoc] := Format(ECMField.Value);
                    end;
                end;

                ECMBridgeParamBuilderLoc.Clear();

                // *** Neue Vorgangsnummer definieren
                TableIDLoc := GetTableID(TablenamePar);
                RecRefLoc.Open(TableIDLoc);
                RecRefLoc.SetPosition(RecPositionPar);
                if RecRefLoc.Get(RecRefLoc.RecordId) then begin
                    for lLoc := 1 to 10 do begin
                        if arrayRecFieldNoPar[lLoc] <> '' then begin
                            if Evaluate(FldNoLoc, arrayRecFieldNoPar[lLoc]) then begin
                                FldRefLoc := RecRefLoc.Field(FldNoLoc);
                                NewVorgangsNrLoc := Format(FldRefLoc.Value);
                                NeedUpdateLoc := SetValuetoArray(arrayCurrVorgangsNrLoc, kLoc, NewVorgangsNrLoc);
                                if not IsValueModifiedLoc then
                                    IsValueModifiedLoc := NeedUpdateLoc;
                                kLoc += 1;
                            end else begin
                                // ignore empty value
                            end;
                        end;
                    end;
                end;
                // *** Neue Vorgangsnummer definieren Ende

                if IsValueModifiedLoc then begin
                    for jLoc := 1 to kLoc do begin
                        ECMBridgeParamBuilderLoc.AddField(FieldNameVorgangPar, arrayCurrVorgangsNrLoc[jLoc], true, true, 0, false, 'String');
                    end;
                    ParameterUpdLoc := ECMBridgeParamBuilderLoc.GetParameterString();
                    ParameterNewLoc := ECMBridgeParamBuilderLoc.Update(ParameterLoc2, ParameterUpdLoc, true);
                    if QueryLoc.SetIndexValues(ParameterNewLoc) then begin
                        UpdateOkLoc := QueryLoc.Update;
                        if not UpdateOkLoc then begin
                            Error(ERROR002);
                            exit(false);
                        end;
                    end;
                end;
            end;
        end else begin
            Error(ERROR003);
        end;
        exit(BarcodeDocFouncLoc);
        // KVS001.mfe stop
    end;

    local procedure SetValuetoArray(var ReturnValueVar: array[1000] of Text; var iVar: Integer; NewValuePar: Text) NeedUpdate: Boolean
    var
        jLoc: Integer;
        ValueExistsLoc: Boolean;
    begin
        // KVS001.mfe start
        // Fill Returnvaluearray from function GetAlternativeValue
        NeedUpdate := false;
        if NewValuePar = '' then begin
            exit;
        end;
        ValueExistsLoc := false;
        for jLoc := 1 to iVar do begin
            if ReturnValueVar[jLoc] = NewValuePar then begin
                ValueExistsLoc := true;
            end;
        end;
        if (ValueExistsLoc = false) then begin
            iVar += 1;
            ReturnValueVar[iVar] := NewValuePar;
            NeedUpdate := true;
        end;
        // KVS001.mfe stop
    end;

    [Scope('Internal')]
    procedure GetDefaultFieldmapNo(ActionTypePar: Option Archive,"Query",Category; TableNamePar: Text[250]): Integer
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
    begin
        TableIDLoc := GetTableID(TableNamePar);
        FldMapHeadLoc.SetRange("Default Mapping", true);
        FldMapHeadLoc.SetRange(Disabled, false);
        FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
        FldMapHeadLoc.SetRange("Action Type", ActionTypePar);
        FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::Index);
        if FldMapHeadLoc.FindFirst then
            exit(FldMapHeadLoc."Entry No.");
    end;

    [Scope('Internal')]
    procedure InStreamToMemoryStream(inStreamPar: InStream; var memoryStreamVar: DotNet MemoryStream)
    var
        streamLoc: DotNet Stream;
    begin
        // 008.KVS/kh start
        streamLoc := inStreamPar;
        memoryStreamVar := memoryStreamVar.MemoryStream;
        streamLoc.CopyTo(memoryStreamVar);
        // 008.KVS/kh stop
    end;

    [Scope('Internal')]
    procedure "*********************Functions for Print Portal*********************"()
    begin
    end;

    [Scope('Internal')]
    procedure PerformFileNameMapping(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer) Filename: Text
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        FldMapLineLoc: Record "Fieldmapping Line";
        RecRefLoc: RecordRef;
        FldRefLoc: FieldRef;
        FldMapFunctionLoc: Record "Fieldmapping Function";
        ReturnValueLoc: array[1000] of Text;
    begin
        //KVS002.kha start
        TableIDLoc := GetTableID(TableNamePar);

        if FieldMapNoPar <> 0 then begin
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Entry No.", FieldMapNoPar);
            if FldMapHeadLoc.FindFirst then;
        end else begin
            FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
            FldMapHeadLoc.SetRange(Hide, false);
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
            FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::File);
            if not FldMapHeadLoc.FindSet then
                exit('');
        end;

        RecRefLoc.Open(TableIDLoc);
        RecRefLoc.SetPosition(RecPositionPar);
        if RecRefLoc.Get(RecRefLoc.RecordId) then;
        FldMapLineLoc.SetRange("Entry No.", FldMapHeadLoc."Entry No.");
        if FldMapLineLoc.FindSet then begin
            repeat
                if FldMapLineLoc."NAV Field No." = 0 then begin
                    if FldMapLineLoc."Alternative Value" <> '' then begin
                        if FldMapFunctionLoc.Get(FldMapLineLoc."Alternative Value", FldMapLineLoc."Schema Type") then begin
                            Clear(ReturnValueLoc);
                            FldMapFunctionLoc.GetAlternativeValue(FldMapHeadLoc."Entry No.",
                                                    TableIDLoc,
                                                    RecPositionPar,
                                                    FldMapHeadLoc."Action Object",
                                                    FldMapHeadLoc."Action Type",
                                                    '',
                                                    '',
                                                    ReturnValueLoc);
                            Filename += ReturnValueLoc[1];
                        end else
                            Filename += FldMapLineLoc."Alternative Value";
                    end;
                end
                else begin
                    FldRefLoc := RecRefLoc.Field(FldMapLineLoc."NAV Field No.");
                    if IsFlowField(FldMapLineLoc."Table ID", FldMapLineLoc."NAV Field No.") then
                        FldRefLoc.CalcField;
                    Filename += Format(FldRefLoc.Value);
                end;
            until FldMapLineLoc.Next = 0;
        end;
        //KVS002.kha stop
    end;

    [Scope('Internal')]
    procedure SetIndexFields(TableNamePar: Text[250]; RecPositionPar: Text[1024]; isChainedPrintingPar: Boolean; isPDFPar: Boolean; FieldMapNoPar: Integer; FileNamePar: Text[255]): Text[100]
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        FldMapLineLoc: Record "Fieldmapping Line";
        FldMapFunctionLoc: Record "Fieldmapping Function";
        ECMBridgeJobLoc: Record "ECMBridge Job";
        ECMBridgeIndexLoc: Record "ECMBridge Index";
        ECMBridgeLinkedDocLoc: Record "ECMBridge Linked Doc";
        TableIDLoc: Integer;
        LoopCountLoc: Integer;
        RecRefLoc: RecordRef;
        FldRefLoc: FieldRef;
        ReturnValueLoc: array[1000] of Text;
        FieldArrayLoc: array[4, 1024] of Text;
        OptionValueAsTextLoc: Text[250];
        DocTypeLoc: Text[250];
        RetValCountLoc: Integer;
        DocNoLoc: Text[20];
        DocDateLoc: Text[20];
    begin
        //016.HAG/kh start
        //die gesamte Funktion wurde nach SetIndexFieldsExt verschoben
        exit(SetIndexFieldsExt(TableNamePar, RecPositionPar, isChainedPrintingPar, isPDFPar, 0, 0, true));
        //016.HAG/kh end
    end;

    [Scope('Internal')]
    procedure SetIndexFieldsExt(TableNamePar: Text[250]; RecPositionPar: Text[1024]; isChainedPrintingPar: Boolean; isPDFPar: Boolean; FieldMapNoReportPar: Integer; FieldMapNoChainedPrintingPar: Integer; ShowHitlistChainedPrintingPar: Boolean): Text[100]
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        FldMapLineLoc: Record "Fieldmapping Line";
        FldMapFunctionLoc: Record "Fieldmapping Function";
        ECMBridgeJobLoc: Record "ECMBridge Job";
        ECMBridgeIndexLoc: Record "ECMBridge Index";
        ECMBridgeLinkedDocLoc: Record "ECMBridge Linked Doc";
        TableIDLoc: Integer;
        LoopCountLoc: Integer;
        RecRefLoc: RecordRef;
        FldRefLoc: FieldRef;
        ReturnValueLoc: array[1000] of Text;
        FieldArrayLoc: array[4, 1024] of Text;
        OptionValueAsTextLoc: Text[250];
        DocTypeLoc: Text[250];
        RetValCountLoc: Integer;
        DocNoLoc: Text[20];
        DocDateLoc: Text[20];
        varValue: Variant;
    begin
        // Check if Archive is active
        //InitECMBridge;
        ECMBridgeSetup.Get;
        TableIDLoc := GetTableID(TableNamePar);

        // Find Record
        RecRefLoc.Open(TableIDLoc);
        RecRefLoc.SetPosition(RecPositionPar);
        if RecRefLoc.Get(RecRefLoc.RecordId) then; // Check Error?

        // Find Fieldmapping
        //016.HAG/kh start
        if FieldMapNoReportPar = 0 then begin
            FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
            FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::Report);
            FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
            FldMapHeadLoc.SetRange(Disabled, false);
        end else begin
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Entry No.", FieldMapNoReportPar);
        end;
        //016.HAG/kh end

        if FldMapHeadLoc.FindSet then begin
            // Write new Job
            ECMBridgeJobLoc.Init;
            //005.HAG/kh start
            //ECMBridgeJobLoc.Company := COMPANYNAME;
            ECMBridgeJobLoc.Company := ECMBridgeSetup."Company Name";
            //005.HAG/kh end
            ECMBridgeJobLoc.DocumentID := GetUniqueID;
            //004.HAG/kh start
            ECMBridgeJobLoc.CreationDate := Today;
            ECMBridgeJobLoc.CreationTime := Time;
            ECMBridgeJobLoc.User := CopyStr(UserId, 1, 50);
            //004.HAG/kh end
            DocTypeLoc := FldMapHeadLoc.Schema;
            //002.HAG/kh start
            //IF (((TableIDLoc = DATABASE::"Sales Header") OR (TableIDLoc = DATABASE::"Purchase Header")) AND (FldMapHeadLoc."Action Type" = FldMapHeadLoc."Action Type"::Archive)) THEN
            if FldMapHeadLoc."Action Type" = FldMapHeadLoc."Action Type"::Archive then
                DocTypeLoc := GetDocType(RecRefLoc, FldMapHeadLoc.Schema, TableIDLoc, FldMapHeadLoc."Field No. Schema Extension");
            //002.HAG/kh end
            ECMBridgeJobLoc.Definition := DocTypeLoc;
            ECMBridgeJobLoc.FieldmappingNo := FldMapHeadLoc."Entry No.";
            ECMBridgeJobLoc.IsRevision := FldMapHeadLoc.Revision;
            //Set Flag for Multiple Archiving
            ECMBridgeJobLoc.MultipleArchiving := false;
            if FldMapHeadLoc."Multiple Archiving" = 0 then
                ECMBridgeJobLoc.MultipleArchiving := true;

            ECMBridgeJobLoc.Status := ECMBridgeJobLoc.Status::Created;
            ECMBridgeJobLoc."Table Name" := TableNamePar;
            ECMBridgeJobLoc."Record Position" := CopyStr(RecPositionPar, 1, 250);

            if isPDFPar then begin
                //Special für Protics, start
                //DocNoLoc := FORMAT(RecRefLoc.FIELD(3));
                //DocDateLoc := FORMAT(RecRefLoc.FIELD(99));
                //ECMBridgeJobLoc.PrintPath := ECMBridgeSetup.PrintPath + '\' + DocNoLoc + '_' + DocDateLoc + '.pdf';
                //Special für Protics, end
                //Special für Prego, start
                //ECMBridgeJobLoc.PrintPath := ECMBridgeSetup.PrintPath + '\DUP_' + GetUniqueID + '.pdf';
                //Special für Prego, end
                //024, start
                if FldMapHeadLoc."PDF Name Template" = '' then
                    ECMBridgeJobLoc.PrintPath := ECMBridgeSetup.PrintPath + '\' + GetUniqueID + '.pdf'
                else
                    if ECMBridgeSetup.PrintPath <> '' then
                        ECMBridgeJobLoc.PrintPath := ECMBridgeSetup.PrintPath + '\' + ResolvePdfNameTemplate(FldMapHeadLoc."PDF Name Template", RecRefLoc) + '.pdf'
                    else
                        ECMBridgeJobLoc.PrintPath := ResolvePdfNameTemplate(FldMapHeadLoc."PDF Name Template", RecRefLoc) + '.pdf'
                //024, end
            end else
                ECMBridgeJobLoc.PrintPath := '';
            ECMBridgeJobLoc.PrintAsPDF := isPDFPar;

            ECMBridgeJobLoc."Add Business Paper" := FldMapHeadLoc."Add Business Paper";
            ECMBridgeJobLoc."Business Paper Code" := FldMapHeadLoc."Business Paper Code";
            //015.HAG/kh start
            ECMBridgeJobLoc.ServerUrl := ECMBridgeSetup.URL;
            //015.HAG/kh end
            if ECMBridgeJobLoc.Insert then;

            // Write Job Index Lines
            Clear(FldMapLineLoc);
            FldMapLineLoc.SetRange("Entry No.", FldMapHeadLoc."Entry No.");
            if FldMapLineLoc.FindSet then begin
                LoopCountLoc := 1;
                repeat
                    FldMapLineLoc.CalcFields("Schema Field Name");

                    ECMBridgeIndexLoc.Init;
                    ECMBridgeIndexLoc.JobNo := ECMBridgeJobLoc."No.";
                    ECMBridgeIndexLoc.DMSFieldName := FldMapLineLoc."Schema Field Name";
                    ECMBridgeIndexLoc.LineNo := LoopCountLoc;

                    if FldMapLineLoc."NAV Field No." = 0 then begin
                        ECMBridgeIndexLoc.DMSFieldValue := FldMapLineLoc."Alternative Value";
                        if FldMapFunctionLoc.Get(FldMapLineLoc."Alternative Value", FldMapLineLoc."Schema Type") then begin
                            Clear(ReturnValueLoc);
                            FldMapFunctionLoc.GetAlternativeValue(FldMapHeadLoc."Entry No.",
                                                      TableIDLoc,
                                                      RecPositionPar,
                                                      FldMapHeadLoc."Action Object",
                                                      FldMapHeadLoc."Action Type",
                                                      '',
                                                      '',
                                                      ReturnValueLoc);

                            //029.KVS/kh, start
                            for RetValCountLoc := 1 to 1000 do
                                if ((RetValCountLoc = 1) and (FldMapHeadLoc."Action Type" = FldMapHeadLoc."Action Type"::Archive)) or (ReturnValueLoc[RetValCountLoc] <> '') then begin
                                    //029.KVS/kh, end
                                    ECMBridgeIndexLoc.LineNo := LoopCountLoc;
                                    ECMBridgeIndexLoc.DMSFieldValue := ReturnValueLoc[RetValCountLoc];
                                    ECMBridgeIndexLoc.IsFilter := FldMapLineLoc.IsKeyField;
                                    if ECMBridgeIndexLoc.Insert then;
                                    LoopCountLoc += 1;
                                end;
                        end else begin
                            if ECMBridgeIndexLoc.Insert then;
                            LoopCountLoc += 1;
                        end;
                    end else begin
                        FldRefLoc := RecRefLoc.Field(FldMapLineLoc."NAV Field No.");
                        if IsFlowField(FldMapLineLoc."Table ID", FldMapLineLoc."NAV Field No.") then
                            FldRefLoc.CalcField;

                        OptionValueAsTextLoc := GetOptionValue(RecRefLoc.Number, FldRefLoc.Number, RecRefLoc.GetPosition(false));
                        //019.HAG/kh start
                        if OptionValueAsTextLoc <> '' then
                            ECMBridgeIndexLoc.DMSFieldValue := OptionValueAsTextLoc
                        else begin
                            varValue := FldRefLoc.Value;
                            //023 start
                            if varValue.IsDate then
                                ECMBridgeIndexLoc.DMSFieldValue := NormalizeDate(varValue)
                            else
                                if varValue.IsDecimal then
                                    ECMBridgeIndexLoc.DMSFieldValue := Format(varValue, 0, 1)
                                //023 end
                                else
                                    ECMBridgeIndexLoc.DMSFieldValue := Format(FldRefLoc.Value);
                        end;
                        //        ELSE
                        //          ECMBridgeIndexLoc.DMSFieldValue := FORMAT(FldRefLoc.VALUE);
                        //019.HAG/kh end
                        ECMBridgeIndexLoc.IsFilter := FldMapLineLoc.IsKeyField;
                        //KVS005.kha start
                        //        IF ECMBridgeIndexLoc.INSERT THEN;
                        if ECMBridgeIndexLoc.DMSFieldValue <> '' then begin
                            if ECMBridgeIndexLoc.Insert then;
                        end;
                        //KVS005.kha end
                        LoopCountLoc += 1;
                    end;
                until FldMapLineLoc.Next = 0;
                Commit;
            end;
            if isChainedPrintingPar then begin
                SearchLinkedDocs(TableIDLoc, ECMBridgeJobLoc."No.", RecPositionPar, FieldMapNoChainedPrintingPar, ShowHitlistChainedPrintingPar);
                exit(GetDocID(TableNamePar, RecPositionPar));
            end else
                //021.HAG/kh start
                //    IF isPDFPar THEN
                //      EXIT('¿~#LP2#~¿' + FORMAT(ECMBridgeJobLoc.DocumentID))
                //    ELSE
                //      EXIT('¿~#LP0#~¿' + FORMAT(ECMBridgeJobLoc.DocumentID));
                if isPDFPar then
                    exit('¿~#' + ECMBridgeSetup.DatabaseCode + '2#~¿' + Format(ECMBridgeJobLoc.DocumentID))
                else
                    exit('¿~#' + ECMBridgeSetup.DatabaseCode + '0#~¿' + Format(ECMBridgeJobLoc.DocumentID));
            //021.HAG/kh end
        end;
    end;

    [Scope('Internal')]
    procedure SetIndexFieldsDirectAccess(TableIdPar: Integer; RecPositionPar: Text[1024]; FieldMapNoPar: Integer): Text[100]
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        FldMapLineLoc: Record "Fieldmapping Line";
        FldMapFunctionLoc: Record "Fieldmapping Function";
        ECMBridgeJobLoc: Record "ECMBridge Job";
        ECMBridgeIndexLoc: Record "ECMBridge Index";
        ECMBridgeLinkedDocLoc: Record "ECMBridge Linked Doc";
        LoopCountLoc: Integer;
        RecRefLoc: RecordRef;
        FldRefLoc: FieldRef;
        ReturnValueLoc: Variant;
        FieldArrayLoc: array[4, 1024] of Variant;
        OptionValueAsTextLoc: Text[250];
        DocTypeLoc: Text[250];
        RetValCountLoc: Integer;
        DocNoLoc: Text[20];
        DocDateLoc: Text[20];
    begin
        ECMBridgeSetup.Get;
        // Find Record
        RecRefLoc.Open(TableIdPar);
        RecRefLoc.SetPosition(RecPositionPar);
        if RecRefLoc.Get(RecRefLoc.RecordId) then; // Check Error?

        // Find Fieldmapping
        FldMapHeadLoc.SetRange("Entry No.", FieldMapNoPar);
        if FldMapHeadLoc.FindSet then begin
            // Write new Job
            ECMBridgeJobLoc.Init;
            ECMBridgeJobLoc.Company := ECMBridgeSetup."Company Name";
            ECMBridgeJobLoc.DocumentID := GetUniqueID;
            ECMBridgeJobLoc.CreationDate := Today;
            ECMBridgeJobLoc.CreationTime := Time;
            ECMBridgeJobLoc.User := CopyStr(UserId, 1, 50);
            ECMBridgeJobLoc.Definition := FldMapHeadLoc.Schema;
            ECMBridgeJobLoc.FieldmappingNo := FldMapHeadLoc."Entry No.";
            ECMBridgeJobLoc.IsRevision := FldMapHeadLoc.Revision;
            ECMBridgeJobLoc.MultipleArchiving := false;
            if FldMapHeadLoc."Multiple Archiving" = 0 then
                ECMBridgeJobLoc.MultipleArchiving := true;
            ECMBridgeJobLoc.Status := ECMBridgeJobLoc.Status::Created;
            ECMBridgeJobLoc."Table Name" := RecRefLoc.Name;
            ECMBridgeJobLoc."Record Position" := CopyStr(RecPositionPar, 1, 250);
            ECMBridgeJobLoc.PrintPath := '';
            ECMBridgeJobLoc.PrintAsPDF := false;
            ECMBridgeJobLoc."Add Business Paper" := FldMapHeadLoc."Add Business Paper";
            ECMBridgeJobLoc."Business Paper Code" := FldMapHeadLoc."Business Paper Code";
            if ECMBridgeJobLoc.Insert then;

            // Write Job Index Lines
            Clear(FldMapLineLoc);
            FldMapLineLoc.SetRange("Entry No.", FldMapHeadLoc."Entry No.");
            if FldMapLineLoc.FindSet then begin
                LoopCountLoc := 1;
                repeat
                    FldMapLineLoc.CalcFields("Schema Field Name");
                    ECMBridgeIndexLoc.Init;
                    ECMBridgeIndexLoc.JobNo := ECMBridgeJobLoc."No.";
                    ECMBridgeIndexLoc.DMSFieldName := FldMapLineLoc."Schema Field Name";
                    ECMBridgeIndexLoc.LineNo := LoopCountLoc;

                    if FldMapLineLoc."NAV Field No." = 0 then begin
                        ECMBridgeIndexLoc.DMSFieldValue := FldMapLineLoc."Alternative Value";
                        if FldMapFunctionLoc.Get(FldMapLineLoc."Alternative Value", FldMapLineLoc."Schema Type") then begin
                            Clear(ReturnValueLoc);
                            FldMapFunctionLoc.GetAlternativeValueDA(FldMapHeadLoc."Entry No.",
                                                      TableIdPar,
                                                      RecPositionPar,
                                                      FldMapHeadLoc."Action Object",
                                                      FldMapHeadLoc."Action Type",
                                                      '',
                                                      '',
                                                      FieldArrayLoc,
                                                      LoopCountLoc,
                                                      ReturnValueLoc);

                            if Format(ReturnValueLoc) <> '' then begin
                                ECMBridgeIndexLoc.LineNo := LoopCountLoc;
                                ECMBridgeIndexLoc.DMSFieldValue := ReturnValueLoc;
                                ECMBridgeIndexLoc.IsFilter := FldMapLineLoc.IsKeyField;
                                if ECMBridgeIndexLoc.Insert then;
                                LoopCountLoc += 1;
                            end;
                        end else begin
                            if ECMBridgeIndexLoc.Insert then;
                            LoopCountLoc += 1;
                        end;
                    end else begin
                        FldRefLoc := RecRefLoc.Field(FldMapLineLoc."NAV Field No.");
                        if IsFlowField(FldMapLineLoc."Table ID", FldMapLineLoc."NAV Field No.") then
                            FldRefLoc.CalcField;

                        OptionValueAsTextLoc := GetOptionValue(RecRefLoc.Number, FldRefLoc.Number, RecRefLoc.GetPosition(false));
                        if OptionValueAsTextLoc <> '' then
                            ECMBridgeIndexLoc.DMSFieldValue := OptionValueAsTextLoc
                        else
                            ECMBridgeIndexLoc.DMSFieldValue := Format(FldRefLoc.Value);
                        ECMBridgeIndexLoc.IsFilter := FldMapLineLoc.IsKeyField;
                        if ECMBridgeIndexLoc.Insert then;
                        LoopCountLoc += 1;
                    end;
                until FldMapLineLoc.Next = 0;
                Commit;
            end;
            exit(Format(ECMBridgeJobLoc.DocumentID));
        end;
    end;

    [Scope('Internal')]
    procedure SearchLinkedDocs(TableIDPar: Integer; JobNoPar: Integer; RecPositionPar: Text[1024]; FieldMapNoChainedPrintingPar: Integer; ShowHitlistChainedPrintingPar: Boolean)
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        RecRefLoc: RecordRef;
        FldRefLoc: FieldRef;
        CategoryLoc: Text[1024];
        QueryParamsLoc: Text;
        HitlistByButtonLoc: Page HitlistByButton;
        [RunOnClient]
        QueryLoc: DotNet Query;
        HitCountLoc: Integer;
        ECMBridgeLinkedDocLoc: Record "ECMBridge Linked Doc";
        ECMBridgeLinkedDocLoc2: Record "ECMBridge Linked Doc";
        iLoc: Integer;
    begin
        CategoryLoc := '';
        RecRefLoc.Open(TableIDPar);
        RecRefLoc.SetPosition(RecPositionPar);
        if RecRefLoc.Get(RecRefLoc.RecordId) then;

        //Find Fieldmapping
        //016.HAG/kh start
        if FieldMapNoChainedPrintingPar = 0 then begin
            FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Query);
            FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::Report);
            FldMapHeadLoc.SetRange("Table ID", TableIDPar);
            FldMapHeadLoc.SetRange(Disabled, false);
        end else begin
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Entry No.", FieldMapNoChainedPrintingPar);
        end;
        //016.HAG/kh end
        if FldMapHeadLoc.FindSet then begin
            QueryParamsLoc := StartArchiveOrQuery(TableIDPar, FldMapHeadLoc, RecPositionPar, CategoryLoc);
            //016.HAG/kh start
            if ShowHitlistChainedPrintingPar then begin
                HitlistByButtonLoc.InitECMBridgeQueryParams(QueryParamsLoc, JobNoPar, true, '');
                HitlistByButtonLoc.RunModal;
            end else begin
                //026.HAG/kh start
                //QueryLoc := QueryLoc.Query;
                QueryLoc := QueryLoc.Query(ClientSession);
                //026.HAG/kh end
                QueryLoc.SetFieldValues(QueryParamsLoc);
                HitCountLoc := QueryLoc.Search();
                if HitCountLoc > 0 then begin
                    ECMBridgeLinkedDocLoc.Init;
                    ECMBridgeLinkedDocLoc2.SetRange(JobNo, JobNoPar);
                    if ECMBridgeLinkedDocLoc2.FindLast then
                        ECMBridgeLinkedDocLoc.LineNo := ECMBridgeLinkedDocLoc2.LineNo
                    else begin
                        ECMBridgeLinkedDocLoc.LineNo := 0;
                        repeat
                            ECMBridgeLinkedDocLoc.JobNo := JobNoPar;
                            ECMBridgeLinkedDocLoc.LineNo += 10000;
                            ECMBridgeLinkedDocLoc.Type := ECMBridgeLinkedDocLoc.Type::DMS;
                            ECMBridgeLinkedDocLoc.ID := QueryLoc.GetValue('$Id');
                            ECMBridgeLinkedDocLoc.Insert;
                        until QueryLoc.Next = false;
                    end;
                end;
            end;
            //016.HAG/kh end
        end;
    end;

    [Scope('Internal')]
    procedure SetLinkedDocs(JobNoPar: Integer; SelectedDocsArrayPar: DotNet Array)
    var
        ECMBridgeLinkedDocLoc: Record "ECMBridge Linked Doc";
        ECMBridgeLinkedDocLoc2: Record "ECMBridge Linked Doc";
        LengthLoc: Integer;
        iLoc: Integer;
    begin
        InitECMBridge;
        LengthLoc := SelectedDocsArrayPar.Length - 1;
        ECMBridgeLinkedDocLoc2.SetRange(JobNo, JobNoPar);
        if ECMBridgeLinkedDocLoc2.FindLast then
            ECMBridgeLinkedDocLoc.LineNo := ECMBridgeLinkedDocLoc2.LineNo
        else
            ECMBridgeLinkedDocLoc.LineNo := 0;

        ECMBridgeLinkedDocLoc.Init;
        for iLoc := 0 to LengthLoc do begin
            ECMBridgeLinkedDocLoc.JobNo := JobNoPar;
            ECMBridgeLinkedDocLoc.LineNo += 10000;
            ECMBridgeLinkedDocLoc.Type := ECMBridgeLinkedDocLoc.Type::DMS;
            ECMBridgeLinkedDocLoc.ID := SelectedDocsArrayPar.GetValue(iLoc);
            ECMBridgeLinkedDocLoc.Insert;
        end;
    end;

    [Scope('Internal')]
    procedure GetDocID(TableNamePar: Text[250]; RecPositionPar: Text[1024]): Text
    var
        ECMBridgeJobLoc: Record "ECMBridge Job";
        ECMBridgeLinkedDocLoc: Record "ECMBridge Linked Doc";
    begin
        //021.HAG/kh, start
        ECMBridgeSetup.Get;
        //021.HAG/kh, end
        ECMBridgeJobLoc.SetRange("Table Name", TableNamePar);
        ECMBridgeJobLoc.SetRange("Record Position", CopyStr(RecPositionPar, 1, 250));
        if ECMBridgeJobLoc.FindLast then begin
            ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
            if ECMBridgeLinkedDocLoc.FindFirst then begin
                //021.HAG/kh, start
                //    IF ECMBridgeJobLoc.PrintAsPDF THEN
                //      EXIT('¿~#LP3#~¿' + FORMAT(ECMBridgeJobLoc.DocumentID))
                //    ELSE
                //      EXIT('¿~#LP1#~¿' + FORMAT(ECMBridgeJobLoc.DocumentID));
                //    END ELSE
                //    IF ECMBridgeJobLoc.PrintAsPDF THEN
                //      EXIT('¿~#LP2#~¿' + FORMAT(ECMBridgeJobLoc.DocumentID))
                //    ELSE
                //      EXIT('¿~#LP0#~¿' + FORMAT(ECMBridgeJobLoc.DocumentID));
                if ECMBridgeJobLoc.PrintAsPDF then
                    exit('¿~#' + ECMBridgeSetup.DatabaseCode + '3#~¿' + Format(ECMBridgeJobLoc.DocumentID))
                else
                    exit('¿~#' + ECMBridgeSetup.DatabaseCode + '1#~¿' + Format(ECMBridgeJobLoc.DocumentID));
            end else
                if ECMBridgeJobLoc.PrintAsPDF then
                    exit('¿~#' + ECMBridgeSetup.DatabaseCode + '2#~¿' + Format(ECMBridgeJobLoc.DocumentID))
                else
                    exit('¿~#' + ECMBridgeSetup.DatabaseCode + '0#~¿' + Format(ECMBridgeJobLoc.DocumentID));
            //021.HAG/kh, end
        end;
    end;

    local procedure GetUniqueID(): Text[40]
    begin
        exit(DelChr(CreateGuid, '=', '{-}'));
    end;

    [Scope('Internal')]
    procedure GetOptionValue(TableIDPar: Integer; FieldIDPar: Integer; RecPositionPar: Text[1024]) OptionText: Text[250]
    var
        RecRefLoc: RecordRef;
        FldRefLoc: FieldRef;
        FieldLoc: Record "Field";
        TempTextLoc: Text[250];
        TempIntegerLoc: Integer;
    begin
        if FieldLoc.Get(TableIDPar, FieldIDPar) then
            if FieldLoc.Type = FieldLoc.Type::Option then begin
                RecRefLoc.Open(TableIDPar);
                RecRefLoc.SetPosition(RecPositionPar);
                RecRefLoc.Get(RecRefLoc.RecordId);
                FldRefLoc := RecRefLoc.Field(FieldIDPar);
                TempIntegerLoc := FldRefLoc.Value;
                TempIntegerLoc += 1;
                TempTextLoc := FldRefLoc.OptionCaption;
                OptionText := SelectStr(TempIntegerLoc, TempTextLoc);
                exit(OptionText);
            end else
                exit('')
        else
            Error(Text0004, FieldIDPar, TableIDPar);
    end;

    local procedure NormalizeDate(date: Date): Text[10]
    var
        day: Text[10];
        month: Text[10];
        year: Text[10];
        varDate: Date;
    begin
        //025.HAG/kh start
        if date = 0D then
            exit('');
        //025.HAG/kh end
        //019.HAG/kh start
        day := Format(Date2DMY(date, 1));
        if StrLen(day) < 2 then
            day := '0' + day;
        month := Format(Date2DMY(date, 2));
        if StrLen(month) < 2 then
            month := '0' + month;
        year := Format(Date2DMY(date, 3));
        exit(day + '.' + month + '.' + year);
        //019.HAG/kh end
    end;

    local procedure ResolvePdfNameTemplate(TemplatePar: Text[250]; RecRefPar: RecordRef): Text[250]
    var
        nameLoc: Text[250];
        templateLoc: Text[250];
        escapePosLoc: Integer;
        fieldIdLoc: Text[250];
        fieldValueLoc: Text[250];
        fieldNoLoc: Integer;
    begin
        templateLoc := TemplatePar;
        while StrLen(templateLoc) > 0 do begin
            escapePosLoc := StrPos(templateLoc, '%');
            if escapePosLoc > 0 then begin
                if escapePosLoc > 1 then
                    nameLoc += CopyStr(templateLoc, 1, escapePosLoc - 1);
                templateLoc := CopyStr(templateLoc, escapePosLoc + 1);
                escapePosLoc := StrPos(templateLoc, '%'); // evtl. fehlendes % absichern
                fieldIdLoc := CopyStr(templateLoc, 1, escapePosLoc - 1);
                templateLoc := CopyStr(templateLoc, escapePosLoc + 1);
                if fieldIdLoc = 'UID' then
                    fieldValueLoc := GetUniqueID
                else begin
                    Evaluate(fieldNoLoc, fieldIdLoc);
                    fieldValueLoc := Format(RecRefPar.Field(fieldNoLoc));
                end;
                nameLoc += fieldValueLoc;
            end else begin
                nameLoc += templateLoc;
                templateLoc := '';
            end;
        end;
        exit(nameLoc);
    end;

    [Scope('Internal')]
    procedure "*********************Functions for SAPERION Direct Access*********************"()
    begin
    end;

    [Scope('Internal')]
    procedure InitDirectAccess(): Boolean
    var
        ResultLoc: Boolean;
    begin
        //013.HAG/kh start
        if not DirectAccessActive then
            exit(false);
        ECMBridgeSetup.TestField(License);
        ECMBridgeSetup.TestField("Data Separator");
        Saperion := Saperion.EcmBridgeSaperion;
        Saperion.Cleanup;
        Saperion.ParameterSeparator(ECMBridgeSetup."Data Separator");
        ResultLoc := Saperion.SetCommand('unlock', ECMBridgeSetup.License);
        if not ResultLoc then begin
            Error(Text0031);
            exit(false);
        end;
        if ECMBridgeSetup."Hide Structure Window" then
            Saperion.SetCommand('hidestructwindow', 'true')
        else
            Saperion.SetCommand('hidestructwindow', 'false');
        Saperion.SetCommand('useexistingsession', 'true');
        exit(true);
        //013.HAG/kh end
    end;

    [Scope('Internal')]
    procedure DirectAccessActive(): Boolean
    begin
        //013.HAG/kh start
        if not ECMBridgeSetup.Get then
            exit(false);
        exit(ECMBridgeSetup."SAPERION Direct Access Active");
        //013.HAG/kh end
    end;

    [Scope('Internal')]
    procedure GetSaperionSetup()
    begin

        if not Confirm(Text0009, true) then
            exit;
        InitDirectAccess;
        Window.Open('#1###################################\' +
                    '@2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
        BuildDDCList;
        BuildDDCFieldList;
        BuildMaskList;
        Window.Close;
    end;

    [Scope('Internal')]
    procedure BuildDDCList()
    var
        ECMBridgeDefLoc: Record "ECMBridge Schema";
        iLoc: Integer;
        NoOfDatabasesLoc: Integer;
    begin
        //013.HAG/kh start
        ECMBridgeDefLoc.SetRange("Schema Type", ECMBridgeDefLoc."Schema Type"::SAPERION);
        ECMBridgeDefLoc.DeleteAll;
        Window.Update(1, Text0006);

        NoOfDatabasesLoc := Saperion.SetCommand('DatabaseCount', '');
        if NoOfDatabasesLoc > 0 then begin
            for iLoc := 1 to NoOfDatabasesLoc do begin
                Window.Update(2, Round(iLoc / NoOfDatabasesLoc * 10000, 1));
                ECMBridgeDefLoc.Init;
                ECMBridgeDefLoc."Schema Type" := ECMBridgeDefLoc."Schema Type"::SAPERION;
                ECMBridgeDefLoc.Name := Saperion.SetCommand('GetDDCName', iLoc);
                if not ECMBridgeDefLoc.Insert then
                    ECMBridgeDefLoc.Modify;
            end;
        end;
        //013.HAG/kh end
    end;

    [Scope('Internal')]
    procedure BuildDDCFieldList()
    var
        ECMBridgeDefLoc: Record "ECMBridge Schema";
        ECMBridgeFieldLoc: Record "ECMBridge Schema Field";
        NoOfFieldsLoc: Integer;
        iLoc: Integer;
        i2Loc: Integer;
    begin
        //013.HAG/kh start
        ECMBridgeFieldLoc.SetRange("Schema Type", ECMBridgeDefLoc."Schema Type"::SAPERION);
        ECMBridgeFieldLoc.DeleteAll;

        ECMBridgeDefLoc.SetRange("Schema Type", ECMBridgeDefLoc."Schema Type"::SAPERION);
        if ECMBridgeDefLoc.FindSet then begin
            repeat
                Window.Update(1, Text0007 + ':' + ECMBridgeDefLoc.Name);
                iLoc := 1;
                Saperion.SetCommand('Definition', ECMBridgeDefLoc.Name);
                NoOfFieldsLoc := Saperion.SetCommand('DDCFieldCount', '');
                for i2Loc := 1 to NoOfFieldsLoc do begin
                    Window.Update(2, Round(iLoc / NoOfFieldsLoc * 10000, 1));
                    ECMBridgeFieldLoc.Init;
                    ECMBridgeFieldLoc."Schema Type" := ECMBridgeDefLoc."Schema Type"::SAPERION;
                    ECMBridgeFieldLoc."Schema Name" := ECMBridgeDefLoc.Name;
                    ECMBridgeFieldLoc."No." := i2Loc;
                    ECMBridgeFieldLoc.Name := Saperion.SetCommand('DDCFieldName', i2Loc);
                    ECMBridgeFieldLoc.Type := Saperion.SetCommand('DDCFieldType', i2Loc);
                    ECMBridgeFieldLoc."Has Lookup Table" := Saperion.SetCommand('DDCFieldHasLookup', i2Loc);
                    ECMBridgeFieldLoc.Index := Saperion.SetCommand('DDCFieldIsIndex', i2Loc);
                    ECMBridgeFieldLoc.Mandatory := Saperion.SetCommand('DDCFieldIsMandatory', i2Loc);
                    ECMBridgeFieldLoc."Multi Value" := Saperion.SetCommand('DDCFieldIsMultivalue', i2Loc);
                    ECMBridgeFieldLoc.Unique := Saperion.SetCommand('DDCFieldIsUnique', i2Loc);
                    ECMBridgeFieldLoc.Length := Saperion.SetCommand('DDCFieldLength', i2Loc);
                    ECMBridgeFieldLoc."Lookup Table" := Saperion.SetCommand('DDCFieldLookupTable', i2Loc);
                    ECMBridgeFieldLoc."Lookup Table FIeld" := Saperion.SetCommand('DDCFieldLookupTableField', i2Loc);
                    ECMBridgeFieldLoc."Lookup Table Is Direct" := Saperion.SetCommand('DDCFieldLookupTableIsDirect', i2Loc);
                    ECMBridgeFieldLoc."Multi Value Separators" := Saperion.SetCommand('DDCFieldMultivalueSeparators', i2Loc);
                    ECMBridgeFieldLoc."Lookup Table Mask" := Saperion.SetCommand('DDCFieldLookupTableMask', i2Loc);
                    if not ECMBridgeFieldLoc.Insert then
                        ECMBridgeFieldLoc.Modify;
                    iLoc += 1;
                end;
                ECMBridgeDefLoc."Number Of Fields" := NoOfFieldsLoc;
                ECMBridgeDefLoc.Modify;
            until ECMBridgeDefLoc.Next = 0;
        end;
        //013.HAG/kh end
    end;

    [Scope('Internal')]
    procedure BuildMaskList()
    var
        DefinitionLoc: Record "ECMBridge Schema";
        MaskLoc: Record Mask;
        iLoc: Integer;
        NoOfEntriesLoc: Integer;
    begin
        //013.HAG/kh start
        MaskLoc.DeleteAll;
        DefinitionLoc.SetRange("Schema Type", DefinitionLoc."Schema Type"::SAPERION);
        if DefinitionLoc.FindSet then begin
            repeat
                Window.Update(1, Text0008 + ':' + DefinitionLoc.Name);
                Saperion.SetCommand('definition', DefinitionLoc.Name);
                NoOfEntriesLoc := Saperion.SetCommand('MaskCount', '');
                for iLoc := 1 to NoOfEntriesLoc do begin
                    Window.Update(2, Round(iLoc / NoOfEntriesLoc * 10000, 1));
                    MaskLoc.Init;
                    MaskLoc."DDC Name" := DefinitionLoc.Name;
                    MaskLoc.Name := Saperion.SetCommand('GetMaskName', iLoc);
                    MaskLoc.Type := Saperion.SetCommand('GetMaskType', iLoc);
                    if not MaskLoc.Insert then
                        MaskLoc.Modify;
                end;
            until DefinitionLoc.Next = 0;
        end;
        //013.HAG/kh, end
    end;

    [Scope('Internal')]
    procedure DeleteDocument(Uid: Text[250]): Boolean
    begin
        //013.HAG/kh, start
        InitDirectAccess;
        exit(Saperion.SetCommand('deletedocument', Uid));
        //013.HAG/kh, end
    end;

    [Scope('Internal')]
    procedure FindBarcode(var FieldArray: array[4, 1024] of Variant; FieldCount: Integer): Text[50]
    var
        UidLoc: Text[50];
        iLoc: Integer;
        HitlistCountLoc: Integer;
    begin
        //013.HAG/kh, start
        ECMBridgeSetup.Get;
        for iLoc := 1 to FieldCount do begin
            if UpperCase(Format(FieldArray[2, iLoc])) = 'SCANBARCODE' then begin
                Saperion.SetCommand('addindexfield', Format(FieldArray[2, iLoc]) + ECMBridgeSetup."Data Separator" +
                                                    Format(FieldArray[1, iLoc]) + ECMBridgeSetup."Data Separator" +
                                                    Format(FieldArray[4, iLoc]));
                Saperion.SetCommand('query', '');
                HitlistCountLoc := Saperion.SetCommand('hitlistcount', '');
                if HitlistCountLoc > 0 then begin
                    UidLoc := Saperion.SetCommand('getentry', '1');
                    Saperion.SetCommand('addproperty', '' + ECMBridgeSetup."Data Separator" +
                                      'Navisionstatus' + ECMBridgeSetup."Data Separator" +
                                      'true' + ECMBridgeSetup."Data Separator" + '100');
                    Saperion.SetCommand('addproperty', '' + ECMBridgeSetup."Data Separator" +
                                      'SVRevComment' + ECMBridgeSetup."Data Separator" +
                                      'true' + ECMBridgeSetup."Data Separator" + 'Nachindexierung');
                    exit(UidLoc);
                end;
            end;
        end;
        exit('');
        //013.HAG/kh, end
    end;

    [Scope('Internal')]
    procedure FindDirect(var FieldArray: array[4, 1024] of Variant; FieldCount: Integer): Text[50]
    var
        UidLoc: Text[50];
        iLoc: Integer;
        HitlistCountLoc: Integer;
        SuchenLoc: Boolean;
    begin
        //013.HAG/kh, start
        ECMBridgeSetup.Get;
        UidLoc := '';
        SuchenLoc := false;
        Saperion.SetCommand('deleteindexfields', '');
        for iLoc := 1 to FieldCount do begin
            if (Format(FieldArray[3, iLoc]) = Format(true)) and (StrLen(Format(FieldArray[1, iLoc])) > 0) then begin
                Saperion.SetCommand('addindexfield', Format(FieldArray[2, iLoc]) + ECMBridgeSetup."Data Separator" +
                                                    Format(FieldArray[1, iLoc]) + ECMBridgeSetup."Data Separator" +
                                                    Format(FieldArray[4, iLoc]));
                SuchenLoc := true;
            end;
        end;
        if SuchenLoc then begin
            Saperion.SetCommand('query', '');
            HitlistCountLoc := Saperion.SetCommand('hitlistcount', '');
            if HitlistCountLoc > 0 then begin
                UidLoc := Saperion.SetCommand('getentry', '1');
                exit(UidLoc);
            end;
        end;
        exit('');
        //013.HAG/kh, end
    end;

    [Scope('Internal')]
    procedure FindDirectDelayed(var FieldArray: array[4, 1024] of Variant; FieldCount: Integer): Text[50]
    var
        iLoc: Integer;
        SuchenLoc: Boolean;
    begin
        //013.HAG/kh, start
        ECMBridgeSetup.Get;
        SqlCond := '';
        SuchenLoc := false;
        Saperion.SetCommand('deleteindexfields', '');
        for iLoc := 1 to FieldCount do begin
            if (Format(FieldArray[3, iLoc]) = Format(true)) and (StrLen(Format(FieldArray[1, iLoc])) > 0) then begin
                Saperion.SetCommand('addindexfield', Format(FieldArray[2, iLoc]) + ECMBridgeSetup."Data Separator" +
                                                    Format(FieldArray[1, iLoc]) + ECMBridgeSetup."Data Separator" +
                                                    Format(FieldArray[4, iLoc]));
                SuchenLoc := true;
            end;
        end;
        if SuchenLoc then begin
            SqlCond := Saperion.SetCommand('buildsqlcond', '');
            exit(SqlCond);
        end;
        exit('');
        //013.HAG/kh, end
    end;

    [Scope('Internal')]
    procedure GetActualBarcode() ActualBarcode: Code[40]
    var
        NoSeriesMgmt: Codeunit NoSeriesManagement;
        CodeDummy: Code[20];
    begin
        //013.HAG/kh, start
        NoSeriesMgmt.InitSeries(GetNoSeriesCode, '', Today, ActualBarcode, CodeDummy);
        //013.HAG/kh, end
    end;

    [Scope('Internal')]
    procedure GetNoSeriesCode(): Code[20]
    begin
        //013.HAG/kh, start
        ECMBridgeSetup.Get;
        ECMBridgeSetup.TestField("Barcode Nos.");
        exit(ECMBridgeSetup."Barcode Nos.");
        //013.HAG/kh, end
    end;

    [Scope('Internal')]
    procedure GetDocNo() DocNo: Code[20]
    var
        NoSeriesMgmt: Codeunit NoSeriesManagement;
        CodeDummy: Code[20];
    begin
        //013.HAG/kh, start
        ECMBridgeSetup.Get;
        ECMBridgeSetup.TestField("Document Nos.");
        NoSeriesMgmt.InitSeries(ECMBridgeSetup."Document Nos.", '', Today, DocNo, CodeDummy);
        Commit;
        //013.HAG/kh, end
    end;

    [Scope('Internal')]
    procedure PrintDocument(Uid: Text[1024]): Boolean
    var
        Printer: Record Printer;
    begin
        //013.HAG/kh, start
        ECMBridgeSetup.Get;
        InitDirectAccess;

        if ECMBridgeSetup."Saperion Printer" = '' then begin
            if PAGE.RunModal(356, Printer) = ACTION::LookupOK then begin
                ECMBridgeSetup."Saperion Printer" := Printer.Name;
            end;
            if ECMBridgeSetup."Saperion Printer" = '' then begin
                Message('Kein Saperion Drucker definiert');
                exit(false);
            end;
        end;

        exit(Saperion.SetCommand('printdocument', Uid + ECMBridgeSetup."Data Separator" +
              ECMBridgeSetup."Saperion Printer" + ECMBridgeSetup."Data Separator" + '0' +
              ECMBridgeSetup."Data Separator" + 'C1,SN'));
        //013.HAG/kh, end
    end;

    [Scope('Internal')]
    procedure ReadArchive(FldMapHead: Record "Fieldmapping Header"; var FieldArray: array[4, 1024] of Variant; FieldCount: Integer; var Document: Record "ECMBridge Document"; Filename: Text[1024]): Boolean
    var
        UidLoc: Text[50];
        loopCountLoc: Integer;
        NoOfFieldsLoc: Integer;
        iLoc: Integer;
        TempInt: Integer;
        SubExistsLoc: Integer;
        SubDocsLoc: Integer;
    begin
        ECMBridgeSetup.Get;
        InitDirectAccess;
        Saperion.SetCommand('definition', FldMapHead.Schema);
        if FldMapHead."Action Object" = FldMapHead."Action Object"::"Show Document" then
            Saperion.SetCommand('querymaskname', '')
        else
            Saperion.SetCommand('querymaskname', FldMapHead.Mask);

        if FieldCount > 0 then
            for iLoc := 1 to FieldCount do
                Saperion.SetCommand('addindexfield', Format(FieldArray[2, iLoc]) + ECMBridgeSetup."Data Separator" +
                                    Format(FieldArray[1, iLoc]) + ECMBridgeSetup."Data Separator" + Format(FieldArray[4, iLoc]));
        if FldMapHead."Cursor Export" then
            Saperion.SetCommand('query', FldMapHead.Filename + ECMBridgeSetup."Data Separator" +
                                      Format(FldMapHead.Mode) + ECMBridgeSetup."Data Separator" +
                                      TrueFalse(FldMapHead."Only Search Data") + ECMBridgeSetup."Data Separator" +
                                      FldMapHead."Query Mask" + ECMBridgeSetup."Data Separator" +
                                      TrueFalse(FldMapHead."Use MediaData"))
        else
            Saperion.SetCommand('query', '');

        if (FldMapHead.Mask = '') or (FldMapHead."Action Object" = FldMapHead."Action Object"::"Show Document") then begin
            if FldMapHead."Action Object" = FldMapHead."Action Object"::Index then begin
                Evaluate(TempInt, Format(Saperion.SetCommand('hitlistcount', '')));
                for loopCountLoc := 1 to TempInt do begin
                    Saperion.SetCommand('deleteindexfields', '');
                    UidLoc := Saperion.SetCommand('getentry', loopCountLoc);
                    NoOfFieldsLoc := Saperion.SetCommand('fillindexfields', UidLoc);
                    for iLoc := 1 to NoOfFieldsLoc do begin
                        Document.Init;
                        Document.UID := UidLoc;
                        Document.Name := Format(Saperion.SetCommand('getindexfieldname', iLoc));
                        Document.Value := Format(Saperion.SetCommand('getindexfieldvalue', iLoc));
                        Document.Insert;
                    end;
                end;
            end;
            if FldMapHead."Action Object" = FldMapHead."Action Object"::"Show Document" then begin
                Evaluate(TempInt, Format(Saperion.SetCommand('hitlistcount', '')));
                SubExistsLoc := 1;
                // wenn vorhanden, prüfen ob dokumente ohne Struktur vorhanden
                if TempInt > 0 then begin
                    for loopCountLoc := 1 to TempInt do begin
                        UidLoc := Saperion.SetCommand('getentry', loopCountLoc);
                        SubDocsLoc := Saperion.SetCommand('subdocumentexists', UidLoc);
                        if SubDocsLoc = 0 then
                            SubExistsLoc := 0;
                    end;
                end;
                if (TempInt > 1) or (SubExistsLoc < 1) then begin
                    InitDirectAccess;
                    Saperion.SetCommand('deleteindexfields', '');
                    Saperion.SetCommand('definition', FldMapHead.Schema);
                    Saperion.SetCommand('querymaskname', FldMapHead.Mask);
                    Saperion.SetCommand('hidestructwindow', 'false');
                    if FieldCount > 0 then
                        for iLoc := 1 to FieldCount do
                            Saperion.SetCommand('addindexfield', Format(FieldArray[2, iLoc]) + ECMBridgeSetup."Data Separator" +
                                                Format(FieldArray[1, iLoc]) + ECMBridgeSetup."Data Separator" +
                                                Format(FieldArray[4, iLoc]));
                    Saperion.SetCommand('query', '');
                end else
                    for iLoc := 1 to TempInt do begin
                        UidLoc := Saperion.SetCommand('getentry', iLoc);
                        ShowDocument(UidLoc);
                    end;
            end;

            if FldMapHead."Action Object" = FldMapHead."Action Object"::"Print Document" then begin
                Evaluate(TempInt, Format(Saperion.SetCommand('hitlistcount', '')));
                for iLoc := 1 to TempInt do begin
                    UidLoc := Saperion.SetCommand('getentry', iLoc);
                    Saperion.SetCommand('printdocument', UidLoc + ECMBridgeSetup."Data Separator" +
                                       ECMBridgeSetup."Saperion Printer" +
                                       ECMBridgeSetup."Data Separator" + '0' +
                                       ECMBridgeSetup."Data Separator" + 'C1,SN,N-');
                end;
            end;
        end;

        exit(true);
    end;

    [Scope('Internal')]
    procedure TrueFalse(JaNein: Boolean): Text[50]
    begin
        if JaNein then
            exit('True')
        else
            exit('False');
    end;

    [Scope('Internal')]
    procedure ShowDocument(Uid: Text[50]): Boolean
    begin
        ECMBridgeSetup.Get;
        InitDirectAccess;
        exit(Saperion.SetCommand('show', Uid + ECMBridgeSetup."Data Separator" +
                                        'False' + ECMBridgeSetup."Data Separator" + '0'));
    end;

    [Scope('Internal')]
    procedure SelectAction(TableName: Text[250]; RecPosition: Text[1024]; ECMBridgeAction: Option "Query",Archive)
    var
        FldMapHead: Record "Fieldmapping Header";
        FldMapLine: Record "Fieldmapping Line";
        FldMapTranslation: Record "Fieldmapping Translation";
        WinLan: Record "Windows Language";
        TempStandardText: Record "Standard Text" temporary;
        Document: Record "ECMBridge Document";
        ArchivingJob: Record "Archiving Job";
        SelectionPage: Page "Dynamic selection";
        TableID: Integer;
        "Integer": Integer;
        CreatedJobID: Integer;
        QueryArchive: Integer;
    begin
        if ECMBridgeAction = ECMBridgeAction::Archive then
            CheckAllowed(GetTableID(TableName), RecPosition);

        ECMBridgeSetup.Get;
        WinLan.Get(GlobalLanguage);
        TableID := GetTableID(TableName);
        if ECMBridgeAction = ECMBridgeAction::Query then begin
            FldMapHead.SetRange("Action Type", FldMapHead."Action Type"::Query);
            QueryArchive := 1;
        end;
        if ECMBridgeAction = ECMBridgeAction::Archive then begin
            FldMapHead.SetRange("Action Type", FldMapHead."Action Type"::Archive);
            QueryArchive := 0;
        end;
        FldMapHead.SetRange("Schema Type", FldMapHead."Schema Type"::SAPERION);
        FldMapHead.SetRange("Table ID", TableID);
        FldMapHead.SetRange(Hide, false);
        if FldMapHead.FindSet then begin
            if FldMapHead.Count > 1 then begin
                Integer := 0;
                repeat
                    if not FldMapTranslation.Get(FldMapHead."Entry No.", WinLan."Abbreviated Name") then
                        FldMapTranslation.Get(FldMapHead."Entry No.", ECMBridgeSetup."Primary Language");
                    TempStandardText.Init;
                    TempStandardText.Code := Format(Integer);
                    TempStandardText.Description := FldMapTranslation.Description;
                    TempStandardText.Insert;
                    Integer += 1;
                until FldMapHead.Next = 0;
                if PAGE.RunModal(5408921, TempStandardText) = ACTION::LookupOK then begin
                    FldMapHead.FindSet;
                    Evaluate(Integer, TempStandardText.Code);
                    FldMapHead.Next(Integer);
                    CreatedJobID := ArchivingJob.CreateJob(FldMapHead."Entry No.", TableID, RecPosition, 0, QueryArchive, '', '', UserId);
                    if not FldMapHead."Delayed Processing" then begin
                        ArchivingJob.ProcessJob(CreatedJobID, Document);
                    end;
                end;
            end else begin
                CreatedJobID := ArchivingJob.CreateJob(FldMapHead."Entry No.", TableID, RecPosition, 0, QueryArchive, '', '', UserId);
                if not FldMapHead."Delayed Processing" then begin
                    ArchivingJob.ProcessJob(CreatedJobID, Document);
                end;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure SelectActionReport(TableName: Text[250]; RecPosition: Text[1024]; ECMBridgeAction: Option "Query",Archive)
    var
        FldMapHead: Record "Fieldmapping Header";
        FldMapLine: Record "Fieldmapping Line";
        FldMapTranslation: Record "Fieldmapping Translation";
        WinLan: Record "Windows Language";
        TempStandardText: Record "Standard Text" temporary;
        Document: Record "ECMBridge Document";
        ArchivingJob: Record "Archiving Job";
        SelectionPage: Page "Dynamic selection";
        TableID: Integer;
        "Integer": Integer;
        CreatedJobID: Integer;
        QueryArchive: Integer;
    begin
        if ECMBridgeAction = ECMBridgeAction::Archive then
            CheckAllowed(GetTableID(TableName), RecPosition);

        ECMBridgeSetup.Get;
        WinLan.Get(GlobalLanguage);
        TableID := GetTableID(TableName);
        if ECMBridgeAction = ECMBridgeAction::Query then begin
            FldMapHead.SetRange("Action Type", FldMapHead."Action Type"::Query);
            QueryArchive := 1;
        end;
        if ECMBridgeAction = ECMBridgeAction::Archive then begin
            FldMapHead.SetRange("Action Type", FldMapHead."Action Type"::Archive);
            QueryArchive := 0;
        end;
        FldMapHead.SetRange("Schema Type", FldMapHead."Schema Type"::SAPERION);
        FldMapHead.SetRange("Action Object", FldMapHead."Action Object"::Report);
        FldMapHead.SetRange("Table ID", TableID);
        if FldMapHead.FindSet then begin
            if FldMapHead.Count > 1 then begin
                Integer := 0;
                repeat
                    if not FldMapTranslation.Get(FldMapHead."Entry No.", WinLan."Abbreviated Name") then
                        FldMapTranslation.Get(FldMapHead."Entry No.", ECMBridgeSetup."Primary Language");
                    TempStandardText.Init;
                    TempStandardText.Code := Format(Integer);
                    TempStandardText.Description := FldMapTranslation.Description;
                    TempStandardText.Insert;
                    Integer += 1;
                until FldMapHead.Next = 0;
                if PAGE.RunModal(5408921, TempStandardText) = ACTION::LookupOK then begin
                    FldMapHead.FindSet;
                    Evaluate(Integer, TempStandardText.Code);
                    FldMapHead.Next(Integer);
                    CreatedJobID := ArchivingJob.CreateJob(FldMapHead."Entry No.", TableID, RecPosition, 0, QueryArchive, '', '', UserId);
                    if not FldMapHead."Delayed Processing" then begin
                        ArchivingJob.ProcessJob(CreatedJobID, Document);
                    end;
                end;
            end else begin
                CreatedJobID := ArchivingJob.CreateJob(FldMapHead."Entry No.", TableID, RecPosition, 0, QueryArchive, '', '', UserId);
                if not FldMapHead."Delayed Processing" then begin
                    ArchivingJob.ProcessJob(CreatedJobID, Document);
                end;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure SelectAction_fmap(TableName: Text[250]; RecPosition: Text[1024]; ECMBridgeAction: Option "Query",Archive; Entry: Integer)
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        DocumentLoc: Record "ECMBridge Document";
        ArchivingJobLoc: Record "Archiving Job";
        WinLan: Record "Windows Language";
        JobIdLoc: Integer;
        TableIdLoc: Integer;
    begin
        ECMBridgeSetup.Get;
        WinLan.Get(GlobalLanguage);
        TableIdLoc := GetTableID(TableName);
        FldMapHeadLoc.SetRange("Schema Type", FldMapHeadLoc."Schema Type"::SAPERION);
        if ECMBridgeAction = ECMBridgeAction::Query then
            FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Query);
        if ECMBridgeAction = ECMBridgeAction::Archive then
            FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
        FldMapHeadLoc.SetRange("Table ID", TableIdLoc);
        FldMapHeadLoc.SetRange("Entry No.", Entry);
        if FldMapHeadLoc.FindSet then begin
            JobIdLoc := ArchivingJobLoc.CreateJob(FldMapHeadLoc."Entry No.", TableIdLoc, RecPosition, 0, 0, '', '', UserId);
            if not FldMapHeadLoc."Delayed Processing" then begin
                if not ArchivingJobLoc.ProcessJob(JobIdLoc, DocumentLoc) then begin
                    if ArchivingJobLoc.Get(JobIdLoc) then;
                    Error(ArchivingJobLoc.Description);
                end;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure SelectAction_fsearch(TableName: Text[250]; ECMBridgeAction: Option "Query",Archive; KeyValue: Text[1024]; RecPos: Text[1024])
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        WinLanLoc: Record "Windows Language";
        CustomerLoc: Record Customer;
        VendorLoc: Record Vendor;
        DocumentLoc: Record "ECMBridge Document";
        ArchivingJobLoc: Record "Archiving Job";
        TableIDLoc: Integer;
        RecPosLoc: Text[1024];
        JobIDLoc: Integer;
    begin
        ECMBridgeSetup.Get;
        WinLanLoc.Get(GlobalLanguage);
        TableIDLoc := GetTableID(TableName);
        // bei query zuerst nach show document suchen
        FldMapHeadLoc.Reset;
        FldMapHeadLoc.SetRange("Schema Type", FldMapHeadLoc."Schema Type"::SAPERION);
        FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
        if ECMBridgeAction = ECMBridgeAction::Query then
            FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Query);
        FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::"Show Document");
        if ECMBridgeAction = ECMBridgeAction::Archive then
            FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);

        // dann nach mapping mit tableid als description suchen
        if FldMapHeadLoc.FindSet = false then begin
            FldMapHeadLoc.Reset;
            FldMapHeadLoc.SetRange("Schema Type", FldMapHeadLoc."Schema Type"::SAPERION);
            FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
            if ECMBridgeAction = ECMBridgeAction::Query then
                FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Query);
            if ECMBridgeAction = ECMBridgeAction::Archive then
                FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
            FldMapHeadLoc.SetRange(FldMapHeadLoc.Description, Format(TableIDLoc));
        end;
        // dann erstes mapping mit query suchen
        if FldMapHeadLoc.FindSet = false then begin
            FldMapHeadLoc.Reset;
            FldMapHeadLoc.SetRange("Schema Type", FldMapHeadLoc."Schema Type"::SAPERION);
            FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
            if ECMBridgeAction = ECMBridgeAction::Query then
                FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Query);
            if ECMBridgeAction = ECMBridgeAction::Archive then
                FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
        end;

        if FldMapHeadLoc.FindSet then begin
            if KeyValue = '' then begin
                RecPosLoc := RecPos;
            end else begin
                case TableIDLoc of
                    18:
                        begin
                            CustomerLoc."No." := Format(KeyValue);
                            CustomerLoc.Find;
                            RecPosLoc := CustomerLoc.GetPosition(false);
                        end;
                    23:
                        begin
                            VendorLoc."No." := Format(KeyValue);
                            VendorLoc.Find;
                            RecPosLoc := VendorLoc.GetPosition(false);
                        end;
                end;
            end;

            JobIDLoc := ArchivingJobLoc.CreateJob(FldMapHeadLoc."Entry No.", TableIDLoc, RecPosLoc, 0, 0, '', '', UserId);
            if not FldMapHeadLoc."Delayed Processing" then begin
                ArchivingJobLoc.ProcessJob(JobIDLoc, DocumentLoc);
            end;
        end;
    end;

    local procedure CheckAllowed(TableID: Integer; RecPosition: Text[1024])
    var
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        FieldRef2Loc: FieldRef;
        DateTimeLoc: DateTime;
        BoolLoc: Boolean;
        TextAlreadyArchived: Label 'Dieser Beleg ist bereits archivert';
        TextOutofRange: Label 'Eine Archivierung dieses Belegs im DMS ist auf Grund des Alters des Belegs nicht gestattet';
    begin
        RecRefLoc.Open(TableID);
        RecRefLoc.SetPosition(RecPosition);
        RecRefLoc.Find;
        if not RecRefLoc.FieldExist(67090) then begin
            exit
        end;
        FieldRefLoc := RecRefLoc.Field(67090);
        if FieldRefLoc.Name <> 'Saperion Archive Date' then
            Error('Bad error in ECMBridge CU 5076905');
        if Evaluate(DateTimeLoc, Format(FieldRefLoc.Value)) then;
        DateTimeLoc := FieldRefLoc.Value;
        if RecRefLoc.FieldExist(67091) then begin
            FieldRef2Loc := RecRefLoc.Field(67091);
            if FieldRef2Loc.Name <> 'Modified After Archiving' then
                Error('Bad error in ECMBridge CU 5076905.'); // dot at the end to separate from first error
            Evaluate(BoolLoc, Format(FieldRef2Loc.Value));
        end;
        RecRefLoc.Close;
        if (DateTimeLoc = 0DT) or BoolLoc then
            exit
        else begin
            if DateTimeLoc > CreateDateTime(20070101D, 120000T) then
                Error(TextAlreadyArchived)
            else
                Error(TextOutofRange);
        end;
    end;

    [Scope('Internal')]
    procedure StartSaperion(EntryNo: Integer; TableID: Integer; RecPosition: Text[1024]; "Object": Option Index,"Report",Scan,File,Image,Tray,"Print Document"; ECMBridgeAction: Option Archive,"Query"; Filename: Text[1024]; BatchCode: Code[10]; var Document: Record "ECMBridge Document"; JobID: Integer; var ReturnedEntryNo: Integer) OK: Boolean
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        FldMapLineLoc: Record "Fieldmapping Line";
        OldFldMapLineLoc: Record "Fieldmapping Line";
        FldMapFunctionLoc: Record "Fieldmapping Function";
        HistoryLoc: Record "Archiving Job";
        SapFldDefLoc: Record "ECMBridge Schema Field";
        RecRefLoc: RecordRef;
        FldRefLoc: FieldRef;
        FieldArrayLoc: array[4, 1024] of Variant;
        ReturnValueLoc: Variant;
        OptionValueAsTextLoc: Text[250];
        MaxFieldNoLoc: Integer;
        IntegerLoc: Integer;
        LoopCountLoc: Integer;
        DmsBarcodeLoc: Text[250];
        DateValueAsTextLoc: Text[30];
        WertLoc: Text[1024];
        FieldValueLoc: Text;
        AddFieldValueLoc: Text;
        VariantLoc: Variant;
    begin
        ECMBridgeSetup.Get;
        if not ArchivingActive then begin
            if GuiAllowed then
                Error(Text0002)
            else
                exit(false);
        end;
        Clear(FieldArrayLoc);
        if EntryNo > 0 then begin
            FldMapHeadLoc.SetRange("Entry No.", EntryNo);
        end else begin
            FldMapHeadLoc.SetRange("Schema Type", FldMapHeadLoc."Schema Type"::SAPERION);
            if ECMBridgeAction = ECMBridgeAction::Archive then begin
                FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
                FldMapHeadLoc.SetRange("Action Object", Object);
            end;
            if ECMBridgeAction = ECMBridgeAction::Query then begin
                FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Query);
                FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::Index);
            end;
        end;
        if FldMapHeadLoc.FindSet then begin
            if FldMapHeadLoc.Disabled then begin
                if GuiAllowed then
                    Error(Text0015)
                else
                    exit(false);
            end;
            Object := FldMapHeadLoc."Action Object";
            ECMBridgeAction := FldMapHeadLoc."Action Type";

            if FldMapHeadLoc."Action Object" <> FldMapHeadLoc."Action Object"::"Store Incoming" then begin
                RecRefLoc.Open(TableID);
                RecRefLoc.SetPosition(RecPosition);
                if RecRefLoc.Get(RecRefLoc.RecordId) then;
            end;

            repeat
                FldMapLineLoc.SetRange("Entry No.", FldMapHeadLoc."Entry No.");
                if FldMapLineLoc.FindSet then begin
                    LoopCountLoc := 1;
                    //?Print?      InitDirectAccess;
                    repeat
                        FldMapLineLoc.CalcFields("Schema Field Name");
                        if OldFldMapLineLoc."Schema Field No." <> FldMapLineLoc."Schema Field No." then
                            FieldArrayLoc[1, LoopCountLoc] := ''
                        else
                            LoopCountLoc := LoopCountLoc - 1;

                        FieldArrayLoc[2, LoopCountLoc] := FldMapLineLoc."Schema Field Name";
                        FieldArrayLoc[3, LoopCountLoc] := FldMapLineLoc.IsKeyField;
                        case FldMapLineLoc.Condition of
                            0:
                                begin
                                    FieldArrayLoc[4, LoopCountLoc] := '=';
                                end;
                            1:
                                begin
                                    FieldArrayLoc[4, LoopCountLoc] := '<=';
                                end;
                            2:
                                begin
                                    FieldArrayLoc[4, LoopCountLoc] := '>=';
                                end;
                            3:
                                begin
                                    FieldArrayLoc[4, LoopCountLoc] := '><';
                                end;
                            else begin
                                end;
                        end;
                        if FldMapLineLoc."NAV Field No." = 0 then begin
                            FieldArrayLoc[1, LoopCountLoc] := FldMapLineLoc."Alternative Value";
                            if (FldMapLineLoc."Alternative Value" = '[DMSBARCODE]') and (DmsBarcodeLoc <> '') then begin
                                FieldArrayLoc[1, LoopCountLoc] := DmsBarcodeLoc;
                            end else begin
                                if FldMapFunctionLoc.Get(FldMapLineLoc."Alternative Value", FldMapLineLoc."Schema Type") then begin
                                    Clear(ReturnValueLoc);
                                    FldMapFunctionLoc.GetAlternativeValueDA(EntryNo,
                                                            TableID,
                                                            RecPosition,
                                                            FldMapHeadLoc."Action Object",
                                                            FldMapHeadLoc."Action Type",
                                                            Filename,
                                                            BatchCode,
                                                            FieldArrayLoc,
                                                            LoopCountLoc,
                                                            ReturnValueLoc);
                                    FieldArrayLoc[1, LoopCountLoc] := ReturnValueLoc;
                                    if FldMapLineLoc."Alternative Value" = '[DMSBARCODE]' then begin
                                        DmsBarcodeLoc := Format(FieldArrayLoc[1, LoopCountLoc]);
                                    end;
                                end;
                            end;
                        end else begin
                            FldRefLoc := RecRefLoc.Field(FldMapLineLoc."NAV Field No.");
                            if IsFlowField(FldMapLineLoc."Table ID", FldMapLineLoc."NAV Field No.") then
                                FldRefLoc.CalcField;

                            OptionValueAsTextLoc := GetOptionValue(RecRefLoc.Number, FldRefLoc.Number, RecRefLoc.GetPosition(false));
                            //Start MEDEL01.kha
                            DateValueAsTextLoc := '';
                            VariantLoc := FldRefLoc.Value;
                            if VariantLoc.IsDate then
                                DateValueAsTextLoc := NormalizeDateDirectAccess(VariantLoc);
                            //Stop MEDEL01.kha
                            // Mehrfachzuweisung an ein Feld
                            if OldFldMapLineLoc."Schema Field No." = FldMapLineLoc."Schema Field No." then begin
                                //EVALUATE(FieldArrayLoc[1,LoopCountLoc], FieldValueLoc);
                                FieldValueLoc := Format(FieldArrayLoc[1, LoopCountLoc]);
                                if FieldValueLoc <> '' then
                                    FieldValueLoc += ' ';
                                if OptionValueAsTextLoc <> '' then
                                    FieldValueLoc += OptionValueAsTextLoc
                                else begin
                                    //VariantLoc := FldRefLoc.VALUE;
                                    //EVALUATE(VariantLoc, AddFieldValueLoc);
                                    //AddFieldValueLoc := Format(variantloc);
                                    //FieldValueLoc += AddFieldValueLoc;
                                    FieldValueLoc += Format(FldRefLoc.Value);
                                end;
                                FieldArrayLoc[1, LoopCountLoc] := FieldValueLoc;
                                //            IF OptionValueAsTextLoc <> '' THEN BEGIN
                                //              InitDirectAccess;
                                //              Saperion.SetCommand('cleartempvariant','');
                                //              Saperion.SetCommand('addtotempvariant',FieldArrayLoc[1,LoopCountLoc]);
                                //              Saperion.SetCommand('addtotempvariant',' ');
                                //              Saperion.SetCommand('addtotempvariant',OptionValueAsTextLoc);
                                //              FieldArrayLoc[1,LoopCountLoc] := Saperion.SetCommand('gettempvariant','');
                                //              Saperion.SetCommand('cleartempvariant','');
                                //            END ELSE BEGIN
                                //              InitDirectAccess;
                                //              Saperion.SetCommand('cleartempvariant','');
                                //              Saperion.SetCommand('addtotempvariant',FieldArrayLoc[1,LoopCountLoc]);
                                //              Saperion.SetCommand('addtotempvariant',' ');
                                //              Saperion.SetCommand('addtotempvariant',FldRefLoc.VALUE);
                                //              FieldArrayLoc[1,LoopCountLoc] := Saperion.SetCommand('gettempvariant','');
                                //              Saperion.SetCommand('cleartempvariant','');
                                //            END;
                            end else begin
                                if OptionValueAsTextLoc <> '' then
                                    FieldArrayLoc[1, LoopCountLoc] := OptionValueAsTextLoc
                                else
                                    if DateValueAsTextLoc <> '' then
                                        FieldArrayLoc[1, LoopCountLoc] := DateValueAsTextLoc
                                    else begin
                                        FieldArrayLoc[1, LoopCountLoc] := Format(FldRefLoc.Value)
                                    end;
                            end;
                        end;
                        SapFldDefLoc.Reset;
                        SapFldDefLoc.SetRange(SapFldDefLoc."Schema Type", SapFldDefLoc."Schema Type"::SAPERION);
                        SapFldDefLoc.SetRange(SapFldDefLoc."Schema Name", FldMapLineLoc.Schema);
                        SapFldDefLoc.SetRange(SapFldDefLoc."No.", FldMapLineLoc."Schema Field No.");
                        if SapFldDefLoc.FindSet then begin
                            case UpperCase(SapFldDefLoc.Type) of
                                'STRING':
                                    begin
                                        WertLoc := FieldArrayLoc[1, LoopCountLoc];
                                        FieldArrayLoc[1, LoopCountLoc] := CopyStr(WertLoc, 1, SapFldDefLoc.Length);
                                    end;
                                'BOOLEAN':
                                    begin
                                        case LowerCase(Format(FieldArrayLoc[1, LoopCountLoc])) of
                                            'true', 'wahr', 'ja', 'yes':
                                                begin
                                                    FieldArrayLoc[1, LoopCountLoc] := '1'
                                                end;
                                            else begin
                                                    FieldArrayLoc[1, LoopCountLoc] := '0'
                                                end;
                                        end;
                                    end;
                                'DATE':
                                    begin
                                    end;
                                //020,HAG/kh, start
                                'INTEGER', 'COUNTER', 'REAL':
                                    begin
                                    end;
                                    //020,HAG/kh, end
                                else begin
                                        WertLoc := FieldArrayLoc[1, LoopCountLoc];
                                        FieldArrayLoc[1, LoopCountLoc] := CopyStr(WertLoc, 1, SapFldDefLoc.Length);
                                    end;
                            end;
                        end;
                        LoopCountLoc := LoopCountLoc + 1;
                        OldFldMapLineLoc := FldMapLineLoc;
                    until FldMapLineLoc.Next = 0;
                end else
                    Error(Text0001, RecRefLoc.Caption);

                MaxFieldNoLoc := LoopCountLoc - 1;

                if ECMBridgeAction = ECMBridgeAction::Archive then
                    OK := WriteArchive(TableID, RecPosition, FldMapHeadLoc, FieldArrayLoc, MaxFieldNoLoc, Filename, BatchCode, JobID, ReturnedEntryNo);

                if ECMBridgeAction = ECMBridgeAction::Query then
                    OK := ReadArchive(FldMapHeadLoc, FieldArrayLoc, MaxFieldNoLoc, Document, Filename);

            until FldMapHeadLoc.Next = 0;
            RecRefLoc.Close;
        end else begin
            if GuiAllowed then
                Error(Text0001, RecRefLoc.Caption)
            else
                exit(false);
        end;
    end;

    [Scope('Internal')]
    procedure WriteArchive(TableID: Integer; RecPosition: Text[1024]; FldMapHead: Record "Fieldmapping Header"; var FieldArray: array[4, 1024] of Variant; FieldCount: Integer; Filename: Text[250]; BatchCode: Code[10]; JobID: Integer; var ReturnedEntryNo: Integer) OK: Boolean
    var
        HistoryLoc: Record "Archive History";
        DocPropLoc: Record "Document Property";
        ReturnValueLoc: Variant;
        VariantLoc: Variant;
        UIDLoc: Text[50];
        HashLoc: Text[50];
        CRCLoc: Integer;
        LoopCountLoc: Integer;
    begin
        if FieldCount > 0 then begin
            CRCLoc := 0;
            HashLoc := '';
            VariantLoc := '';
            RUID := '';
            UIDLoc := '';
            ECMBridgeSetup.Get;

            //027, start
            if FldMapHead."Action Object" <> FldMapHead."Action Object"::Report then begin
                //027 end
                HashLoc := CalculateChecksum(0, FieldArray, FieldCount);
                if Evaluate(CRCLoc, CalculateChecksum(1, FieldArray, FieldCount)) then;
                HistoryLoc.SetRange("Table ID", TableID);
                HistoryLoc.SetRange("Record Position", RecPosition);
                HistoryLoc.SetRange(Deleted, false);

                if FldMapHead.Revision then begin
                    HistoryLoc.SetRange(Hash, HashLoc);
                    HistoryLoc.SetRange(Checksum, CRCLoc);
                end;
                HistoryLoc.SetRange(Success, true);
                if (HistoryLoc.Find('+')) or (RUID <> '') then begin
                    if FldMapHead."Multiple Archiving" = FldMapHead."Multiple Archiving"::No then begin
                        WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, UIDLoc, false, CRCLoc,
                                     Text0012, HashLoc, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                        exit(false);
                    end;
                    if FldMapHead."Multiple Archiving" = FldMapHead."Multiple Archiving"::Ask then begin
                        if not Confirm(Text0010, false) then begin
                            WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, UIDLoc, false, CRCLoc,
                                         Text0011, HashLoc, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                            exit(false);
                        end;
                    end;
                end;

                //027, start
                //  IF FldMapHead."Action Object" <> FldMapHead."Action Object"::Report THEN BEGIN
                //027 end
                InitDirectAccess;
                Saperion.SetCommand('Definition', FldMapHead.Schema);

                // Möglichkeit zum direkten suchen in Saperion
                if (FldMapHead."Direct Query") and (FldMapHead."Delayed Archiving" = false) then begin
                    RUID := FindDirect(FieldArray, FieldCount);
                end else begin
                    RUID := '';
                end;

                if (FldMapHead."Direct Query") and (FldMapHead."Delayed Archiving" = true) then begin
                    SqlCond := FindDirectDelayed(FieldArray, FieldCount);
                end;
                Saperion.SetCommand('IndexMaskName', FldMapHead.Mask);
                if FldMapHead."Use Macros" then
                    Saperion.SetCommand('UseMacro', 'true')
                else
                    Saperion.SetCommand('UseMacro', 'false');


                UIDLoc := FindBarcode(FieldArray, FieldCount);
                if (StrLen(UIDLoc) = 0) and (StrLen(RUID) > 0) then begin
                    UIDLoc := RUID;
                end;
                if (FldMapHead.Revision) and (HistoryLoc.UID <> '') then begin
                    RUID := HistoryLoc.UID;
                end;
                if StrLen(UIDLoc) > 1 then begin
                    Saperion.SetCommand('RevisionUID', UIDLoc);
                    RUID := UIDLoc;
                end;

                for LoopCountLoc := 1 to FieldCount do
                    Saperion.SetCommand('addindexfield', Format(FieldArray[2, LoopCountLoc]) + ECMBridgeSetup."Data Separator" +
                                                        Format(FieldArray[1, LoopCountLoc]) + ECMBridgeSetup."Data Separator" +
                                                        Format(FieldArray[4, LoopCountLoc]));

                DocPropLoc.SetRange("Fieldmapping No.", FldMapHead."Entry No.");
                if DocPropLoc.FindSet then begin
                    repeat
                        ReturnValueLoc := DocPropLoc.Value;
                        DocPropLoc.Func(FldMapHead."Entry No.", TableID, RecPosition, FldMapHead."Action Object",
                                           FldMapHead."Action Type", Filename, BatchCode, FieldArray, FieldCount, ReturnValueLoc);
                        case DocPropLoc."Property Name" of
                            'ACL':
                                begin
                                    Saperion.SetCommand('addacl', DocPropLoc.Value);
                                end;
                            else begin
                                    Saperion.SetCommand('addproperty', '' + ECMBridgeSetup."Data Separator" +
                                                      DocPropLoc."Property Name" + ECMBridgeSetup."Data Separator" +
                                                      Format(DocPropLoc.Persistent) + ECMBridgeSetup."Data Separator" +
                                                      Format(ReturnValueLoc));
                                end
                        end;
                    until DocPropLoc.Next = 0;
                end;
            end;

            case FldMapHead."Action Object" of
                FldMapHead."Action Object"::Report:
                    begin
                        //TODO: ???
                        //        Saperion.SetCommand('DeletePages',FALSE);
                        //        IF (FldMapHead.Watermark <> '') AND (NOT FldMapHead."Delayed Archiving") THEN
                        //          SetWatermark(FldMapHead.Watermark);
                        //        IF (RUID <> '') AND (FldMapHead.Revision) THEN
                        //          Saperion.SetCommand('RevisionUID',RUID);
                        OK := Print.Print(TableID, RecPosition, FldMapHead, BatchCode, CRCLoc, HashLoc, JobID, ReturnedEntryNo);
                        //        Saperion.SetCommand('revisionuid','');
                        //        IF (FldMapHead.Watermark <> '') AND (NOT FldMapHead."Delayed Archiving") THEN
                        //          SetWatermark('');
                    end;
                FldMapHead."Action Object"::Index:
                    begin
                        if FldMapHead."Delayed Archiving" then begin
                            SqlCond := FindDirectDelayed(FieldArray, FieldCount);
                            OK := Saperion.SetCommand('createcsf', '@PID1.T1:' + ECMBridgeSetup."Data Separator" +
                                                    ECMBridgeSetup."CSF Path" + '\' + FldMapHead.Schema + '.csf' +
                                                    ECMBridgeSetup."Data Separator" + ECMBridgeSetup."Data Separator" + ' ' +
                                                    ECMBridgeSetup."Data Separator" + SqlCond);
                        end else begin
                            if (RUID <> '') and (FldMapHead.Revision) then begin
                                OK := Saperion.SetCommand('changeindex', RUID);
                                if OK then
                                    UIDLoc := RUID;
                            end;
                            if (not FldMapHead.Revision) or (RUID = '') then begin
                                if Filename <> '' then begin
                                    if (StrPos('jpg,bmp,iff,peg,png,gif,tif', LowerCase(CopyStr(Filename, StrLen(Filename) - 2, 3))) > 0) then begin
                                        UIDLoc := Saperion.SetCommand('ArchiveImage', Filename + ECMBridgeSetup."Data Separator" + Text0013);
                                    end else begin
                                        UIDLoc := Saperion.SetCommand('ArchiveFile', Filename + ECMBridgeSetup."Data Separator" + Filename);
                                    end;
                                end else begin
                                    UIDLoc := Saperion.SetCommand('archiveraw', '');
                                end;
                            end;
                            OK := UIDLoc <> '';
                        end;
                        OK := OK and WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, UIDLoc, OK, CRCLoc,
                                                  '', HashLoc, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    end;
                FldMapHead."Action Object"::Tray:
                    begin
                        UIDLoc := Saperion.SetCommand('ArchiveTray', '1' + ECMBridgeSetup."Data Separator" + Text0014);
                        OK := UIDLoc <> '';
                        OK := OK and WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, UIDLoc, OK, CRCLoc,
                                                  '', HashLoc, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    end;
                FldMapHead."Action Object"::File:
                    begin
                        if Filename = '' then
                            Filename := FileSelection(Text0005, '', '*.*', 0);
                        if StrLen(Filename) > 0 then begin
                            if (StrPos('jpg,bmp,iff,peg,png,gif,tif', LowerCase(CopyStr(Filename, StrLen(Filename) - 2, 3))) > 0) then begin
                                UIDLoc := Saperion.SetCommand('ArchiveImage', Filename + ECMBridgeSetup."Data Separator" + Text0013);
                            end else begin
                                UIDLoc := Saperion.SetCommand('ArchiveFile', Filename + ECMBridgeSetup."Data Separator" + Filename);
                            end;
                            if Filename = '' then begin
                                UIDLoc := '';
                                Message(Text0017);
                            end;
                            OK := UIDLoc <> '';
                            OK := OK and WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, UIDLoc, OK, CRCLoc,
                                                      '', HashLoc, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                        end;
                    end;
                FldMapHead."Action Object"::Image:
                    begin
                        if Filename = '' then
                            Filename := FileSelection(Text0005, '', '*.*', 0);
                        UIDLoc := Saperion.SetCommand('ArchiveImage', Filename + ECMBridgeSetup."Data Separator" + Text0013);
                        OK := UIDLoc <> '';
                        OK := OK and WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, UIDLoc, OK, CRCLoc,
                                                  '', HashLoc, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    end;
                FldMapHead."Action Object"::Scan:
                    begin
                        UIDLoc := Saperion.SetCommand('ArchiveScan', 'TRUE');
                        OK := UIDLoc <> '';
                        OK := OK and WriteHistory(TableID, RecPosition, FldMapHead."Action Object", BatchCode, UIDLoc, OK, CRCLoc,
                                                  '', HashLoc, FldMapHead."Entry No.", JobID, ReturnedEntryNo);
                    end;
            end;
        end;
    end;

    [Scope('Internal')]
    procedure WriteHistory(TableID: Integer; RecPosition: Text[1024]; ActionObject: Option Index,"Report",Scan,File,Image,Tray,"Print Document"; BatchCode: Code[10]; UID: Text[50]; Success: Boolean; CRC: Integer; Text: Text[250]; Hash: Text[50]; Fieldmapping: Integer; JobID: Integer; var ReturnedEntryNo: Integer) OK: Boolean
    var
        HistoryLoc: Record "Archive History";
    begin
        HistoryLoc.Init;
        HistoryLoc."Table ID" := TableID;
        HistoryLoc."Record Position" := RecPosition;
        HistoryLoc."Entry No." := 0;
        HistoryLoc.UID := UID;
        HistoryLoc."Batch Code" := BatchCode;
        HistoryLoc."Archiving Date" := Today;
        HistoryLoc."Archiving Time" := Time;
        HistoryLoc.Type := ActionObject;
        HistoryLoc."User ID" := UserId;
        HistoryLoc.Success := Success;
        HistoryLoc.Checksum := CRC;
        HistoryLoc.Description := Text;
        HistoryLoc.Hash := Hash;
        HistoryLoc."Fieldmapping No." := Fieldmapping;
        HistoryLoc."Job Entry No." := JobID;
        repeat
            HistoryLoc."Entry No." += 1;
        until HistoryLoc.Insert;
        ReturnedEntryNo := HistoryLoc."Entry No.";
        Commit;
        exit(true);
    end;

    [Scope('Internal')]
    procedure CalculateChecksum(Type: Option SHA1,CRC32; var FieldArray: array[4, 1024] of Variant; FieldCount: Integer): Text[1024]
    var
        VariantLoc: Variant;
        HashLoc: Text[1024];
        CRCLoc: Text[1024];
        LoopCountLoc: Integer;
    begin
        InitDirectAccess;
        Clear(VariantLoc);
        Saperion.SetCommand('cleartempvariant', '');
        for LoopCountLoc := 1 to FieldCount do begin
            if Format(FieldArray[3, LoopCountLoc]) = Format(true) then begin
                Saperion.SetCommand('addtotempvariant', FieldArray[1, LoopCountLoc]);
            end;
        end;
        VariantLoc := Saperion.SetCommand('gettempvariant', '');
        Saperion.SetCommand('cleartempvariant', '');
        if Format(VariantLoc) = '' then
            exit('');

        if Type = Type::SHA1 then
            HashLoc := Saperion.SetCommand('hash', VariantLoc)
        else
            if Evaluate(HashLoc, Format(Saperion.SetCommand('crc32', VariantLoc))) then;
        exit(HashLoc);
    end;

    [Scope('Internal')]
    procedure FileSelection(WindowTitle: Text[50]; DefaultFileName: Text[1024]; FilterString: Text[1024]; "Action": Option Open,Save): Text[1024]
    var
        CMDLG: DotNet FileDialog;
        DialogResultLoc: Text;
    begin
        if Action = Action::Open then begin
            exit(Saperion.OpenFileDialog(WindowTitle, DefaultFileName, FilterString));
        end else begin
            exit(Saperion.SaveFileDialog(WindowTitle, DefaultFileName, FilterString));
        end;
    end;

    [Scope('Internal')]
    procedure GetContactNo(TableID: Integer; RecPosition: Text[1024]) ContactNo: Code[20]
    var
        ContBusRelLoc: Record "Contact Business Relation";
        ContactLoc: Record Contact;
        RecRefLoc: RecordRef;
        FldRefLoc: FieldRef;
    begin
        RecRefLoc.Open(TableID);
        RecRefLoc.SetPosition(RecPosition);
        RecRefLoc.Get(RecRefLoc.RecordId);

        ContBusRelLoc.SetCurrentKey("Link to Table", "No.");
        case TableID of
            18:
                begin
                    ContBusRelLoc.SetRange("Link to Table", ContBusRelLoc."Link to Table"::Customer);
                    FldRefLoc := RecRefLoc.Field(1);
                end;
            23:
                begin
                    ContBusRelLoc.SetRange("Link to Table", ContBusRelLoc."Link to Table"::Vendor);
                    FldRefLoc := RecRefLoc.Field(1);
                end;
            36:
                begin
                    ContBusRelLoc.SetRange("Link to Table", ContBusRelLoc."Link to Table"::Customer);
                    FldRefLoc := RecRefLoc.Field(2);
                end;
            38:
                begin
                    ContBusRelLoc.SetRange("Link to Table", ContBusRelLoc."Link to Table"::Vendor);
                    FldRefLoc := RecRefLoc.Field(2);
                end;
            110:
                begin
                    ContBusRelLoc.SetRange("Link to Table", ContBusRelLoc."Link to Table"::Customer);
                    FldRefLoc := RecRefLoc.Field(2);
                end;
            112:
                begin
                    ContBusRelLoc.SetRange("Link to Table", ContBusRelLoc."Link to Table"::Customer);
                    FldRefLoc := RecRefLoc.Field(2);
                end;
            114:
                begin
                    ContBusRelLoc.SetRange("Link to Table", ContBusRelLoc."Link to Table"::Customer);
                    FldRefLoc := RecRefLoc.Field(2);
                end;
            120:
                begin
                    ContBusRelLoc.SetRange("Link to Table", ContBusRelLoc."Link to Table"::Vendor);
                    FldRefLoc := RecRefLoc.Field(2);
                end;
            122:
                begin
                    ContBusRelLoc.SetRange("Link to Table", ContBusRelLoc."Link to Table"::Vendor);
                    FldRefLoc := RecRefLoc.Field(2);
                end;
            124:
                begin
                    ContBusRelLoc.SetRange("Link to Table", ContBusRelLoc."Link to Table"::Vendor);
                    FldRefLoc := RecRefLoc.Field(2);
                end;
            270:
                begin
                    ContBusRelLoc.SetRange("Link to Table", ContBusRelLoc."Link to Table"::"Bank Account");
                    FldRefLoc := RecRefLoc.Field(1);
                end;
            else
                exit('');
        end;

        ContBusRelLoc.SetRange("No.", Format(FldRefLoc.Value));
        if ContBusRelLoc.FindSet then
            exit(ContBusRelLoc."Contact No.")
        else
            exit('');
    end;

    [Scope('Internal')]
    procedure GetCompanyNo(TableID: Integer; RecPosition: Text[1024]): Code[20]
    var
        ContactLoc: Record Contact;
    begin
        if ContactLoc.Get(GetContactNo(TableID, RecPosition)) then
            exit(ContactLoc."Company No.")
        else
            exit('');
    end;

    [Scope('Internal')]
    procedure SelectDFAction(UID: Text[50]; Parameter: Variant) ReturnVlaue: Text[1024]
    var
        StandardTextLoc: Record "Standard Text" temporary;
        NoOfEntriesLoc: Integer;
        LoopCountLoc: Integer;
        UmlautPosLoc: Integer;
    begin
        InitDirectAccess;
        NoOfEntriesLoc := GetDFMenuCount(UID);
        if NoOfEntriesLoc > 0 then begin
            for LoopCountLoc := 1 to NoOfEntriesLoc do begin
                DFEntry[1, LoopCountLoc] := GetDFMenuEntry(LoopCountLoc, 'Enabled');
                DFEntry[2, LoopCountLoc] := GetDFMenuEntry(LoopCountLoc, 'FunctionID');
                DFEntry[3, LoopCountLoc] := GetDFMenuEntry(LoopCountLoc, 'ids');
                DFEntry[4, LoopCountLoc] := GetDFMenuEntry(LoopCountLoc, 'LinkID');
                DFEntry[5, LoopCountLoc] := DelChr(GetDFMenuEntry(LoopCountLoc, 'MenuStr'), '<=>', '&');
                if DFEntry[1, LoopCountLoc] = Format(true) then begin
                    StandardTextLoc.Init;
                    StandardTextLoc.Code := Format(LoopCountLoc);
                    StandardTextLoc.Description := DFEntry[5, LoopCountLoc];
                    StandardTextLoc.Insert;
                end;
            end;

            if true in [Format(Parameter) <> '', PAGE.RunModal(PAGE::"Dynamic selection", StandardTextLoc) = ACTION::LookupOK] then
                exit(ParamFunc(UID, Parameter, StandardTextLoc));
        end;
    end;

    [Scope('Internal')]
    procedure ParamFunc(UID: Text[50]; Parameter: Variant; StandardText: Record "Standard Text") ReturnValue: Text[1024]
    var
        SeparatorLoc: Text[50];
        LoopCountLoc: Integer;
    begin
        ECMBridgeSetup.Get;
        SeparatorLoc := ECMBridgeSetup."Data Separator";

        if Format(Parameter) = '' then
            Evaluate(LoopCountLoc, StandardText.Code)
        else
            LoopCountLoc := Parameter;
        case DFEntry[2, LoopCountLoc] of
            '2': //Forward
                begin
                    ;
                    if Format(DFEntry[4, LoopCountLoc]) = '0' then begin
                        ReturnValue := Format(Saperion.SetCommand('dfaction', UID + SeparatorLoc +
                                              DFEntry[2, LoopCountLoc] + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              ''));
                    end else begin
                        ReturnValue := Format(Saperion.SetCommand('dfaction', UID + SeparatorLoc +
                                              DFEntry[2, LoopCountLoc] + SeparatorLoc +
                                              DFEntry[4, LoopCountLoc] + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              '' + SeparatorLoc +
                                              ''));
                    end;
                end;
            '3': //OK
                ReturnValue := Format(Saperion.SetCommand('dfaction', UID + SeparatorLoc +
                                      DFEntry[2, LoopCountLoc] + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      ''));
            '4': //Reject
                ReturnValue := Format(Saperion.SetCommand('dfaction', UID + SeparatorLoc +
                                      DFEntry[2, LoopCountLoc] + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      ''));
            '5': //For Correction
                ReturnValue := Format(Saperion.SetCommand('dfaction', UID + SeparatorLoc +
                                      DFEntry[2, LoopCountLoc] + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      ''));
            '7': //Take
                ReturnValue := Format(Saperion.SetCommand('dfaction', UID + SeparatorLoc +
                                      DFEntry[2, LoopCountLoc] + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      ''));
            '8': //Delete
                ReturnValue := Format(Saperion.SetCommand('dfaction', UID + SeparatorLoc +
                                      DFEntry[2, LoopCountLoc] + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      ''));
            '22': //Put Back
                ReturnValue := Format(Saperion.SetCommand('dfaction', UID + SeparatorLoc +
                                      DFEntry[2, LoopCountLoc] + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      'True' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      '' + SeparatorLoc +
                                      ''));

            '26': //GetComments
                begin
                    ;
                    ReturnValue := Format(Saperion.SetCommand('dfaction', UID + SeparatorLoc +
                                          DFEntry[2, LoopCountLoc] + SeparatorLoc +
                                          '' + SeparatorLoc +
                                          '' + SeparatorLoc +
                                          '' + SeparatorLoc +
                                          '' + SeparatorLoc +
                                          '' + SeparatorLoc +
                                          '' + SeparatorLoc +
                                          '' + SeparatorLoc +
                                          ''));
                    Message(ReturnValue);
                end;

            else
                Error(Text0016);
        end;
    end;

    [Scope('Internal')]
    procedure GetDFMenuCount(UID: Text[50]) "Count": Integer
    begin
        Evaluate(Count, Format(Saperion.SetCommand('DFMenuCount', UID)));
    end;

    [Scope('Internal')]
    procedure GetDFMenuEntry(ID: Integer; Name: Text[1024]): Text[1024]
    begin
        ECMBridgeSetup.Get;
        exit(Format(Saperion.SetCommand('GetDFMenuEntry', Format(ID) + ECMBridgeSetup."Data Separator" + Name)));
    end;

    [Scope('Internal')]
    procedure GetDAInstance(var Instance: DotNet EcmBridgeSaperion)
    begin
        Instance := Saperion;
    end;

    [Scope('Internal')]
    procedure CLoseAll(Definition: Text[150]) OK: Boolean
    begin
        InitDirectAccess;
        if Definition <> '' then
            Saperion.SetCommand('definition', Definition);
        OK := Saperion.SetCommand('closeall', '');
    end;

    local procedure NormalizeDateDirectAccess(date: Date): Text[10]
    var
        day: Text[10];
        month: Text[10];
        year: Text[10];
    begin
        // Start MEDEL01.kha
        //  Function created
        // Stop MEDEL01.kha
        if date = 0D then
            exit('');
        day := Format(Date2DMY(date, 1));
        if StrLen(day) < 2 then
            day := '0' + day;
        month := Format(Date2DMY(date, 2));
        if StrLen(month) < 2 then
            month := '0' + month;
        year := Format(Date2DMY(date, 3));
        exit(day + '.' + month + '.' + year);
    end;
}

