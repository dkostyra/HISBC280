codeunit 5408908 "HISECMBridge Serverside"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Codeunit to manage ECMBridge serverside functionality (for use in NAS context etc.)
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
    // 002       2015-01-28  HAG/kh              GetDocType replace Hardcoded Replace with Table 5408926 ECMBridge DocType Translation
    // 003       2015-03-03  HAG/kh              SendCompany: NAV Authentication
    // 004       2015-05-08  HAG/kh              SetIndexFields: CreationDate, CreationTime and User added
    // 005       2015-05-21  HAG/kh              SetIndexFields: Use Companyname from ECMBridge Setup
    // 006       2015-06-10  HAG/kh              PerformMapping: ignore missing Description in Fieldmapping
    // 007       2015-06-19  HAG/kh              InitECMBridge: return the correct result value
    // 008       2015-08-10  HAG/kh              PerformDefaultMapping: Filter added
    //                                           PerformDefaultMappingAktenplan: Filter added
    //                                           PerformMappingAktenplan: Filter added
    // 009       2015-08-27  HAG/kh              StartArchiveOrQuery: Property HitlistResultLimit added
    // 010       2015-09-18  HAG/kh              StartArchiveOrQuery: Remove value Formatting for correct locale handling
    // 011       2015-09-30  HAG/kh              StartArchiveOrQuery: add field, even if value is empty
    // 012       2015-11-21  HAG/kh              SetIndexFields: ServerUrl added
    // 014       2016-02-09  HAG/kh              extend parameters and functionality of function SetIndexFields
    //                                           ==> new function SetIndexFieldsExt
    // 015       2016-02-16  HAG/kh              all Mapping functions: add property "AllowDocumentsOnlyAtLeaveLevel"
    // 016       2016-07-21  HAG/kh              Implementation of EcmBridgeSetup.DatabaseCode
    // 017       2016-07-28  HAG/kh              SetIndexFieldsExt: Normalize Date and Number Fields
    // 018       2016-08-04  HAG/kh              SetIndexFieldsExt: Template für PDF Namensgebung
    // 019       2017-04-05  KVS/kh              ArchiveFile added
    // 020       2017-05-03  HAG/kh              use client sessions
    // 021       2017-05-12  KVS/kh              use empty return value of AlternativeValue
    // 022       2017-06-22  KVS/mf              PerformDefaultMappingBericht, ArchiveReport: new functions
    // 023       2017-08-22  KVS/kh              NormalizeDate: Prüfung auf leeres Datumsfeld
    // 
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : KUMAVISION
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
    // 006 2018-08-29  kha               SendCompany: InstanceId check added
    // 007 2019-03-12  kha               Added functions:
    //                                   BuildSchamaList
    //                                   BuildFieldList
    //                                   GetECMSetup
    //                                   PerformMappingBericht
    //                                   GetFileUrl
    //                                   GetDocumentFilter
    //                                   SelectDocumentFilter
    //                                   GetCompanyName
    //                                   CheckFieldMappingExistForPage
    //                                   ViewDocument
    // 009 2019-06-19  kha               add Multi Value to Schema Field
    // 010 2019-12-06  kha               add Security when connecting
    // 011 2019-12-13  kha               alternative logon with windows user
    // 012 2019-12-17  kha               new function "ArchiveReportAndGetId"
    //                                                "BuildFilename"
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-09  stw                 add Simple NAV Authentication


    trigger OnRun()
    begin
        InitECMBridge;
    end;

    var
        Text0004: Label 'Field %1 in table %2 is not present.';
        Window: Dialog;
        Text0006: Label 'Databases';
        Text0007: Label 'Fields';
        Text0009: Label 'This action deletes the existing\setup. Continue anyway?';
        ECMBridgeParamBuilder: DotNet ParameterBuilder;
        Text0022: Label 'No Default - Mapping for this table available! Please define a Default - Mapping.';
        Text0024: Label 'Error while retrieving ECMBridge configuration';
        Text0030: Label 'No matching documents found';
        ECMBridgeSetup: Record "ECMBridge Setup";
        SessionManager: Codeunit "ECMBridge Session Management";
        ClientSession: Text;
        ECMBridgeConfig: DotNet Configuration;
        Text0032: Label 'Es konnten keine passenden Dokumente gefunden werden';
        Text0033: Label 'Es konnten nicht alle Fieldmappings angepasst werden.\Bitte prüfen Sie die nachfolgend aufgeführten Mappings:\%1';
        Text0044: Label 'Archiving is deactivated!\Please check ECMBridge Setup';
        ECMBridgeQuery: DotNet Query;

    [Scope('Internal')]
    procedure ArchivingActive() OK: Boolean
    var
        ArchiveSetupLoc: Record "ECMBridge Setup";
    begin
        OK := ArchiveSetupLoc.Get;
        if not OK then
            exit(false);

        OK := ArchiveSetupLoc."Archiving Active";

        exit(OK);
    end;

    local procedure BuildSchemaList()
    var
        ECMBridgeDefLoc: Record "ECMBridge Schema";
        SchemaArrayLoc: DotNet Array;
        iLoc: Integer;
        LengthLoc: Integer;
    begin
        ECMBridgeDefLoc.SetRange("Schema Type", ECMBridgeDefLoc."Schema Type"::ECMBridge);
        ECMBridgeDefLoc.DeleteAll;
        Window.Update(1, Text0006);
        SchemaArrayLoc := ECMBridgeConfig.Categories;
        LengthLoc := SchemaArrayLoc.Length - 1;

        for iLoc := 0 to LengthLoc do begin
            Window.Update(2, Round(iLoc / (SchemaArrayLoc.Length - 1) * 10000, 1));
            ECMBridgeDefLoc.Init;
            ECMBridgeDefLoc."Schema Type" := ECMBridgeDefLoc."Schema Type"::ECMBridge;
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
        FieldArrayLoc: DotNet Array;
        FieldDescLoc: DotNet FieldDescription;
        FieldTempLoc: Record "ECMBridge Schema Field" temporary;
        MustRelocateFieldNos: Boolean;
        FMHeaderLoc: Record "Fieldmapping Header";
        FMLineLoc: Record "Fieldmapping Line";
        FMtoCheck: Text;
    begin
        ECMBridgeDefLoc.SetRange("Schema Type", ECMBridgeDefLoc."Schema Type"::ECMBridge);
        if ECMBridgeDefLoc.FindSet then
            repeat
                Window.Update(1, Text0007 + ':' + ECMBridgeDefLoc.Name);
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

                end;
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
            until ECMBridgeDefLoc.Next = 0;
        if FMtoCheck <> '' then
            Message(Text0033, FMtoCheck);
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
        ECMBridgeConfig := ECMBridgeConfig.Configuration(ClientSession);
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
    procedure GetTableID("Table Name": Text[250]) TableID: Integer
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
        //020.KVS/kh, start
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
        //020.KVS/kh, end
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
            RetValToAddin := StartArchiveOrQuery(TableIDLoc, FldMapHeadLoc, RecPositionPar, CategoryLoc);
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
            RetValToAddin := StartArchiveOrQuery(TableIDLoc, FldMapHeadLoc, RecPositionPar, CategoryPar);
    end;

    [Scope('Internal')]
    procedure PerformDefaultMappingBericht(TableNamePar: Text[250]; RecPositionPar: Text[1024]) RetValToAddin: Text
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
    begin
        // 022.KVS/mf start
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
        // 022.KVS/mf stop
    end;

    [Scope('Internal')]
    procedure PerformMappingBericht(TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer) RetValToAddin: Text
    var
        FldMapHeadLoc: Record "Fieldmapping Header";
        TableIDLoc: Integer;
        ArchivingSetupLoc: Record "ECMBridge Setup";
    begin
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
    end;

    [Scope('Internal')]
    procedure SendCompany(): Text
    var
        ECMBridgeConnectLoc: DotNet Connect;
        IdentityManagementLoc: Codeunit "Identity Management";
        WindowsUserNameLoc: Text[208];
        UserLoc: Record User;
        WindowsIdLoc: Text;
    begin
        //001.HAG/kh start
        //020.KVS/kh, start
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
        //020.KVS/kh, start
        //020.HAG/kh start
        ClientSession := SessionManager.CreateSessionServer;
        //ECMBridgeConnectLoc := ECMBridgeConnectLoc.Connect;
        ECMBridgeConnectLoc := ECMBridgeConnectLoc.Connect(ClientSession);
        //020.HAG/kh end
        // Start KVS009.kha
        if ECMBridgeSetup."Enhanced Security" then
            ECMBridgeConnectLoc.SetSecurity();
        // Stop KVS009.kha
        ECMBridgeConnectLoc.ServerUrl := ECMBridgeSetup.URL;
        //001.HAG/kh end
        ECMBridgeConnectLoc.Client := ECMBridgeSetup."Company Name";
        //ECMBridgeConnectLoc.Language := FORMAT(GLOBALLANGUAGE);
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
        //020.KVS/kh, start
        exit(ClientSession);
        //020.KVS/kh, end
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
                            //021.KVS/kh, start
                            for StartCountLoc := 1 to 1000 do
                                if ((StartCountLoc = 1) and (FldMapHeadPar."Action Type" = FldMapHeadPar."Action Type"::Archive)) or (ReturnValueLoc[StartCountLoc] <> '') then
                                    ECMBridgeParamBuilder.AddField(SchemaFldNameArrayLoc[LoopCountLoc], ReturnValueLoc[StartCountLoc], DisplayfieldArrayLoc[LoopCountLoc], EditfieldArrayLoc[LoopCountLoc],
                                                                   LineNoArrayLoc[LoopCountLoc], IsKeyfieldArrayLoc[LoopCountLoc], DataTypeArrayLoc[LoopCountLoc]);
                            //021.KVS/kh, end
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
        //015.HAG/kh start
        ECMBridgeParamBuilder.AddProperty('AllowDocumentsOnlyAtLeaveLevel', ECMBridgeSetup.AllowDocsOnlyAtLeaveLevel);
        //015.HAG/kh end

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
        ECMBridgeQuery := ECMBridgeQuery.Query(ClientSession);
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
        ParamBuilderLoc: DotNet ParameterBuilder;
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

        ParamBuilderLoc := ParamBuilderLoc.ParameterBuilder;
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
                        ParamBuilderLoc.AddField(FilterLineLoc."Schema Field Name", ValueLoc, true, true,
                                                     FilterIndexLoc, true, SchemaFieldLoc.Type);
                    end;
                end;
            until FilterLineLoc.Next = 0;

        end;

        RetValToAddIn := ParamBuilderLoc.GetParameterString;
    end;

    [Scope('Internal')]
    procedure GetDynamicFilter(FilterValuesPar: Text; FieldMapNoPar: Integer) RetValToAddIn: Text
    var
        FilterLoc: Record "ECMBridge Filter";
        FilterNoLoc: Integer;
        FilterLineLoc: Record "ECMBridge Filter Line";
        ParamBuilder: DotNet ParameterBuilder;
        SchemaFieldLoc: Record "ECMBridge Schema Field";
        ValueLoc: Text;
        DynamicFilterLoc: Page "ECMBridge Dynamic Filter";
        DynamicFilterActionLoc: Action;
        IndexLoc: Integer;
        InitValuesLoc: DotNet ParameterBuilder;
        FieldMapLineLoc: Record "Fieldmapping Line";
        NameLoc: Text[250];
        TypeLoc: Text[50];
        DisplayNameLoc: Text[250];
        FieldArrayLoc: DotNet Array;
        FieldDescLoc: DotNet FieldDescription;
        iLoc: Integer;
        EcmBridgeConfigLoc: DotNet Configuration;
    begin
        InitValuesLoc := InitValuesLoc.ParameterBuilder;
        if FilterValuesPar <> '' then
            InitValuesLoc.ParseParameterString(FilterValuesPar);

        ParamBuilder := ParamBuilder.ParameterBuilder;

        //KVS006.kha start
        EcmBridgeConfigLoc := EcmBridgeConfigLoc.Configuration(ClientSession);
        FieldArrayLoc := EcmBridgeConfigLoc.Fields('');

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
        if DynamicFilterActionLoc = ACTION::OK then begin
            for IndexLoc := 1 to 10 do begin
                ValueLoc := DynamicFilterLoc.GetField(IndexLoc);
                NameLoc := DynamicFilterLoc.GetFieldId(IndexLoc);
                TypeLoc := DynamicFilterLoc.GetFieldType(IndexLoc);
                if ValueLoc <> '' then
                    ParamBuilder.AddField(NameLoc, ValueLoc, true, true,
                                              IndexLoc, true, TypeLoc);
            end;
        end;
        //KVS006.kha stop

        RetValToAddIn := ParamBuilder.GetParameterString;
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
        if ECMBridgeSetup.Get then begin
            if ECMBridgeSetup."Company Name" <> '' then begin
                exit(ECMBridgeSetup."Company Name");
            end;
        end;

        exit(CompanyName);
    end;

    [Scope('Internal')]
    procedure CheckFieldmappingExsistForPage(tableNoPar: Integer): Boolean
    var
        fieldmappingHeaderLoc: Record "Fieldmapping Header";
    begin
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
        QueryLoc := QueryLoc.Query(ClientSession);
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
        IndexArchivingLoc: DotNet IndexArchivingSilent;
        iLoc: Integer;
    begin
        // 022.KVS/mf start
        InitECMBridge;
        IndexArchivingLoc := IndexArchivingLoc.IndexArchivingSilent(ClientSession);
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
        // 022.KVS/mf stop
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
    procedure ArchiveReportAndGetId(FileNamePar: array[100] of Text[255]; TableNamePar: Text[250]; RecPositionPar: Text[1024]; FieldMapNoPar: Integer) DocumentId: Text
    var
        ParameterStringLoc: Text;
        IndexArchivingLoc: DotNet IndexArchiving;
        iLoc: Integer;
        FileNameLoc: Text;
        FileStream: DotNet FileStream;
        MemoryStream: DotNet MemoryStream;
        OpenMode: DotNet FileMode;
    begin
        // Start kvs012.kha
        // created
        // Stop kvs012.kha
        InitECMBridge;
        IndexArchivingLoc := IndexArchivingLoc.IndexArchiving(ClientSession);
        if FieldMapNoPar = 0 then
            ParameterStringLoc := PerformDefaultMappingBericht(TableNamePar, RecPositionPar)
        else
            ParameterStringLoc := PerformMapping(0, TableNamePar, RecPositionPar, FieldMapNoPar);
        if ParameterStringLoc <> '' then begin
            IndexArchivingLoc.SetFieldValues(ParameterStringLoc);
            for iLoc := 1 to 99 do begin
                if FileNamePar[iLoc] <> '' then begin
                    FileNameLoc := BuildFilename(RecPositionPar);
                    MemoryStream := MemoryStream.MemoryStream;
                    FileStream := FileStream.FileStream(FileNamePar[iLoc], OpenMode.Open);
                    FileStream.CopyTo(MemoryStream);
                    IndexArchivingLoc.AddFileAsStream(FileNameLoc, MemoryStream);
                    FileStream.Close;
                    FileStream.Dispose;
                end;
            end;
            DocumentId := IndexArchivingLoc.SaveAndGetId;
        end;
    end;

    [Scope('Internal')]
    procedure CheckNUpdateBarocdeDoc(TablenamePar: Text[250]; RecPositionPar: Text[250]; FieldmappingNrPar: Integer; arrayRecFieldNoPar: array[10] of Text[20]; FieldNameVorgangPar: Text[50]) ReturnValue: Boolean
    var
        QueryLoc: DotNet Query;
        ECMBridgeParamBuilderLoc: DotNet ParameterBuilder;
        ECMFieldList: DotNet List_Of_T;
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
                    Error(ERROR001);
                    exit(false);
                end;

                ParameterLoc2 := QueryLoc.GetIndexValues;
                ECMBridgeParamBuilderLoc := ECMBridgeParamBuilderLoc.ParameterBuilder;

                ECMBridgeParamBuilderLoc.Clear;
                countMaxLoc := ECMBridgeParamBuilderLoc.ParseParameterString(ParameterLoc2);
                ECMFieldList := ECMBridgeParamBuilderLoc.Fields();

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
    procedure BuildFilename(RecPosition: Text[1024]) Filename: Text[1024]
    var
        Pos: Integer;
        TempString: Text;
    begin
        // Start kvs012.kha
        // created
        // Stop kvs012.kha
        Filename := '';
        TempString := RecPosition;
        Pos := StrPos(TempString, '(');
        while Pos > 0 do begin
            TempString := CopyStr(TempString, Pos + 1);
            Pos := StrPos(TempString, ')');
            if Filename <> '' then
                Filename := Filename + '_';
            Filename := Filename + CopyStr(TempString, 1, Pos - 1);
            TempString := CopyStr(TempString, Pos + 1);
            Pos := StrPos(TempString, '(');
        end;
        Filename := Filename + '.pdf';
    end;

    [Scope('Internal')]
    procedure "*********************Functions for Print Portal*********************"()
    begin
    end;

    [Scope('Internal')]
    procedure SetIndexFields(TableNamePar: Text[250]; RecPositionPar: Text[1024]; isChainedPrintingPar: Boolean; isPDFPar: Boolean): Text[100]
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
        //014.HAG/kh start
        //die gesamte Funktion wurde nach SetIndexFieldsExt verschoben
        exit(SetIndexFieldsExt(TableNamePar, RecPositionPar, isChainedPrintingPar, isPDFPar, 0, 0, true));
        //014.HAG/kh end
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
        // Check if Archiv is active
        //InitECMBridge;
        ECMBridgeSetup.Get;
        TableIDLoc := GetTableID(TableNamePar);

        // Find Record
        RecRefLoc.Open(TableIDLoc);
        RecRefLoc.SetPosition(RecPositionPar);
        if RecRefLoc.Get(RecRefLoc.RecordId) then; // Check Error?

        // Find Fieldmapping
        //014.HAG/kh start
        if FieldMapNoReportPar = 0 then begin
            FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Archive);
            FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::Report);
            FldMapHeadLoc.SetRange("Table ID", TableIDLoc);
            FldMapHeadLoc.SetRange(Disabled, false);
        end else begin
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Entry No.", FieldMapNoReportPar);
        end;
        //014.HAG/kh end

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
                //018, start
                if FldMapHeadLoc."PDF Name Template" = '' then
                    ECMBridgeJobLoc.PrintPath := ECMBridgeSetup.PrintPath + '\' + GetUniqueID + '.pdf'
                else
                    ECMBridgeJobLoc.PrintPath := ECMBridgeSetup.PrintPath + '\' + ResolvePdfNameTemplate(FldMapHeadLoc."PDF Name Template", RecRefLoc) + '.pdf'
                //018, end

            end else
                ECMBridgeJobLoc.PrintPath := '';
            ECMBridgeJobLoc.PrintAsPDF := isPDFPar;

            ECMBridgeJobLoc."Add Business Paper" := FldMapHeadLoc."Add Business Paper";
            //012.HAG/kh start
            ECMBridgeJobLoc.ServerUrl := ECMBridgeSetup.URL;
            //012.HAG/kh end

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

                            //021.KVS/kh, start
                            for RetValCountLoc := 1 to 1000 do
                                if (RetValCountLoc = 1) or (ReturnValueLoc[RetValCountLoc] <> '') then begin
                                    //021.KVS/kh, end
                                    ECMBridgeIndexLoc.LineNo := LoopCountLoc;
                                    ECMBridgeIndexLoc.DMSFieldValue := ReturnValueLoc[RetValCountLoc];
                                    ECMBridgeIndexLoc.IsFilter := FldMapLineLoc.IsKeyField;
                                    if ECMBridgeIndexLoc.Insert then;
                                    LoopCountLoc += 1;
                                end;
                        end else
                            if ECMBridgeIndexLoc.Insert then;
                    end else begin
                        FldRefLoc := RecRefLoc.Field(FldMapLineLoc."NAV Field No.");
                        if IsFlowField(FldMapLineLoc."Table ID", FldMapLineLoc."NAV Field No.") then
                            FldRefLoc.CalcField;
                        //017 start
                        if OptionValueAsTextLoc <> '' then
                            ECMBridgeIndexLoc.DMSFieldValue := OptionValueAsTextLoc
                        else begin
                            varValue := FldRefLoc.Value;
                            if varValue.IsDate then
                                ECMBridgeIndexLoc.DMSFieldValue := NormalizeDate(varValue)
                            else
                                if varValue.IsDecimal then
                                    ECMBridgeIndexLoc.DMSFieldValue := Format(varValue, 0, 1)
                                else
                                    ECMBridgeIndexLoc.DMSFieldValue := Format(FldRefLoc.Value);
                        end;
                        //017 end

                        OptionValueAsTextLoc := GetOptionValue(RecRefLoc.Number, FldRefLoc.Number, RecRefLoc.GetPosition(false));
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
            if isChainedPrintingPar then
                SearchLinkedDocs(TableIDLoc, ECMBridgeJobLoc."No.", RecPositionPar, FieldMapNoChainedPrintingPar, ShowHitlistChainedPrintingPar)
            else
                //016.HAG/kh start
                //    IF isPDFPar THEN
                //      EXIT('¿~#LP2#~¿' + FORMAT(ECMBridgeJobLoc.DocumentID))
                //    ELSE
                //      EXIT('¿~#LP0#~¿' + FORMAT(ECMBridgeJobLoc.DocumentID));
                if isPDFPar then
                    exit('¿~#' + ECMBridgeSetup.DatabaseCode + '2#~¿' + Format(ECMBridgeJobLoc.DocumentID))
                else
                    exit('¿~#' + ECMBridgeSetup.DatabaseCode + '0#~¿' + Format(ECMBridgeJobLoc.DocumentID));
            //016.HAG/kh end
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
        QueryLoc: DotNet Query;
        HitCountLoc: Integer;
        ECMBridgeLinkedDocLoc: Record "ECMBridge Linked Doc";
        ECMBridgeLinkedDocLoc2: Record "ECMBridge Linked Doc";
    begin
        CategoryLoc := '';
        RecRefLoc.Open(TableIDPar);
        RecRefLoc.SetPosition(RecPositionPar);
        if RecRefLoc.Get(RecRefLoc.RecordId) then;

        //Find Fieldmapping
        //014.HAG/kh start
        if FieldMapNoChainedPrintingPar = 0 then begin
            FldMapHeadLoc.SetRange("Action Type", FldMapHeadLoc."Action Type"::Query);
            FldMapHeadLoc.SetRange("Action Object", FldMapHeadLoc."Action Object"::Report);
            FldMapHeadLoc.SetRange("Table ID", TableIDPar);
            FldMapHeadLoc.SetRange(Disabled, false);
        end else begin
            FldMapHeadLoc.SetRange(Disabled, false);
            FldMapHeadLoc.SetRange("Entry No.", FieldMapNoChainedPrintingPar);
        end;
        //014.HAG/kh end
        if FldMapHeadLoc.FindSet then begin
            QueryParamsLoc := StartArchiveOrQuery(TableIDPar, FldMapHeadLoc, RecPositionPar, CategoryLoc);
            //014.HAG/kh start
            //  HitlistByButtonLoc.InitECMBridgeQueryParams(QueryParamsLoc,JobNoPar,TRUE,'');
            //  HitlistByButtonLoc.RUNMODAL;
            QueryLoc := QueryLoc.Query(ClientSession);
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
            //014.HAG/kh end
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
        //Status fehlt noch
        //016.HAG/kh, start
        ECMBridgeSetup.Get;
        //016.HAG/kh, end
        ECMBridgeJobLoc.SetRange("Table Name", TableNamePar);
        ECMBridgeJobLoc.SetRange("Record Position", CopyStr(RecPositionPar, 1, 250));
        if ECMBridgeJobLoc.FindLast then begin
            ECMBridgeLinkedDocLoc.SetRange(JobNo, ECMBridgeJobLoc."No.");
            if ECMBridgeLinkedDocLoc.FindFirst then begin
                //016.HAG/kh, start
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
            //016.HAG/kh, end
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
                exit('');
    end;

    [Scope('Internal')]
    procedure NormalizeDate(date: Date): Text[10]
    var
        day: Text[10];
        month: Text[10];
        year: Text[10];
    begin
        //023.KVS/kh start
        if date = 0D then
            exit('');
        //023.KVS/kh end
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
}

