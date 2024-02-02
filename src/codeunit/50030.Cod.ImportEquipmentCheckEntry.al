codeunit 50030 "Import Equipment Check Entry"
{/*
    // TODO : File Management, DotNet ArrayList WorkBookReader
    trigger OnRun()
    begin
        OpenExcelSheet;
        ImportToTmpInvEntry;
        ProcessInventoryEntry;
        Message('Neu %1, modifiziert %2', AnzNew, AnzMod);
    end;

    var
        ExcelBuf: Record "Excel Buffer" temporary;
        rTmpInvEntry: Record "HISEquipment Check Entry" temporary;
        TempNameValueBuffer: Record "Name/Value Buffer" temporary;
        AnzNew: Integer;
        AnzMod: Integer;

    local procedure ImportToTmpInvEntry()
    var
        ValueVariant: Variant;
        CurrRow: Integer;
    begin
        ExcelBuf.SetFilter("Row No.", '>%1', 2);
        if ExcelBuf.FindSet then
            repeat
                if (CurrRow <> 0) and (CurrRow <> ExcelBuf."Row No.") then
                    rTmpInvEntry.Modify;
                CurrRow := ExcelBuf."Row No.";
                case ExcelBuf."Column No." of
                    1:
                        begin
                            rTmpInvEntry.Init;
                            Evaluate(rTmpInvEntry.ID, ExcelBuf."Cell Value as Text");
                            rTmpInvEntry.Insert;
                        end;
                    2:
                        begin
                            //DEU=" ,entfällt,gesperrt,bestanden,nicht bestanden/erledigt";ENU=" ,not applicable,blocked,okay,not okay"
                            if ExcelBuf."Cell Value as Text" = 'Prüfung' then
                                rTmpInvEntry."Entry Type" := rTmpInvEntry."Entry Type"::test;
                            if ExcelBuf."Cell Value as Text" = 'Übergabe' then
                                rTmpInvEntry."Entry Type" := rTmpInvEntry."Entry Type"::handover;
                        end;
                    3:
                        begin
                            ValueVariant := ExcelBuf."Cell Value as Text";
                            Evaluate(rTmpInvEntry.Date, Format(ValueVariant));
                        end;
                    4:
                        begin
                            rTmpInvEntry."Test Type" := ExcelBuf."Cell Value as Text";
                        end;
                    5:
                        begin
                            //DEU=" ,entfällt,gesperrt,bestanden,nicht bestanden/erledigt";ENU=" ,not applicable,blocked,okay,not okay"
                            if ExcelBuf."Cell Value as Text" = 'bestanden' then
                                rTmpInvEntry."Test Result" := 3;
                            if ExcelBuf."Cell Value as Text" = 'nicht bestanden/erledigt' then
                                rTmpInvEntry."Test Result" := 4;
                            if ExcelBuf."Cell Value as Text" = 'entfällt' then
                                rTmpInvEntry."Test Result" := 1;
                            if ExcelBuf."Cell Value as Text" = 'gesperrt' then
                                rTmpInvEntry."Test Result" := 2;
                        end;
                    6:
                        begin
                            if ExcelBuf."Cell Value as Text" = 'Nein' then
                                rTmpInvEntry.Open := false
                            else
                                rTmpInvEntry.Open := true;
                        end;
                    7:
                        begin
                            if ExcelBuf."Cell Value as Text" = 'Nein' then
                                rTmpInvEntry."Internal Test" := false
                            else
                                rTmpInvEntry."Internal Test" := true;
                        end;
                    8:
                        rTmpInvEntry."Test Description" := ExcelBuf."Cell Value as Text";
                    9:
                        rTmpInvEntry."Test Comment" := ExcelBuf."Cell Value as Text";
                    10:
                        rTmpInvEntry."Test Responsibility" := ExcelBuf."Cell Value as Text";
                end;//CASE
            until ExcelBuf.Next = 0;
    end;

    local procedure ProcessInventoryEntry()
    var
        rEq: Record HISEquipment;
        rEqEntry: Record "HISEquipment Check Entry";
    begin
        if rTmpInvEntry.FindSet then
            repeat
                if rEq.Get(rTmpInvEntry.ID) then begin
                    rEqEntry.SetRange(ID, rEq.ID);
                    rEqEntry.SetRange("Entry Type", rTmpInvEntry."Entry Type");
                    rEqEntry.SetRange("Test Type", rTmpInvEntry."Test Type");
                    if rEqEntry.FindLast then begin
                        if rEqEntry.Open then begin
                            rEqEntry.Date := rTmpInvEntry.Date;
                            rEqEntry."Test Responsibility" := rTmpInvEntry."Test Responsibility";
                            rEqEntry."Test Comment" := rTmpInvEntry."Test Comment";
                            rEqEntry.Validate("Test Result", rTmpInvEntry."Test Result");
                            rEqEntry.Modify;
                            AnzMod += 1;
                        end else begin
                            CreateNewInventoryEntry;
                        end;
                    end else begin
                        CreateNewInventoryEntry;
                    end;
                end;
            until rTmpInvEntry.Next = 0;
    end;

    local procedure CreateNewInventoryEntry()
    var
        rEQEntry: Record "HISEquipment Check Entry";
    begin
        rEQEntry.Init;
        rEQEntry.ID := rTmpInvEntry.ID;
        rEQEntry."Entry Type" := rTmpInvEntry."Entry Type";
        rEQEntry."Entry Date" := Today;
        rEQEntry."Test Type" := rTmpInvEntry."Test Type";
        rEQEntry.Date := rTmpInvEntry.Date;
        rEQEntry.Open := rTmpInvEntry.Open;
        rEQEntry."Internal Test" := rTmpInvEntry."Internal Test";
        rEQEntry."Test Responsibility" := rTmpInvEntry."Test Responsibility";
        rEQEntry.Insert(true);
        rEQEntry.Validate("Test Result", rTmpInvEntry."Test Result");
        rEQEntry.Modify;
        AnzNew += 1;
    end;

    local procedure OpenExcelSheet()
    var
        SelectedFileName: Text[250];
        MyFileName: Text[250];
        FileMgt: Codeunit "File Management";
    begin
        SelectedFileName := OpenFile('Excel Import', '', 2, '*.*', 0);
        MyFileName := FileMgt.UploadFileSilentToServerPath(SelectedFileName, '');
        GetSheetsNames(MyFileName);
        if TempNameValueBuffer.FindSet then
            repeat
                Clear(ExcelBuf);
                ExcelBuf.DeleteAll;
                ExcelBuf.OpenBook(MyFileName, TempNameValueBuffer.Value);
                ExcelBuf.ReadSheet;
            until TempNameValueBuffer.Next = 0;

        if not FileMgt.DeleteServerFile(MyFileName) then
            Message('Server File %1 could not be deleted', MyFileName);
    end;

    internal procedure GetSheetsNames(FileName: Text)
    var
        SheetNames: DotNet ArrayList;
        SheetName: Text[250];
        SelectedSheetName: Text[250];
        i: Integer;
        XlWrkBkReader: DotNet WorkbookReader;
        lColNo: Integer;
    begin
        if FileName = '' then
            Error('Bitte geben Sie einen Dateinamen an');

        XlWrkBkReader := XlWrkBkReader.Open(FileName);

        SelectedSheetName := '';
        SheetNames := SheetNames.ArrayList(XlWrkBkReader.SheetNames);
        if not IsNull(SheetNames) then begin
            for i := 0 to SheetNames.Count - 1 do begin
                SheetName := SheetNames.Item(i);
                if SheetName <> '' then begin
                    TempNameValueBuffer.Init;
                    TempNameValueBuffer.ID := i;
                    TempNameValueBuffer.Name := Format(i + 1);
                    TempNameValueBuffer.Value := SheetName;
                    TempNameValueBuffer.Insert;
                end;
            end;
        end;
    end;

    internal procedure OpenFile(WindowTitle: Text[50]; DefaultFileName: Text; DefaultFileType: Option " ",Text,Excel,Word,Custom,Xml,Htm,Xsd,Xslt; FilterString: Text[250]; "Action": Option Open,Save): Text
    var
        [RunOnClient]
        FileDialog: DotNet FileDialog;
        [RunOnClient]
        OpenFileDialog: DotNet OpenFileDialog;
        [RunOnClient]
        SaveFileDialog: DotNet SaveFileDialog;
        "Filter": Text[255];
        DefaultFolder: Text;
    begin
        if DefaultFileType = DefaultFileType::Custom then begin
            GetDefaultFileType(DefaultFileName, DefaultFileType);
            Filter := FilterString;
        end else
            Filter := GetFilterString(DefaultFileType);

        if Action = Action::Open then begin
            OpenFileDialog := OpenFileDialog.OpenFileDialog;
            OpenFileDialog.ShowReadOnly := false;
            FileDialog := OpenFileDialog;
        end else begin
            SaveFileDialog := SaveFileDialog.SaveFileDialog;
            SaveFileDialog.CheckPathExists := true;
            SaveFileDialog.OverwritePrompt := true;
            FileDialog := SaveFileDialog;
        end;

        SplitFileName(DefaultFolder, DefaultFileName);
        FileDialog.FileName := DefaultFileName;
        FileDialog.Title := WindowTitle;
        FileDialog.Filter := Filter;
        FileDialog.InitialDirectory := DefaultFolder;

        FileDialog.ShowDialog;

        exit(FileDialog.FileName);
    end;

    local procedure GetDefaultFileType(DefaultFileName: Text; var DefaultFileType: Option " ",Text,Excel,Word,Custom,Xml,Htm,Xsd,Xslt)
    begin
        case true of
            CheckFileNameForFileType(DefaultFileName, '.DOC'):
                DefaultFileType := DefaultFileType::Word;
            CheckFileNameForFileType(DefaultFileName, '.XLS'):
                DefaultFileType := DefaultFileType::Excel;
            CheckFileNameForFileType(DefaultFileName, '.TXT'):
                DefaultFileType := DefaultFileType::Custom;
            CheckFileNameForFileType(DefaultFileName, '.XML'):
                DefaultFileType := DefaultFileType::Xml;
            CheckFileNameForFileType(DefaultFileName, '.HTM'):
                DefaultFileType := DefaultFileType::Htm;
            CheckFileNameForFileType(DefaultFileName, '.XSD'):
                DefaultFileType := DefaultFileType::Xsd;
            CheckFileNameForFileType(DefaultFileName, '.XSLT'):
                DefaultFileType := DefaultFileType::Xslt;
            else
                DefaultFileType := DefaultFileType::Custom;
        end;
    end;

    internal procedure GetFilterString(FileType: Option " ",Text,Excel,Word,Custom,Xml,Htm,Xsd,Xslt): Text[255]
    var
        Text003: Label 'Text Files (*.txt)|*.txt|All Files (*.*)|*.*';
        Text004: Label 'Microsoft Excel Files (*.xl*)|*.xl*|All Files (*.*)|*.*';
        Text005: Label 'Word Documents (*.doc)|*.doc|All Files (*.*)|*.*';
        Text006: Label 'XML files (*.xml)|*.xml|All Files (*.*)|*.*';
        Text007: Label 'HTM files (*.htm)|*.htm|All Files (*.*)|*.*';
        Text008: Label 'XML Schema Files (*.xsd)|*.xsd|All Files (*.*)|*.*';
        Text009: Label 'XSL Transform Files(*.xslt)|*.xslt|All Files (*.*)|*.*';
    begin
        case FileType of
            FileType::Text:
                exit(Text003);
            FileType::Excel:
                exit(Text004);
            FileType::Word:
                exit(Text005);
            FileType::Xml:
                exit(Text006);
            FileType::Htm:
                exit(Text007);
            FileType::Xsd:
                exit(Text008);
            FileType::Xslt:
                exit(Text009);
            FileType::Custom:
                exit('');
        end;
    end;

    local procedure SplitFileName(var Path: Text; var FileName: Text)
    var
        i: Integer;
    begin
        for i := StrLen(FileName) downto 1 do
            if FileName[i] = '\' then begin
                Path := CopyStr(FileName, 1, i);
                FileName := CopyStr(FileName, i + 1);
                exit
            end
    end;

    local procedure CheckFileNameForFileType(DefaultFileName: Text; FileExtension: Text[5]): Boolean
    var
        Position: Integer;
    begin
        Position := StrPos(UpperCase(DefaultFileName), FileExtension);
        exit((Position > 0) and (Position - 1 = StrLen(DefaultFileName) - StrLen(FileExtension)));
    end;
    */
}

