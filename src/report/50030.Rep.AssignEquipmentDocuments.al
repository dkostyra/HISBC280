
// ToDo : Equipment Assign ECM Documents
report 50030 "HISAssign Equipment Documents"
{
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem("Integer"; "Integer")
        {
            DataItemTableView = SORTING(Number) WHERE(Number = CONST(1));
            // ToDo : ECM File Management Integration
            //     trigger OnAfterGetRecord()
            //     var
            //         File: File;
            //         Files: Record File;
            //         Equip: Record HISEquipment;
            //         RecPos: Text;
            //         FieldMapNo: Integer;
            //         RecRef: RecordRef;
            //         ServerFileName: Text[250];
            //         ServerDirectory: Text[250];
            //         NameValues: Record "Name/Value Buffer";
            //         i: Integer;
            //     begin
            //         if InitModus then
            //             CurrReport.Skip;
            //         Clear(ServerFileName);
            //         ServerDirectory := FileMgt.UploadClientDirectorySilent(MyFolderName, '*.*', false);
            //         FileMgt.GetServerDirectoryFilesList(NameValues, ServerDirectory);

            //         if NameValues.FindSet then begin
            //             if Confirm(ImportFilesQst, true, NameValues.Count) then begin
            //                 f.Open(ImportFilesProgressDlg);
            //                 repeat
            //                     if Equip.Get(GetRecordNo(NameValues.Name)) then begin
            //                         RecRef.GetTable(Equip);
            //                         RecRef.SetPosition(Equip.GetPosition);
            //                         ECMBridge.ArchiveFile(NameValues.Name, RecRef.Name, RecRef.GetPosition, 0);
            //                         FileMgt.DeleteServerFile(NameValues.Name);
            //                         i += 1;
            //                         f.Update(1, i);
            //                     end;
            //                 until NameValues.Next = 0;
            //                 f.Close;
            //             end else begin
            //                 repeat
            //                     FileMgt.DeleteServerFile(NameValues.Name);
            //                 until NameValues.Next = 0;
            //             end;
            //         end;
            //         FileMgt.ServerRemoveDirectory(ServerDirectory, false);
            //         Message(SuccessMsg, i);
            //     end;

            //     trigger OnPreDataItem()
            //     begin
            //         if not InitModus then
            //             MyFolderName := FileMgt.BrowseForFolderDialog('Select Folder', 'C:\', false);
            //     end;
            // }
        }

        // requestpage
        // {

        //     layout
        //     {
        //     }

        //     actions
        //     {
        //     }
    }

    labels
    {
    }

    trigger OnPostReport()
    begin
        if InitModus then
            ImportFromPath;
    end;

    var
        FileMgt: Codeunit "File Management";
        MyFolderName: Text[250];
        //ECMBridge: Codeunit HISECMBridge;
        InitModus: Boolean;
        Counter: Integer;
        f: Dialog;
        ImportFilesQst: Label 'Import %1 files?';
        SuccessMsg: Label '%1 files imported.';
        ImportFilesProgressDlg: Label 'Importing Files #####################1#';

    local procedure GetRecordNo(pFilename: Text[250]): Integer
    var
        MyInt: Integer;
        MyPos: Integer;
    begin
        MyInt := 0;
        pFilename := FileMgt.GetFileName(pFilename);
        MyPos := StrPos(pFilename, '_');
        if MyPos = 0 then begin
            pFilename := DelChr(pFilename, '=',
                                'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ:;-*?=)(/&%$§"!,.-#+ßöäüÖÄÜ<>|');
            pFilename := DelChr(pFilename, '<>', ' ');
        end else begin
            pFilename := CopyStr(pFilename, 1, MyPos - 1);
        end;
        if pFilename <> '' then begin
            Evaluate(MyInt, pFilename);
            exit(MyInt);
        end;
        exit(0);
    end;

    internal procedure SetInitModus()
    begin
        InitModus := true;
    end;

    local procedure ImportFromData(pID: Text[10]; pPath: Text[250]; pFilename: Text[250])
    // var
    //     EqImport: Record "HISEquipment Import";
    //     File: File;
    //     Files: Record File;
    //     Equip: Record HISEquipment;
    //     RecPos: Text;
    //     FieldMapNo: Integer;
    //     RecRef: RecordRef;
    //     SubstPath: Text[100];
    //     MyPath: Text[250];
    //     MyInt: Integer;
    begin
        //     if not InitModus then
        //         exit;
        //     if pFilename = '' then
        //         exit;

        //     SubstPath := 'G:\Einkauf';
        //     if pFilename <> '' then begin
        //         MyPath := DelStr(pPath, 1, StrLen(SubstPath));
        //         MyPath := 'C:\Tmp' + MyPath;
        //         if StrLen(MyPath) > 98 then
        //             exit;
        //         Files.Reset;
        //         Files.SetRange(Path, MyPath);
        //         Files.SetRange(Name, DelChr(pFilename, '=', '\'));
        //         Files.SetRange("Is a file", true);
        //         if Files.FindSet then begin
        //             repeat
        //                 Evaluate(MyInt, pID);
        //                 if Equip.Get(MyInt) then begin
        //                     RecRef.GetTable(Equip);
        //                     RecRef.SetPosition(Equip.GetPosition);
        //                     ECMBridge.ArchiveFile(Files.Path + '\' + Files.Name, RecRef.Name, RecRef.GetPosition, 0);
        //                     Counter += 1;
        //                 end;
        //             until Files.Next = 0;
        //         end;
        //     end;
    end;

    local procedure ImportFromPath()
    // var
    //     EqImport: Record "HISEquipment Import";
    //     lFilename: Text[250];
    begin
        //     f.Open(ImportFilesProgressDlg);
        //     if EqImport.FindSet then begin
        //         repeat
        //             if EqImport."Beleg Dateiname" <> '' then begin
        //                 lFilename := DelChr(EqImport."Beleg Pfad", '>', '\') + '\' + DelChr(EqImport."Beleg Dateiname", '<', '\');
        //                 if FileMgt.ClientFileExists(lFilename) then
        //                     UploadAndImportFile(lFilename, EqImport.ID);
        //             end;
        //             if EqImport.Dateiname2 <> '' then begin
        //                 lFilename := DelChr(EqImport.Pfad2, '>', '\') + '\' + DelChr(EqImport.Dateiname2, '<', '\');
        //                 if FileMgt.ClientFileExists(lFilename) then
        //                     UploadAndImportFile(lFilename, EqImport.ID);
        //             end;
        //             if EqImport.Dateiname3 <> '' then begin
        //                 lFilename := DelChr(EqImport.Pfad3, '>', '\') + '\' + DelChr(EqImport.Dateiname3, '<', '\');
        //                 if FileMgt.ClientFileExists(lFilename) then
        //                     UploadAndImportFile(lFilename, EqImport.ID);
        //             end;
        //             f.Update(1, Counter);
        //         until EqImport.Next = 0;
        //     end;
        //     f.Close;
        //     Message(SuccessMsg, Counter);
    end;

    local procedure UploadAndImportFile(pFilename: Text[250]; pID: Text[10])
    var
        ServerFilename: Text[250];
        RecRef: RecordRef;
        MyPath: Text[250];
        MyInt: Integer;
        Equip: Record HISEquipment;
    begin
        // ServerFilename := FileMgt.UploadFileSilent(pFilename);
        // Evaluate(MyInt, pID);
        // if Equip.Get(MyInt) then begin
        //     RecRef.GetTable(Equip);
        //     RecRef.SetPosition(Equip.GetPosition);
        //     ECMBridge.ArchiveFile(ServerFilename, RecRef.Name, RecRef.GetPosition, 0);

        //     Counter += 1;
        // end;
        // FileMgt.DeleteServerFile(pFilename);
    end;
}

