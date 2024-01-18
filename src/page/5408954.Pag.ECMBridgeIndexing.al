page 5408954 "HISECMBridge Indexing"
{
    // --------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECMBridge
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2019-02-04  kha               Created

    Caption = 'ECMBridge Indexing';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    PromotedActionCategories = 'New,Process,Job,DMS';
    ShowFilter = false;

    layout
    {
        area(content)
        {
            group(Category)
            {
                Caption = 'Hierarchy';
                field(Bereich; ECMArea)
                {
                    Lookup = true;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SchemaLoc: Record "ECMBridge Schema";
                        SchemaListLoc: Page "ECMBridge Schema";
                        SchemaPartLoc: Text[100];
                    begin
                        SchemaLoc.Reset;
                        SchemaLoc.SetFilter("Schema Type", 'ECMBridge');
                        Clear(SchemaListLoc);
                        SchemaListLoc.SetRecord(SchemaLoc);
                        SchemaListLoc.SetTableView(SchemaLoc);
                        SchemaListLoc.LookupMode(true);
                        if SchemaListLoc.RunModal = ACTION::LookupOK then begin
                            SchemaListLoc.GetRecord(SchemaLoc);
                            SchemaPartLoc := ConvertStr(SchemaLoc.Name, '/', ',') + ',,,';
                            ECMArea := SelectStr(1, SchemaPartLoc);
                            ECMRecord := SelectStr(2, SchemaPartLoc);
                            ECMDocType := SelectStr(3, SchemaPartLoc);
                            InitializeFields();
                            CurrPage.Update(false);
                        end;
                    end;
                }
                field("Record"; ECMRecord)
                {
                    Caption = 'Record';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SchemaLoc: Record "ECMBridge Schema";
                        SchemaListLoc: Page "ECMBridge Schema";
                        SchemaPartLoc: Text[100];
                    begin
                        SchemaLoc.Reset;
                        SchemaLoc.SetFilter(Name, ECMArea + '/*');
                        SchemaLoc.SetFilter("Schema Type", 'ECMBridge');
                        Clear(SchemaListLoc);
                        SchemaListLoc.SetRecord(SchemaLoc);
                        SchemaListLoc.SetTableView(SchemaLoc);
                        SchemaListLoc.LookupMode(true);
                        if SchemaListLoc.RunModal = ACTION::LookupOK then begin
                            SchemaListLoc.GetRecord(SchemaLoc);
                            SchemaPartLoc := ConvertStr(SchemaLoc.Name, '/', ',') + ',,,';
                            ECMRecord := SelectStr(2, SchemaPartLoc);
                            ECMDocType := SelectStr(3, SchemaPartLoc);
                            InitializeFields();
                            CurrPage.Update(false);
                        end;
                    end;
                }
                field(Dokumentenart; ECMDocType)
                {

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SchemaLoc: Record "ECMBridge Schema";
                        SchemaListLoc: Page "ECMBridge Schema";
                        SchemaPartLoc: Text[100];
                    begin
                        SchemaLoc.Reset;
                        SchemaLoc.SetFilter(Name, ECMArea + '/' + ECMRecord + '/*');
                        SchemaLoc.SetFilter("Schema Type", 'ECMBridge');
                        Clear(SchemaListLoc);
                        SchemaListLoc.SetRecord(SchemaLoc);
                        SchemaListLoc.SetTableView(SchemaLoc);
                        SchemaListLoc.LookupMode(true);
                        if SchemaListLoc.RunModal = ACTION::LookupOK then begin
                            SchemaListLoc.GetRecord(SchemaLoc);
                            SchemaPartLoc := ConvertStr(SchemaLoc.Name, '/', ',') + ',,,';
                            ECMDocType := SelectStr(3, SchemaPartLoc);
                            InitializeFields();
                            CurrPage.Update(false);
                        end;
                    end;
                }
            }
            group(Indizes)
            {
                Caption = 'Index fields';
                field(Field1; TextField[1])
                {
                    CaptionClass = CaptionArray[1];
                    Caption = 'Field1';
                    Enabled = Enabled1;
                    Visible = Visible1;
                }
                field(Field2; TextField[2])
                {
                    CaptionClass = CaptionArray[2];
                    Caption = 'Field2';
                    Enabled = Enabled2;
                    Visible = Visible2;
                }
                field(Field3; TextField[3])
                {
                    CaptionClass = CaptionArray[3];
                    Caption = 'Field3';
                    Enabled = Enabled3;
                    Visible = Visible3;
                }
                field(Field4; TextField[4])
                {
                    CaptionClass = CaptionArray[4];
                    Caption = 'Field4';
                    Enabled = Enabled4;
                    Visible = Visible4;
                }
                field(Field5; TextField[5])
                {
                    CaptionClass = CaptionArray[5];
                    Caption = 'Field5';
                    Enabled = Enabled5;
                    Visible = Visible5;
                }
                field(Field6; TextField[6])
                {
                    CaptionClass = CaptionArray[6];
                    Caption = 'Field6';
                    Enabled = Enabled6;
                    Visible = Visible6;
                }
                field(Field7; TextField[7])
                {
                    CaptionClass = CaptionArray[7];
                    Caption = 'Field7';
                    Enabled = Enabled7;
                    Visible = Visible7;
                }
                field(Field8; TextField[8])
                {
                    CaptionClass = CaptionArray[8];
                    Caption = 'Field8';
                    Enabled = Enabled8;
                    Visible = Visible8;
                }
                field(Field9; TextField[9])
                {
                    CaptionClass = CaptionArray[9];
                    Caption = 'Field9';
                    Enabled = Enabled9;
                    Visible = Visible9;
                }
                field(Field10; TextField[10])
                {
                    CaptionClass = CaptionArray[10];
                    Caption = 'Field10';
                    Enabled = Enabled10;
                    Visible = Visible10;
                }
                field(Field11; TextField[11])
                {
                    CaptionClass = CaptionArray[11];
                    Caption = 'Field11';
                    Enabled = Enabled11;
                    Visible = Visible11;
                }
                field(Field12; TextField[12])
                {
                    CaptionClass = CaptionArray[12];
                    Caption = 'Field12';
                    Enabled = Enabled12;
                    Visible = Visible12;
                }
                field(Field13; TextField[13])
                {
                    CaptionClass = CaptionArray[13];
                    Caption = 'Field13';
                    Enabled = Enabled13;
                    Visible = Visible13;
                }
                field(Field14; TextField[14])
                {
                    CaptionClass = CaptionArray[14];
                    Caption = 'Field14';
                    Enabled = Enabled14;
                    Visible = Visible14;
                }
                field(Field15; TextField[15])
                {
                    CaptionClass = CaptionArray[15];
                    Caption = 'Field15';
                    Enabled = Enabled15;
                    Visible = Visible15;
                }
                field(Field16; TextField[16])
                {
                    CaptionClass = CaptionArray[16];
                    Caption = 'Field16';
                    Enabled = Enabled16;
                    Visible = Visible16;
                }
                field(Field17; TextField[17])
                {
                    CaptionClass = CaptionArray[17];
                    Caption = 'Field17';
                    Enabled = Enabled17;
                    Visible = Visible17;
                }
                field(Field18; TextField[18])
                {
                    CaptionClass = CaptionArray[18];
                    Caption = 'Field18';
                    Enabled = Enabled18;
                    Visible = Visible18;
                }
                field(Field19; TextField[19])
                {
                    CaptionClass = CaptionArray[19];
                    Caption = 'Field19';
                    Enabled = Enabled19;
                    Visible = Visible19;
                }
                field(Field20; TextField[20])
                {
                    CaptionClass = CaptionArray[20];
                    Caption = 'Field20';
                    Enabled = Enabled20;
                    Visible = Visible20;
                }
                field(Date1; DateField[1])
                {
                    CaptionClass = CaptionArray[21];
                    Caption = 'Date1';
                    Enabled = Enabled21;
                    Visible = Visible21;
                }
                field(Date2; DateField[2])
                {
                    CaptionClass = CaptionArray[22];
                    Caption = 'Date2';
                    Enabled = Enabled22;
                    Visible = Visible22;
                }
                field(Date3; DateField[3])
                {
                    CaptionClass = CaptionArray[23];
                    Caption = 'Date3';
                    Enabled = Enabled23;
                    Visible = Visible23;
                }
                field(Date4; DateField[4])
                {
                    CaptionClass = CaptionArray[24];
                    Caption = 'Date4';
                    Enabled = Enabled24;
                    Visible = Visible24;
                }
                field(Date5; DateField[5])
                {
                    CaptionClass = CaptionArray[25];
                    Caption = 'Date5';
                    Enabled = Enabled25;
                    Visible = Visible25;
                }
                field(Date6; DateField[6])
                {
                    CaptionClass = CaptionArray[26];
                    Caption = 'Date6';
                    Enabled = Enabled26;
                    Visible = Visible26;
                }
                field(Date7; DateField[7])
                {
                    CaptionClass = CaptionArray[27];
                    Caption = 'Date7';
                    Enabled = Enabled27;
                    Visible = Visible27;
                }
                field(Date8; DateField[8])
                {
                    CaptionClass = CaptionArray[28];
                    Caption = 'Date8';
                    Enabled = Enabled28;
                    Visible = Visible28;
                }
                field(Date9; DateField[9])
                {
                    CaptionClass = CaptionArray[29];
                    Caption = 'Date9';
                    Enabled = Enabled29;
                    Visible = Visible29;
                }
                field(Date10; DateField[10])
                {
                    CaptionClass = CaptionArray[30];
                    Caption = 'Date10';
                    Enabled = Enabled30;
                    Visible = Visible30;
                }
                field(Int1; IntField[1])
                {
                    CaptionClass = CaptionArray[31];
                    Caption = 'Int1';
                    Enabled = Enabled31;
                    Visible = Visible31;
                }
                field(Int2; IntField[2])
                {
                    CaptionClass = CaptionArray[32];
                    Caption = 'Int2';
                    Enabled = Enabled32;
                    Visible = Visible32;
                }
                field(Int3; IntField[3])
                {
                    CaptionClass = CaptionArray[33];
                    Caption = 'Int3';
                    Enabled = Enabled33;
                    Visible = Visible33;
                }
                field(Int4; IntField[4])
                {
                    CaptionClass = CaptionArray[34];
                    Caption = 'Int4';
                    Enabled = Enabled34;
                    Visible = Visible34;
                }
                field(Int5; IntField[5])
                {
                    CaptionClass = CaptionArray[35];
                    Caption = 'Int5';
                    Enabled = Enabled35;
                    Visible = Visible35;
                }
                field(Int6; IntField[6])
                {
                    CaptionClass = CaptionArray[36];
                    Caption = 'Int6';
                    Enabled = Enabled36;
                    Visible = Visible36;
                }
                field(Int7; IntField[7])
                {
                    CaptionClass = CaptionArray[37];
                    Caption = 'Int7';
                    Enabled = Enabled37;
                    Visible = Visible37;
                }
                field(Int8; IntField[8])
                {
                    CaptionClass = CaptionArray[38];
                    Caption = 'Int8';
                    Enabled = Enabled38;
                    Visible = Visible38;
                }
                field(Int9; IntField[9])
                {
                    CaptionClass = CaptionArray[39];
                    Caption = 'Int9';
                    Enabled = Enabled39;
                    Visible = Visible39;
                }
                field(Int10; IntField[10])
                {
                    CaptionClass = CaptionArray[40];
                    Caption = 'Int10';
                    Enabled = Enabled40;
                    Visible = Visible40;
                }
                field(Bool1; BoolField[1])
                {
                    CaptionClass = CaptionArray[41];
                    Caption = 'Bool1';
                    Enabled = Enabled41;
                    Visible = Visible41;
                }
                field(Bool2; BoolField[2])
                {
                    CaptionClass = CaptionArray[42];
                    Caption = 'Bool2';
                    Enabled = Enabled42;
                    Visible = Visible42;
                }
                field(Bool3; BoolField[3])
                {
                    CaptionClass = CaptionArray[43];
                    Caption = 'Bool3';
                    Enabled = Enabled43;
                    Visible = Visible43;
                }
                field(Bool4; BoolField[4])
                {
                    CaptionClass = CaptionArray[44];
                    Caption = 'Bool4';
                    Enabled = Enabled44;
                    Visible = Visible44;
                }
                field(Bool5; BoolField[5])
                {
                    CaptionClass = CaptionArray[45];
                    Caption = 'Bool5';
                    Enabled = Enabled45;
                    Visible = Visible45;
                }
                field(Bool6; BoolField[6])
                {
                    CaptionClass = CaptionArray[46];
                    Caption = 'Bool6';
                    Enabled = Enabled46;
                    Visible = Visible46;
                }
                field(Bool7; BoolField[7])
                {
                    CaptionClass = CaptionArray[47];
                    Caption = 'Bool7';
                    Enabled = Enabled47;
                    Visible = Visible47;
                }
                field(Bool8; BoolField[8])
                {
                    CaptionClass = CaptionArray[48];
                    Caption = 'Bool8';
                    Enabled = Enabled48;
                    Visible = Visible48;
                }
                field(Bool9; BoolField[9])
                {
                    CaptionClass = CaptionArray[49];
                    Caption = 'Bool9';
                    Enabled = Enabled49;
                    Visible = Visible49;
                }
                field(Bool10; BoolField[10])
                {
                    CaptionClass = CaptionArray[50];
                    Caption = 'Bool10';
                    Enabled = Enabled50;
                    Visible = Visible50;
                }
                field(Double1; DoubleField[1])
                {
                    CaptionClass = CaptionArray[51];
                    Caption = 'Double1';
                    Enabled = Enabled51;
                    Visible = Visible51;
                }
                field(Double2; DoubleField[2])
                {
                    CaptionClass = CaptionArray[52];
                    Caption = 'Double2';
                    Enabled = Enabled52;
                    Visible = Visible52;
                }
                field(Double3; DoubleField[3])
                {
                    CaptionClass = CaptionArray[53];
                    Caption = 'Double3';
                    Enabled = Enabled53;
                    Visible = Visible53;
                }
                field(Double4; DoubleField[4])
                {
                    CaptionClass = CaptionArray[54];
                    Caption = 'Double4';
                    Enabled = Enabled54;
                    Visible = Visible54;
                }
                field(Double5; DoubleField[5])
                {
                    CaptionClass = CaptionArray[55];
                    Caption = 'Double5';
                    Enabled = Enabled55;
                    Visible = Visible55;
                }
                field(Double6; DoubleField[6])
                {
                    CaptionClass = CaptionArray[56];
                    Caption = 'Double6';
                    Enabled = Enabled56;
                    Visible = Visible56;
                }
                field(Double7; DoubleField[7])
                {
                    CaptionClass = CaptionArray[57];
                    Caption = 'Double7';
                    Enabled = Enabled57;
                    Visible = Visible57;
                }
                field(Double8; DoubleField[8])
                {
                    CaptionClass = CaptionArray[58];
                    Caption = 'Double8';
                    Enabled = Enabled58;
                    Visible = Visible58;
                }
                field(Double9; DoubleField[9])
                {
                    CaptionClass = CaptionArray[59];
                    Caption = 'Double9';
                    Enabled = Enabled59;
                    Visible = Visible59;
                }
                field(Double10; DoubleField[10])
                {
                    CaptionClass = CaptionArray[60];
                    Caption = 'Double10';
                    Enabled = Enabled60;
                    Visible = Visible60;
                }
            }
        }
        area(factboxes)
        {
            part(Filelist; "ECMBridge FileList")
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Save)
            {
                Caption = 'Archive';
                Image = Archive;
                InFooterBar = true;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if IsInEditMode then
                        UpdateDocument()
                    else
                        SaveDocument();
                    CurrPage.Close;
                end;
            }
            action(AddFile)
            {
                Caption = 'Archive';
                Image = GetSourceDoc;
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    FMLoc: Codeunit "File Management";
                    FilenameLoc: Text;
                    i: Integer;
                    StillSearching: Boolean;
                begin
                    FilenameLoc := FMLoc.UploadFile(SelectFileTxt, '');
                    if FilenameLoc = '' then
                        exit;
                    i := 1;
                    StillSearching := true;
                    while (i <= 100) and (StillSearching) do begin
                        if FilesArray[i] = '' then begin
                            FilesArray[i] := FilenameLoc;
                            StillSearching := false;
                            CurrPage.Filelist.PAGE.AddFile(FMLoc.GetFileName(FilenameLoc));
                            FileIsUrlArray[i] := false;
                        end;
                        i += 1;
                    end;
                end;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Archived := false;
        ArchiveAction();
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        if (not Archived) and (CloseAction = ACTION::OK) then begin
            exit(Confirm(QuitWithoutArchingTxt));
        end;
    end;

    var
        TextField: array[20] of Text[250];
        DateField: array[10] of Date;
        IntField: array[10] of Integer;
        BoolField: array[10] of Boolean;
        DoubleField: array[10] of Decimal;
        CaptionArray: array[60] of Text[50];
        DataTypeArray: array[60] of Text[20];
        IdArray: array[60] of Text[50];
        FilesArray: array[100] of Text;
        FileIsUrlArray: array[100] of Boolean;
        CurrIndex: Integer;
        TableID: Integer;
        RecPosition: Text[1024];
        BigData: Variant;
        Categories: Text[1024];
        ReturnValue: Text;
        ECMBridge: Codeunit "ECMBridge Serverside";
        FieldMapNo: Integer;
        ParameterBuilder: DotNet ParameterBuilder;
        EcmBridgeQuery: DotNet Query;
        FieldIsVisible: array[60] of Boolean;
        FieldIsEnabled: array[60] of Boolean;
        EcmBridgeConfig: DotNet Configuration;
        FieldArray: DotNet Array;
        ECMArea: Text[100];
        ECMRecord: Text[100];
        ECMDocType: Text[100];
        Archived: Boolean;
        IsInEditMode: Boolean;
        Visible1: Boolean;
        Visible2: Boolean;
        Visible3: Boolean;
        Visible4: Boolean;
        Visible5: Boolean;
        Visible6: Boolean;
        Visible7: Boolean;
        Visible8: Boolean;
        Visible9: Boolean;
        Visible10: Boolean;
        Visible11: Boolean;
        Visible12: Boolean;
        Visible13: Boolean;
        Visible14: Boolean;
        Visible15: Boolean;
        Visible16: Boolean;
        Visible17: Boolean;
        Visible18: Boolean;
        Visible19: Boolean;
        Visible20: Boolean;
        Visible21: Boolean;
        Visible22: Boolean;
        Visible23: Boolean;
        Visible24: Boolean;
        Visible25: Boolean;
        Visible26: Boolean;
        Visible27: Boolean;
        Visible28: Boolean;
        Visible29: Boolean;
        Visible30: Boolean;
        Visible31: Boolean;
        Visible32: Boolean;
        Visible33: Boolean;
        Visible34: Boolean;
        Visible35: Boolean;
        Visible36: Boolean;
        Visible37: Boolean;
        Visible38: Boolean;
        Visible39: Boolean;
        Visible40: Boolean;
        Visible41: Boolean;
        Visible42: Boolean;
        Visible43: Boolean;
        Visible44: Boolean;
        Visible45: Boolean;
        Visible46: Boolean;
        Visible47: Boolean;
        Visible48: Boolean;
        Visible49: Boolean;
        Visible50: Boolean;
        Visible51: Boolean;
        Visible52: Boolean;
        Visible53: Boolean;
        Visible54: Boolean;
        Visible55: Boolean;
        Visible56: Boolean;
        Visible57: Boolean;
        Visible58: Boolean;
        Visible59: Boolean;
        Visible60: Boolean;
        Enabled1: Boolean;
        Enabled2: Boolean;
        Enabled3: Boolean;
        Enabled4: Boolean;
        Enabled5: Boolean;
        Enabled6: Boolean;
        Enabled7: Boolean;
        Enabled8: Boolean;
        Enabled9: Boolean;
        Enabled10: Boolean;
        Enabled11: Boolean;
        Enabled12: Boolean;
        Enabled13: Boolean;
        Enabled14: Boolean;
        Enabled15: Boolean;
        Enabled16: Boolean;
        Enabled17: Boolean;
        Enabled18: Boolean;
        Enabled19: Boolean;
        Enabled20: Boolean;
        Enabled21: Boolean;
        Enabled22: Boolean;
        Enabled23: Boolean;
        Enabled24: Boolean;
        Enabled25: Boolean;
        Enabled26: Boolean;
        Enabled27: Boolean;
        Enabled28: Boolean;
        Enabled29: Boolean;
        Enabled30: Boolean;
        Enabled31: Boolean;
        Enabled32: Boolean;
        Enabled33: Boolean;
        Enabled34: Boolean;
        Enabled35: Boolean;
        Enabled36: Boolean;
        Enabled37: Boolean;
        Enabled38: Boolean;
        Enabled39: Boolean;
        Enabled40: Boolean;
        Enabled41: Boolean;
        Enabled42: Boolean;
        Enabled43: Boolean;
        Enabled44: Boolean;
        Enabled45: Boolean;
        Enabled46: Boolean;
        Enabled47: Boolean;
        Enabled48: Boolean;
        Enabled49: Boolean;
        Enabled50: Boolean;
        Enabled51: Boolean;
        Enabled52: Boolean;
        Enabled53: Boolean;
        Enabled54: Boolean;
        Enabled55: Boolean;
        Enabled56: Boolean;
        Enabled57: Boolean;
        Enabled58: Boolean;
        Enabled59: Boolean;
        Enabled60: Boolean;
        QuitWithoutArchingTxt: Label 'Das Dokument wurde nicht archiviert\Wollen Sie trotzdem beenden?';
        SelectFileTxt: Label 'Please select a file';

    [Scope('Internal')]
    procedure SetVisible(Index: Integer)
    begin
        // FieldIsVisible[Index] := TRUE;
    end;

    [Scope('Internal')]
    procedure Initialize(TableNamePar: Text[250]; RecPositionPar: Text[1024]; DataPar: Text; CategoryPar: Text[1024]; FieldMapNoPar: Integer)
    begin
        IsInEditMode := false;
        TableID := ECMBridge.GetTableID(TableNamePar);
        RecPosition := RecPositionPar;
        BigData := DataPar;
        Categories := CategoryPar;
        FieldMapNo := FieldMapNoPar;
        ECMBridge.InitECMBridge();
    end;

    [Scope('Internal')]
    procedure ArchiveAction()
    var
        RecRefLoc: RecordRef;
        Category1Loc: Text;
        Category2Loc: Text;
    begin
        Category1Loc := ConvertStr(Categories, ',', '\');
        Category2Loc := ConvertStr(Category1Loc, '/', ',') + ',,,';
        ECMArea := ConvertStr(SelectStr(1, Category2Loc), '\', ',');
        ECMRecord := ConvertStr(SelectStr(2, Category2Loc), '\', ',');
        ECMDocType := ConvertStr(SelectStr(3, Category2Loc), '\', ',');
        if not IsInEditMode then begin
            RecRefLoc.Open(TableID);
            RecRefLoc.SetPosition(RecPosition);
            if RecRefLoc.Get(RecRefLoc.RecordId) then begin
                if FieldMapNo = 0 then
                    ReturnValue := ECMBridge.PerformDefaultMappingAktenplan(0, RecRefLoc.Name, RecRefLoc.GetPosition(false), Categories)
                else
                    ReturnValue := ECMBridge.PerformMappingAktenplan(0, RecRefLoc.Name, RecRefLoc.GetPosition(false), FieldMapNo, Categories);
                //  IF EcmBridgeAddinInitialized THEN BEGIN
                //    CurrPage.NavBridgeAddin.DisassembleEMail := EcmBridgeSetup.DisassembleEMail;
                //    CurrPage.NavBridgeAddin.SetFieldValues(ReturnValue);
                //    CurrPage.NavBridgeAddin.AddFiles(BigData);
                //  END;
                ParameterBuilder := ParameterBuilder.ParameterBuilder;
                ParameterBuilder.ParseParameterString(ReturnValue);
                InitializeFields();
            end;
        end;
    end;

    local procedure InitializeFields()
    var
        FieldsLoc: DotNet List_Of_T;
        FieldLoc: DotNet Field;
        IndexText: Integer;
        IndexDate: Integer;
        IndexInt: Integer;
        IndexBool: Integer;
        IndexDouble: Integer;
        i: Integer;
        FieldDescLoc: DotNet FieldDescription;
        CategoryLoc: Text;
    begin
        for i := 1 to 60 do begin
            FieldIsEnabled[i] := false;
            FieldIsVisible[i] := false;
            CaptionArray[i] := '';
            IdArray[i] := '';
            DataTypeArray[i] := '';
        end;

        FieldsLoc := ParameterBuilder.Fields();
        EcmBridgeConfig := EcmBridgeConfig.Configuration(ECMBridge.GetClientSession());
        if IsInEditMode then begin
            CategoryLoc := ECMArea;
            if ECMRecord <> '' then begin
                CategoryLoc += '/' + ECMRecord;
                if ECMDocType <> '' then begin
                    CategoryLoc += '/' + ECMDocType;
                end;
            end;
            FieldArray := EcmBridgeConfig.Fields(CategoryLoc);
            for i := 0 to (FieldArray.Length - 1) do begin
                FieldDescLoc := FieldDescLoc.FieldDescription;
                FieldDescLoc := FieldArray.GetValue(i);
                if ParameterBuilder.GetFieldByName(FieldDescLoc.Name) = '' then begin
                    ParameterBuilder.AddField(FieldDescLoc.Name, '', true, true, 100000 + i, false, FieldDescLoc.DataType);
                end;
            end;
        end else
            FieldArray := EcmBridgeConfig.Fields('');

        FieldsLoc := ParameterBuilder.Fields();
        foreach FieldLoc in FieldsLoc do begin
            if FieldLoc.Visible then begin
                case UpperCase(FieldLoc.DataType) of
                    'STRING':
                        begin
                            if IndexText < 20 then begin
                                IndexText += 1;
                                FieldIsVisible[IndexText] := true;
                                FieldIsEnabled[IndexText] := FieldLoc.Enabled;
                                TextField[IndexText] := FieldLoc.Value;
                                CaptionArray[IndexText] := GetFieldInfo(IndexText, FieldLoc.Name);
                            end;
                        end;
                    'DATETIME':
                        begin
                            if IndexDate < 10 then begin
                                IndexDate += 1;
                                FieldIsVisible[IndexDate + 20] := true;
                                FieldIsEnabled[IndexDate + 20] := FieldLoc.Enabled;
                                Evaluate(DateField[IndexDate], FieldLoc.Value);
                                CaptionArray[IndexDate + 20] := GetFieldInfo(IndexDate + 20, FieldLoc.Name);
                            end;
                        end;
                    'INT64':
                        begin
                            if IndexInt < 10 then begin
                                IndexInt += 1;
                                FieldIsVisible[IndexInt + 30] := true;
                                FieldIsEnabled[IndexInt + 30] := FieldLoc.Enabled;
                                Evaluate(IntField[IndexInt], FieldLoc.Value);
                                CaptionArray[IndexInt + 30] := GetFieldInfo(IndexInt + 30, FieldLoc.Name);
                            end;
                        end;
                    'BOOL':
                        begin
                            if IndexBool < 10 then begin
                                IndexBool += 1;
                                FieldIsVisible[IndexBool + 40] := true;
                                FieldIsEnabled[IndexBool + 40] := FieldLoc.Enabled;
                                Evaluate(BoolField[IndexBool], FieldLoc.Value);
                                CaptionArray[IndexBool + 40] := GetFieldInfo(IndexBool + 40, FieldLoc.Name);
                            end;
                        end;
                    'DOUBLE':
                        begin
                            if IndexDouble < 10 then begin
                                IndexDouble += 1;
                                FieldIsVisible[IndexDouble + 50] := true;
                                FieldIsEnabled[IndexDouble + 50] := FieldLoc.Enabled;
                                Evaluate(DoubleField[IndexDouble], FieldLoc.Value);
                                CaptionArray[IndexDouble + 50] := GetFieldInfo(IndexDouble + 50, FieldLoc.Name);
                            end;
                        end;
                end;
            end;
        end;
        InitializeFieldProperties();
    end;

    local procedure InitializeFieldProperties()
    begin
        Visible1 := FieldIsVisible[1];
        Visible2 := FieldIsVisible[2];
        Visible3 := FieldIsVisible[3];
        Visible4 := FieldIsVisible[4];
        Visible5 := FieldIsVisible[5];
        Visible6 := FieldIsVisible[6];
        Visible7 := FieldIsVisible[7];
        Visible8 := FieldIsVisible[8];
        Visible9 := FieldIsVisible[9];
        Visible10 := FieldIsVisible[10];
        Visible11 := FieldIsVisible[11];
        Visible12 := FieldIsVisible[12];
        Visible13 := FieldIsVisible[13];
        Visible14 := FieldIsVisible[14];
        Visible15 := FieldIsVisible[15];
        Visible16 := FieldIsVisible[16];
        Visible17 := FieldIsVisible[17];
        Visible18 := FieldIsVisible[18];
        Visible19 := FieldIsVisible[19];
        Visible20 := FieldIsVisible[20];
        Visible21 := FieldIsVisible[21];
        Visible22 := FieldIsVisible[22];
        Visible23 := FieldIsVisible[23];
        Visible24 := FieldIsVisible[24];
        Visible25 := FieldIsVisible[25];
        Visible26 := FieldIsVisible[26];
        Visible27 := FieldIsVisible[27];
        Visible28 := FieldIsVisible[28];
        Visible29 := FieldIsVisible[29];
        Visible30 := FieldIsVisible[30];
        Visible31 := FieldIsVisible[31];
        Visible32 := FieldIsVisible[32];
        Visible33 := FieldIsVisible[33];
        Visible34 := FieldIsVisible[34];
        Visible35 := FieldIsVisible[35];
        Visible36 := FieldIsVisible[36];
        Visible37 := FieldIsVisible[37];
        Visible38 := FieldIsVisible[38];
        Visible39 := FieldIsVisible[39];
        Visible40 := FieldIsVisible[40];
        Visible41 := FieldIsVisible[41];
        Visible42 := FieldIsVisible[42];
        Visible43 := FieldIsVisible[43];
        Visible44 := FieldIsVisible[44];
        Visible45 := FieldIsVisible[45];
        Visible46 := FieldIsVisible[46];
        Visible47 := FieldIsVisible[47];
        Visible48 := FieldIsVisible[48];
        Visible49 := FieldIsVisible[49];
        Visible50 := FieldIsVisible[50];
        Visible51 := FieldIsVisible[51];
        Visible52 := FieldIsVisible[52];
        Visible53 := FieldIsVisible[53];
        Visible54 := FieldIsVisible[54];
        Visible55 := FieldIsVisible[55];
        Visible56 := FieldIsVisible[56];
        Visible57 := FieldIsVisible[57];
        Visible58 := FieldIsVisible[58];
        Visible59 := FieldIsVisible[59];
        Visible60 := FieldIsVisible[60];

        Enabled1 := FieldIsEnabled[1];
        Enabled2 := FieldIsEnabled[2];
        Enabled3 := FieldIsEnabled[3];
        Enabled4 := FieldIsEnabled[4];
        Enabled5 := FieldIsEnabled[5];
        Enabled6 := FieldIsEnabled[6];
        Enabled7 := FieldIsEnabled[7];
        Enabled8 := FieldIsEnabled[8];
        Enabled9 := FieldIsEnabled[9];
        Enabled10 := FieldIsEnabled[10];
        Enabled11 := FieldIsEnabled[11];
        Enabled12 := FieldIsEnabled[12];
        Enabled13 := FieldIsEnabled[13];
        Enabled14 := FieldIsEnabled[14];
        Enabled15 := FieldIsEnabled[15];
        Enabled16 := FieldIsEnabled[16];
        Enabled17 := FieldIsEnabled[17];
        Enabled18 := FieldIsEnabled[18];
        Enabled19 := FieldIsEnabled[19];
        Enabled20 := FieldIsEnabled[20];
        Enabled21 := FieldIsEnabled[21];
        Enabled22 := FieldIsEnabled[22];
        Enabled23 := FieldIsEnabled[23];
        Enabled24 := FieldIsEnabled[24];
        Enabled25 := FieldIsEnabled[25];
        Enabled26 := FieldIsEnabled[26];
        Enabled27 := FieldIsEnabled[27];
        Enabled28 := FieldIsEnabled[28];
        Enabled29 := FieldIsEnabled[29];
        Enabled30 := FieldIsEnabled[30];
        Enabled31 := FieldIsEnabled[31];
        Enabled32 := FieldIsEnabled[32];
        Enabled33 := FieldIsEnabled[33];
        Enabled34 := FieldIsEnabled[34];
        Enabled35 := FieldIsEnabled[35];
        Enabled36 := FieldIsEnabled[36];
        Enabled37 := FieldIsEnabled[37];
        Enabled38 := FieldIsEnabled[38];
        Enabled39 := FieldIsEnabled[39];
        Enabled40 := FieldIsEnabled[40];
        Enabled41 := FieldIsEnabled[41];
        Enabled42 := FieldIsEnabled[42];
        Enabled43 := FieldIsEnabled[43];
        Enabled44 := FieldIsEnabled[44];
        Enabled45 := FieldIsEnabled[45];
        Enabled46 := FieldIsEnabled[46];
        Enabled47 := FieldIsEnabled[47];
        Enabled48 := FieldIsEnabled[48];
        Enabled49 := FieldIsEnabled[49];
        Enabled50 := FieldIsEnabled[50];
        Enabled51 := FieldIsEnabled[51];
        Enabled52 := FieldIsEnabled[52];
        Enabled53 := FieldIsEnabled[53];
        Enabled54 := FieldIsEnabled[54];
        Enabled55 := FieldIsEnabled[55];
        Enabled56 := FieldIsEnabled[56];
        Enabled57 := FieldIsEnabled[57];
        Enabled58 := FieldIsEnabled[58];
        Enabled59 := FieldIsEnabled[59];
        Enabled60 := FieldIsEnabled[60];
    end;

    local procedure GetFieldInfo(IndexPar: Integer; FieldNamePar: Text[100]) Caption: Text[100]
    var
        DisplayNameLoc: Text[250];
        FieldDescLoc: DotNet FieldDescription;
        iLoc: Integer;
    begin
        Caption := FieldNamePar;
        for iLoc := 0 to (FieldArray.Length - 1) do begin
            FieldDescLoc := FieldDescLoc.FieldDescription;
            FieldDescLoc := FieldArray.GetValue(iLoc);
            if FieldDescLoc.Name = FieldNamePar then begin
                Caption := FieldDescLoc.DisplayName;
                IdArray[IndexPar] := FieldNamePar;
                DataTypeArray[IndexPar] := FieldDescLoc.DataType;
            end;
        end;
    end;

    local procedure SaveDocument()
    var
        i: Integer;
        BuilderLoc: DotNet ParameterBuilder;
        ArchivingLoc: DotNet IndexArchiving;
        CategoryLoc: Text;
        IdLoc: Text;
        ValueLoc: Variant;
    begin
        ArchivingLoc := ArchivingLoc.IndexArchiving(ECMBridge.GetClientSession());
        BuilderLoc := BuilderLoc.ParameterBuilder();
        CategoryLoc := ECMArea;
        if ECMRecord <> '' then begin
            CategoryLoc += '/' + ECMRecord;
            if ECMDocType <> '' then begin
                CategoryLoc += '/' + ECMDocType;
            end;
        end;
        BuilderLoc.Category := CategoryLoc;
        for i := 1 to 60 do begin
            if IdArray[i] <> '' then begin
                if i <= 20 then
                    ValueLoc := TextField[i];
                if (i > 20) and (i <= 30) then
                    ValueLoc := Format(DateField[i - 20]);
                if (i > 30) and (i <= 40) then
                    ValueLoc := IntField[i - 30];
                if (i > 40) and (i <= 50) then
                    ValueLoc := BoolField[i - 40];
                if i > 50 then
                    ValueLoc := DoubleField[i - 50];
                if (i <= 20) and (StrPos(ValueLoc, ';') > 0) and IsMultiValue(CategoryLoc, IdArray[i]) then begin
                    repeat
                        BuilderLoc.AddField(IdArray[i], CopyStr(ValueLoc, 1, StrPos(ValueLoc, ';') - 1), true, true, i, false, DataTypeArray[i]);
                        ValueLoc := CopyStr(ValueLoc, StrPos(ValueLoc, ';') + 1);
                    until (StrPos(ValueLoc, ';') = 0);
                    BuilderLoc.AddField(IdArray[i], ValueLoc, true, true, i, false, DataTypeArray[i]);
                end else
                    BuilderLoc.AddField(IdArray[i], ValueLoc, true, true, i, false, DataTypeArray[i]);
            end;
        end;
        ArchivingLoc.SetFieldValues(BuilderLoc.GetParameterString());

        for i := 1 to 100 do begin
            if FilesArray[i] <> '' then begin
                if FileIsUrlArray[i] then
                    ArchivingLoc.AddFileFromUrl(FilesArray[i])
                else
                    ArchivingLoc.AddFile(FilesArray[i]);
            end;
        end;
        for i := 1 to 100 do begin
            if CurrPage.Filelist.PAGE.GetFileUrl(i) <> '' then
                ArchivingLoc.AddFileFromUrl(CurrPage.Filelist.PAGE.GetFileUrl(i));
        end;

        IdLoc := ArchivingLoc.SaveAndGetId();
        Archived := true;
    end;

    [Scope('Internal')]
    procedure AddUrl(Url: Text)
    var
        i: Integer;
        StillSearching: Boolean;
    begin
        i := 1;
        StillSearching := true;
        while (i <= 100) and (StillSearching) do begin
            if FilesArray[i] = '' then begin
                FilesArray[i] := Url;
                StillSearching := false;
                CurrPage.Filelist.PAGE.AddFile(GetFileName(Url));
                FileIsUrlArray[i] := true;
            end;
            i += 1;
        end;
    end;

    local procedure GetFileName(Url: Text): Text
    var
        PosLoc: Integer;
    begin
        PosLoc := StrPos(Url, ';');
        exit(CopyStr(Url, 1, PosLoc - 1));
    end;

    [Scope('Internal')]
    procedure InitializeEdit(Uid: Text[250])
    var
        ParamLoc: Text;
        DocCountLoc: Integer;
        i: Integer;
    begin
        if CopyStr(Uid, 1, 1) = '0' then
            Uid := CopyStr(Uid, 2);
        IsInEditMode := true;
        ECMBridge.InitECMBridge;
        ParameterBuilder := ParameterBuilder.ParameterBuilder;
        ParameterBuilder.AddField('$Id', Uid, true, true, 1, true, 'STRING');
        ParamLoc := ParameterBuilder.GetParameterString();
        EcmBridgeQuery := EcmBridgeQuery.Query(ECMBridge.GetClientSession);
        EcmBridgeQuery.SetFieldValues(ParamLoc);
        DocCountLoc := EcmBridgeQuery.Search();
        if DocCountLoc < 1 then
            exit;

        ParamLoc := EcmBridgeQuery.GetIndexValues();
        ParameterBuilder.ParseParameterString(ParamLoc);
        Categories := EcmBridgeQuery.GetCategory;

        InitializeFields();
        for i := 0 to EcmBridgeQuery.FileCount - 1 do begin
            FilesArray[i + 1] := EcmBridgeQuery.FileName(i);
            CurrPage.Filelist.PAGE.AddFile(EcmBridgeQuery.FileName(i));
            FileIsUrlArray[i + 1] := false;
        end;
    end;

    local procedure UpdateDocument()
    var
        i: Integer;
        BuilderLoc: DotNet ParameterBuilder;
        ArchivingLoc: DotNet IndexArchiving;
        CategoryLoc: Text;
        IdLoc: Text;
        ValueLoc: Variant;
    begin
        BuilderLoc := BuilderLoc.ParameterBuilder();
        CategoryLoc := ECMArea;
        if ECMRecord <> '' then begin
            CategoryLoc += '/' + ECMRecord;
            if ECMDocType <> '' then begin
                CategoryLoc += '/' + ECMDocType;
            end;
        end;
        BuilderLoc.Category := CategoryLoc;
        for i := 1 to 60 do begin
            if IdArray[i] <> '' then begin
                if i <= 20 then
                    ValueLoc := TextField[i];
                if (i > 20) and (i <= 30) then
                    ValueLoc := Format(DateField[i - 20]);
                if (i > 30) and (i <= 40) then
                    ValueLoc := IntField[i - 30];
                if (i > 40) and (i <= 50) then
                    ValueLoc := BoolField[i - 40];
                if i > 50 then
                    ValueLoc := DoubleField[i - 50];
                if (i <= 20) and (StrPos(ValueLoc, ';') > 0) and IsMultiValue(CategoryLoc, IdArray[i]) then begin
                    repeat
                        BuilderLoc.AddField(IdArray[i], CopyStr(ValueLoc, 1, StrPos(ValueLoc, ';') - 1), true, true, i, false, DataTypeArray[i]);
                        ValueLoc := CopyStr(ValueLoc, StrPos(ValueLoc, ';') + 1);
                    until (StrPos(ValueLoc, ';') = 0);
                    BuilderLoc.AddField(IdArray[i], ValueLoc, true, true, i, false, DataTypeArray[i]);
                end else
                    BuilderLoc.AddField(IdArray[i], ValueLoc, true, true, i, false, DataTypeArray[i]);
            end;
        end;
        EcmBridgeQuery.Category := CategoryLoc;
        EcmBridgeQuery.SetIndexValues(BuilderLoc.GetParameterString());

        for i := 1 to 100 do begin
            if CurrPage.Filelist.PAGE.GetFileUrl(i) <> '' then
                EcmBridgeQuery.AddFileFromUrl(CurrPage.Filelist.PAGE.GetFileUrl(i));
        end;

        IdLoc := EcmBridgeQuery.UpdateAndGetId;
        Archived := true;
    end;

    local procedure IsMultiValue(CategoryPar: Text[1024]; NamePar: Text[250]) RetVal: Boolean
    var
        FieldArrayLoc: DotNet Array;
        i: Integer;
        FieldDescLoc: DotNet FieldDescription;
    begin
        EcmBridgeConfig := EcmBridgeConfig.Configuration(ECMBridge.GetClientSession());
        FieldArrayLoc := EcmBridgeConfig.Fields(CategoryPar);
        for i := 0 to (FieldArray.Length - 1) do begin
            FieldDescLoc := FieldArray.GetValue(i);
            if FieldDescLoc.Name = NamePar then begin
                RetVal := FieldDescLoc.MultiValue;
                exit(RetVal);
            end;
        end;
    end;
}

