page 5408953 "HISECMBridge Hitlist List"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // Module : ECMBridge
    // ---------------------------------------------------------------
    // Dev Name
    // ---------------------------------------------------------------
    // kha Klaus Haslach
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2019-01-15  kha               created

    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    PromotedActionCategories = 'New,Process,Report,Filter,Document,Export';
    ShowFilter = false;
    SourceTable = "ECMBridge Hitlist";
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            repeater("<Control1000000000>")
            {
                Caption = 'Documents';
                FreezeColumn = Value1;
                IndentationColumn = Indent;
                IndentationControls = Value1;
                ShowAsTree = true;
                field(Indent; Indent)
                {
                    Visible = false;
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(Uid; Uid)
                {
                    ApplicationArea = All;
                    Visible = false;
                }
                field(FileCount; FileCount)
                {
                }
                field(Value1; Value1)
                {
                    ApplicationArea = All;
                    AssistEdit = true;
                    CaptionClass = CaptionArray[1];
                    Editable = false;
                    Visible = Visible1;

                    trigger OnAssistEdit()
                    begin
                        ShowDocument;
                    end;
                }
                field(Value2; Value2)
                {
                    ApplicationArea = All;
                    CaptionClass = CaptionArray[2];
                    Editable = false;
                    Enabled = false;
                    Visible = Visible2;
                }
                field(Value3; Value3)
                {
                    ApplicationArea = All;
                    CaptionClass = CaptionArray[3];
                    Editable = false;
                    Enabled = false;
                    Visible = Visible3;
                }
                field(Value4; Value4)
                {
                    ApplicationArea = All;
                    CaptionClass = CaptionArray[4];
                    Editable = false;
                    Enabled = false;
                    Visible = Visible4;
                }
                field(Value5; Value5)
                {
                    ApplicationArea = All;
                    CaptionClass = CaptionArray[5];
                    Editable = false;
                    Enabled = false;
                    Visible = Visible6;
                }
                field(Value6; Value6)
                {
                    ApplicationArea = All;
                    CaptionClass = CaptionArray[6];
                    Editable = false;
                    Enabled = false;
                    Visible = Visible6;
                }
                field(Value7; Value7)
                {
                    ApplicationArea = All;
                    CaptionClass = CaptionArray[7];
                    Editable = false;
                    Enabled = false;
                    Visible = Visible7;
                }
                field(Value8; Value8)
                {
                    ApplicationArea = All;
                    CaptionClass = CaptionArray[8];
                    Editable = false;
                    Enabled = false;
                    Visible = Visible8;
                }
                field(Value9; Value9)
                {
                    ApplicationArea = All;
                    CaptionClass = CaptionArray[9];
                    Editable = false;
                    Enabled = false;
                    Visible = Visible9;
                }
                field(Value10; Value10)
                {
                    ApplicationArea = All;
                    CaptionClass = CaptionArray[10];
                    Editable = false;
                    Enabled = false;
                    Visible = Visible10;
                }
            }
        }
        area(factboxes)
        {
            part(Fieldlist; "ECMBridge FieldList")
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Refresh List")
            {
                Caption = 'Refresh List';
                Image = Reuse;
                Promoted = true;
                PromotedCategory = Category5;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    LoadDocuments;
                end;
            }
            group("&Document filter")
            {
                Caption = '&Document filter';
                Image = "Filter";
                action("Set Document Filter")
                {
                    Caption = 'Set Document Filter';
                    Image = "Filter";
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        if FieldMapNo = 0 then
                            FieldMapNo := ECMBridge.GetDefaultFieldmapNo(2, TableNames);
                        DocumentFilter := ECMBridge.GetDynamicFilter(DocumentFilter, FieldMapNo);
                        LoadDocuments;
                    end;
                }
                action("Reset Document Filter")
                {
                    Caption = 'Reset Document Filter';
                    Image = Delete;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        DocumentFilter := '';
                        LoadDocuments;
                    end;
                }
            }
            group("Do&kument")
            {
                Caption = 'Do&kument';
                Image = Document;
                action("Show files")
                {
                    Caption = 'Show files';
                    Image = ShowSelected;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        ShowDocument;
                    end;
                }
                action("Edit Document")
                {
                    Caption = 'Edit Document';
                    Image = EditAttachment;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        EditDocumentLoc: Page "ECMBridge Indexing";
                        text001: Label 'Please select exactly one document to edit';
                    begin
                        if Uid = '' then begin
                            Message(text001);
                        end else begin
                            Clear(EditDocumentLoc);
                            EditDocumentLoc.InitializeEdit(Uid);
                            EditDocumentLoc.RunModal;
                        end;
                    end;
                }
                action("Archive Files")
                {
                    Caption = 'Archive Files';
                    Image = Archive;
                    Promoted = true;
                    PromotedCategory = Category5;
                    PromotedIsBig = true;
                    Visible = false;

                    trigger OnAction()
                    var
                        ArchivingByButtonLoc: Page ArchivingByFileplan;
                        RecRefLoc: RecordRef;
                    begin
                        // RecRefLoc.OPEN(ECMBridge.GetTableID(TableNames));
                        // RecRefLoc.SETPOSITION(RecPosition);
                        // CLEAR(ArchivingByButtonLoc);
                        // ArchivingByButtonLoc.InitECMBridge(RecRefLoc.NAME,RecRefLoc.GETPOSITION(FALSE),'',Categories,0);
                        // ArchivingByButtonLoc.RUNMODAL;
                    end;
                }
                action("Remove Documents")
                {
                    Caption = 'Remove Documents';
                    Image = DeleteExpiredComponents;

                    trigger OnAction()
                    begin
                        if not Confirm(Text0001, true) then
                            exit;
                        //CurrPage.ECMBridgeAddin.DeleteSelectedDocuments;
                    end;
                }
            }
            group("&Export")
            {
                Caption = '&Export';
                Image = ExportFile;
                action(Action1000000014)
                {
                    Caption = '&Export';
                    Image = Save;
                    Promoted = true;
                    PromotedCategory = Category6;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        EMailLoc: Codeunit "ECMBridge Mail";
                        [RunOnClient]
                        FilesLoc: DotNet Array;
                        i: Integer;
                        AttachFilenamesLoc: array[100] of Text;
                    begin
                        SaveDocument();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        if not Initializing then
            ShowIndex;
    end;

    trigger OnOpenPage()
    begin
        Initializing := true;
        ECMBridge.SendCompany;
        Clear(DocumentFilter);
        LoadDocuments;
        Initializing := false;
        ShowIndex;
    end;

    var
        TableNames: Text[250];
        RecPosition: Text[1024];
        Category: Text[1024];
        FieldMapNo: Integer;
        ContextId: Text;
        ECMBridge: Codeunit "ECMBridge Serverside";
        DocumentFilter: Text;
        CaptionArray: array[10] of Text[50];
        DataTypeArray: array[10] of Text;
        Initializing: Boolean;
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
        Text0001: Label 'Please confirm all marked documents to be deleted';

    [Scope('Internal')]
    procedure Initialize(TableNamePar: Text[250]; RecPositionPar: Text[1024]; CategoryPar: Text[1024]; FieldMapNoPar: Integer; ContextIdPar: Text)
    begin
        TableNames := TableNamePar;
        RecPosition := RecPositionPar;
        Category := CategoryPar;
        FieldMapNo := FieldMapNoPar;
        ContextId := ContextIdPar;
    end;

    local procedure LoadDocuments() DocumentCount: Integer
    var
        RecRefLoc: RecordRef;
        ReturnValueLoc: Text;
        ParamBuilderLoc: DotNet ParameterBuilder;
        EcmQueryLoc: DotNet Query;
        ColumnTitleArrayLoc: array[10] of Text[100];
        ColIdxLoc: Integer;
        FieldCountLoc: Integer;
        FieldListLoc: DotNet ArrayList;
        FieldLoc: DotNet Field;
        RowIdLoc: Integer;
        RowCountLoc: Integer;
        FileNoLoc: Integer;
        UidCurrent: Text[100];
    begin
        DeleteAll;
        DocumentCount := 0;
        RecRefLoc.Open(ECMBridge.GetTableID(TableNames));
        RecRefLoc.SetPosition(RecPosition);
        if RecRefLoc.Get(RecRefLoc.RecordId) then begin
            if FieldMapNo = 0 then
                ReturnValueLoc := ECMBridge.PerformDefaultMappingAktenplan(2, RecRefLoc.Name, RecRefLoc.GetPosition(false), Category)
            else
                ReturnValueLoc := ECMBridge.PerformMappingAktenplan(2, RecRefLoc.Name, RecRefLoc.GetPosition(false), FieldMapNo, Category);
            if DocumentFilter <> '' then begin
                ParamBuilderLoc := ParamBuilderLoc.ParameterBuilder;
                ReturnValueLoc := ParamBuilderLoc.Merge(ReturnValueLoc, DocumentFilter, false);
            end;

            EcmQueryLoc := EcmQueryLoc.Query(ECMBridge.GetClientSession);
            EcmQueryLoc.SetFieldValues(ReturnValueLoc);
            DocumentCount := EcmQueryLoc.Search();
            if DocumentCount > 0 then begin
                EcmQueryLoc.CreateHitlistDataTable();
                RowCountLoc := EcmQueryLoc.GetHitListRowCount();
                "No." := 1;
                repeat
                    if Evaluate(Indent, EcmQueryLoc.GetHitListValue("No." - 1, 0)) then;
                    if Indent = 0 then begin
                        FileNoLoc := 0;
                        Uid := EcmQueryLoc.GetHitListValue("No." - 1, 1);
                        UidCurrent := Uid;
                    end else begin
                        Uid := '#' + Format(FileNoLoc) + ',' + UidCurrent;
                        FileNoLoc += 1;
                    end;
                    if Indent > 0 then
                        FileCount := ''
                    else
                        FileCount := EcmQueryLoc.GetHitListValue("No." - 1, 2);
                    CaptionArray[1] := EcmQueryLoc.GetHitListCaption(3);
                    if CaptionArray[1] <> '' then begin
                        Value1 := EcmQueryLoc.GetHitListValue("No." - 1, 3);
                        Visible1 := true;
                    end;
                    CaptionArray[2] := EcmQueryLoc.GetHitListCaption(4);
                    if CaptionArray[2] <> '' then begin
                        Value2 := EcmQueryLoc.GetHitListValue("No." - 1, 4);
                        Visible2 := true;
                    end;
                    CaptionArray[3] := EcmQueryLoc.GetHitListCaption(5);
                    if CaptionArray[3] <> '' then begin
                        Value3 := EcmQueryLoc.GetHitListValue("No." - 1, 5);
                        Visible3 := true;
                    end;
                    CaptionArray[4] := EcmQueryLoc.GetHitListCaption(6);
                    if CaptionArray[4] <> '' then begin
                        Value4 := EcmQueryLoc.GetHitListValue("No." - 1, 6);
                        Visible4 := true;
                    end;
                    CaptionArray[5] := EcmQueryLoc.GetHitListCaption(7);
                    if CaptionArray[5] <> '' then begin
                        Value5 := EcmQueryLoc.GetHitListValue("No." - 1, 7);
                        Visible5 := true;
                    end;
                    CaptionArray[6] := EcmQueryLoc.GetHitListCaption(8);
                    if CaptionArray[6] <> '' then begin
                        Value6 := EcmQueryLoc.GetHitListValue("No." - 1, 8);
                        Visible6 := true;
                    end;
                    CaptionArray[7] := EcmQueryLoc.GetHitListCaption(9);
                    if CaptionArray[7] <> '' then begin
                        Value7 := EcmQueryLoc.GetHitListValue("No." - 1, 9);
                        Visible7 := true;
                    end;
                    CaptionArray[8] := EcmQueryLoc.GetHitListCaption(10);
                    if CaptionArray[8] <> '' then begin
                        Value8 := EcmQueryLoc.GetHitListValue("No." - 1, 10);
                        Visible8 := true;
                    end;
                    CaptionArray[9] := EcmQueryLoc.GetHitListCaption(11);
                    if CaptionArray[9] <> '' then begin
                        Value9 := EcmQueryLoc.GetHitListValue("No." - 1, 11);
                        Visible9 := true;
                    end;
                    CaptionArray[10] := EcmQueryLoc.GetHitListCaption(12);
                    if CaptionArray[10] <> '' then begin
                        Value10 := EcmQueryLoc.GetHitListValue("No." - 1, 12);
                        Visible10 := true;
                    end;
                    Insert;
                    "No." += 1;
                until "No." > RowCountLoc;
            end;
            Commit;

        end;
    end;

    local procedure ShowDocument()
    var
        EcmQueryLoc: DotNet Query;
        FileNameLoc: Text[250];
        ServerFileNameLoc: Text[250];
        FileManagement: Codeunit "File Management";
        TempDirLoc: Text;
        ShowAllFilesLoc: Boolean;
        FirstFileNoLoc: Integer;
        LastFileNoLoc: Integer;
        i: Integer;
        NoFiles: Label 'The selected document has no file to display';
        MoreFiles: Label 'The document contains more than one file\Shoiw all of them?';
        UidLoc: Text;
        FileNoLoc: Integer;
    begin
        EcmQueryLoc := EcmQueryLoc.Query(ECMBridge.GetClientSession());
        if StrPos(Uid, '#') = 1 then begin
            UidLoc := SelectStr(2, Uid);
            Evaluate(FileNoLoc, ConvertStr(SelectStr(1, Uid), '#', '0'));
            FirstFileNoLoc := FileNoLoc;
            LastFileNoLoc := FileNoLoc;
        end else begin
            UidLoc := Uid;
            FileNoLoc := -1;
            FirstFileNoLoc := 0;
        end;

        EcmQueryLoc.LoadDocument(UidLoc);
        if EcmQueryLoc.FileCount = 0 then begin
            Message(NoFiles);
            exit;
        end;
        if (FileNoLoc < 0) and (EcmQueryLoc.FileCount > 1) then begin
            ShowAllFilesLoc := DIALOG.Confirm(MoreFiles, false);
            if ShowAllFilesLoc then
                LastFileNoLoc := EcmQueryLoc.FileCount - 1
            else
                LastFileNoLoc := 0;
        end;
        for i := FirstFileNoLoc to LastFileNoLoc do begin
            ServerFileNameLoc := FileManagement.ServerTempFileName(FileManagement.GetExtension(EcmQueryLoc.FileName(i)));
            EcmQueryLoc.SaveFile(i, ServerFileNameLoc);
            FileNameLoc := FileManagement.DownloadTempFile(ServerFileNameLoc);
            HyperLink(FileNameLoc);
        end;
    end;

    local procedure SaveDocument()
    var
        EcmQueryLoc: DotNet Query;
        FileNameLoc: Text[250];
        ServerFileNameLoc: Text[250];
        TempFileNameLoc: Text[250];
        FileManagement: Codeunit "File Management";
        TempDirLoc: Text;
        ShowAllFilesLoc: Boolean;
        i: Integer;
        NoFiles: Label 'The selected document has no file to display';
        MoreFiles: Label 'The document contains more than one file\Shoiw all of them?';
        SelectFolder: Label 'Please select the destination folder';
        FirstFileNoLoc: Integer;
        LastFileNoLoc: Integer;
        UidLoc: Text;
        FileNoLoc: Integer;
    begin
        EcmQueryLoc := EcmQueryLoc.Query(ECMBridge.GetClientSession());
        if StrPos(Uid, '#') = 1 then begin
            UidLoc := SelectStr(2, Uid);
            Evaluate(FileNoLoc, ConvertStr(SelectStr(1, Uid), '#', '0'));
            FirstFileNoLoc := FileNoLoc;
            LastFileNoLoc := FileNoLoc;
        end else begin
            UidLoc := Uid;
            FileNoLoc := -1;
            FirstFileNoLoc := 0;
            LastFileNoLoc := -1;
        end;
        EcmQueryLoc.LoadDocument(UidLoc);
        if LastFileNoLoc < 0 then
            LastFileNoLoc := EcmQueryLoc.FileCount - 1;
        if EcmQueryLoc.FileCount = 0 then begin
            Message(NoFiles);
            exit;
        end;

        for i := FirstFileNoLoc to LastFileNoLoc do begin
            //IF (FileManagement.IsWebClient) AND (FirstFileNoLoc <> LastFileNoLoc) THEN BEGIN
            if FirstFileNoLoc <> LastFileNoLoc then begin
                if i = FirstFileNoLoc then begin
                    TempDirLoc := FileManagement.ServerCreateTempSubDirectory();
                    ServerFileNameLoc := FileManagement.CreateZipArchiveObject();
                end;
                TempFileNameLoc := FileManagement.CombinePath(TempDirLoc, EcmQueryLoc.FileName(i));
                EcmQueryLoc.SaveFile(i, TempFileNameLoc);
                FileManagement.AddFileToZipArchive(TempFileNameLoc, EcmQueryLoc.FileName(i));
                FileManagement.DeleteServerFile(TempFileNameLoc);
                if i = LastFileNoLoc then begin
                    FileManagement.ServerRemoveDirectory(TempDirLoc, false);
                    FileManagement.CloseZipArchive();
                    FileManagement.DownloadHandler(ServerFileNameLoc, '', '', '', EcmQueryLoc.FileName(i) + '.zip');
                    FileManagement.DeleteServerFile(ServerFileNameLoc);
                end;
            end else begin
                TempDirLoc := FileManagement.ServerCreateTempSubDirectory();
                ServerFileNameLoc := FileManagement.CombinePath(TempDirLoc, EcmQueryLoc.FileName(i));
                EcmQueryLoc.SaveFile(i, ServerFileNameLoc);
                FileManagement.DownloadHandler(ServerFileNameLoc, '', '', '', EcmQueryLoc.FileName(i));
                FileManagement.DeleteServerFile(ServerFileNameLoc);
                FileManagement.ServerRemoveDirectory(TempDirLoc, false);
            end;
        end;
    end;

    local procedure ShowIndex()
    var
        EcmQueryLoc: DotNet Query;
        UidLoc: Text;
        ParamLoc: Text;
        i: Integer;
        BuilderLoc: DotNet ParameterBuilder;
        FieldArrayLoc: DotNet Array;
        FieldDescLoc: DotNet FieldDescription;
        ValueArrayLoc: DotNet Array;
        ConfigLoc: DotNet Configuration;
        ValueLoc: Text;
    begin
        CurrPage.Fieldlist.PAGE.Reset;
        EcmQueryLoc := EcmQueryLoc.Query(ECMBridge.GetClientSession());
        if StrPos(Uid, '#') = 1 then begin
            UidLoc := SelectStr(2, Uid);
        end else begin
            UidLoc := Uid;
        end;

        if UidLoc = '' then
            exit;

        ConfigLoc := ConfigLoc.Configuration(ECMBridge.GetClientSession());
        FieldArrayLoc := ConfigLoc.Fields('');

        EcmQueryLoc.LoadDocument(UidLoc);
        ParamLoc := EcmQueryLoc.GetIndexValues();
        BuilderLoc := BuilderLoc.ParameterBuilder();
        BuilderLoc.ParseParameterString(ParamLoc);

        for i := 0 to FieldArrayLoc.Length - 1 do begin
            FieldDescLoc := FieldArrayLoc.GetValue(i);
            ValueLoc := Format(BuilderLoc.GetFieldByName(FieldDescLoc.Name));
            if ValueLoc <> '' then begin
                CurrPage.Fieldlist.PAGE.AddField(FieldDescLoc.DisplayName, ValueLoc);
            end;
        end;

        CurrPage.Fieldlist.PAGE.Refresh;
        exit;
    end;
}

