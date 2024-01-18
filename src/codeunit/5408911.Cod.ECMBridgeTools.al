codeunit 5408911 "HISECMBridge Tools"
{
    // ------------------------------------------------------------------------------
    // Henrichsen AG
    // Module : ECMBridge
    // ------------------------------------------------------------------------------
    // Codeunit contains helpful "Tools" for ECMBridge
    // ------------------------------------------------------------------------------
    // Dev       Name
    // ------------------------------------------------------------------------------
    // HAG/kh    Klaus Haslach
    // 
    // ------------------------------------------------------------------------------
    // No.       Date        Dev     ToDo        Description
    // ------------------------------------------------------------------------------
    // 000       2015-11-26  HAG/sr              Create codeunit
    // 002       2022-09-05  kha                 Handle Pattern in ECMOnECMBeforeSaveAsPDF


    trigger OnRun()
    begin
        CreateMongoIndizes;
    end;

    var
        Window: Dialog;

    [Scope('Internal')]
    procedure CopyDocuments(FromTenant: Text[250]; ToTenant: Text[250]; FieldmappingNoQuery: Integer)
    var
        SetupLoc: Record "ECMBridge Setup";
        ECMBridgeLoc: Codeunit ECMBridge;
        [RunOnClient]
        QueryLoc: DotNet Query;
        [RunOnClient]
        ConnectLoc: DotNet Connect;
        [RunOnClient]
        ArchivingLoc: DotNet IndexArchiving;
        [RunOnClient]
        PbLoc: DotNet ParameterBuilder;
        ParameterLoc: Text;
        HitlistCountLoc: Integer;
        iLoc: Integer;
        FileNameLoc: Text[250];
        FileNamesLoc: array[1000] of Text[250];
        FileCountLoc: Integer;
        [RunOnClient]
        DirectoryLoc: DotNet Directory;
        [RunOnClient]
        PathLoc: DotNet Path;
        TempPathLoc: Text[250];
        [RunOnClient]
        FileLoc: DotNet File;
        TempDocsLoc: Record "Standard Text" temporary;
        CurrentLoc: Integer;
    begin
        /*
        Window.OPEN('#1###################################\' + '@2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
        Window.UPDATE(1,'Lade ausgewählte Dokument Ids');
        SetupLoc.GET;
        ConnectLoc := ConnectLoc.Connect;
        ConnectLoc.ServerUrl := SetupLoc.URL;
        ConnectLoc.Client := FromTenant;
        ConnectLoc.LogOn;
        
        ParameterLoc := ECMBridgeLoc.PerformMapping(1,'ECMBridge Setup',SetupLoc.GETPOSITION(),FieldmappingNoQuery);
        QueryLoc := QueryLoc.Query;
        QueryLoc.SetFieldValues(ParameterLoc);
        HitlistCountLoc := QueryLoc.Search();
        IF HitlistCountLoc > 0 THEN
          iLoc := 0;
          REPEAT
            iLoc += 1;
            TempDocsLoc.INIT;
            TempDocsLoc.Code := FORMAT(iLoc);
            TempDocsLoc.Description := COPYSTR(QueryLoc.GetValue('$Id'),2);
            TempDocsLoc.INSERT;
          UNTIL QueryLoc.Next() = FALSE;
        
        Window.UPDATE(1,'Kopiere ausgewählte Dokumente');
        IF TempDocsLoc.FINDSET THEN BEGIN
          CurrentLoc := 0;
          TempPathLoc := PathLoc.Combine(PathLoc.GetTempPath(),'ECMBridgeCopyDoc');
          DirectoryLoc.CreateDirectory(TempPathLoc);
          REPEAT
            CurrentLoc += 1;
            Window.UPDATE(2,ROUND(CurrentLoc / (HitlistCountLoc - 1) * 10000,1));
            PbLoc := PbLoc.ParameterBuilder;
            PbLoc.AddField('$Id',TempDocsLoc.Description,TRUE,TRUE,0,TRUE,'String');
            ParameterLoc := PbLoc.GetParameterString();
            QueryLoc := QueryLoc.Query;
            QueryLoc.SetFieldValues(ParameterLoc);
            iLoc := QueryLoc.Search();
            IF iLoc > 0 THEN BEGIN
               FileCountLoc := QueryLoc.FileCount;
               FOR iLoc := 1 TO FileCountLoc DO
                 BEGIN
                   FileNamesLoc[iLoc] :=PathLoc.Combine(TempPathLoc,FORMAT(iLoc) + '_' + QueryLoc.FileName(iLoc-1));
                   QueryLoc.SaveFile(iLoc,FileNamesLoc[iLoc]);
                 END;
        
               ConnectLoc.Client := ToTenant;
               ConnectLoc.LogOn;
               ArchivingLoc :=ArchivingLoc.IndexArchiving;
               ArchivingLoc.SetCategory(QueryLoc.Category);
               ParameterLoc := QueryLoc.GetIndexValues();
               PbLoc.ParseParameterString(ParameterLoc);
               PbLoc.AddProperty('Revision','False');
               PbLoc.AddProperty('MultipleArchiving',1);
               ArchivingLoc.SetFieldValues(PbLoc.GetParameterString);
               FOR iLoc := 1 TO FileCountLoc DO
                   ArchivingLoc.AddFile(FileNamesLoc[iLoc]);
               ArchivingLoc.Save();
               FOR iLoc := 1 TO FileCountLoc DO
                  FileLoc.Delete(FileNamesLoc[iLoc]);
            END;
            ConnectLoc.Client := FromTenant;
            ConnectLoc.LogOn;
          UNTIL TempDocsLoc.NEXT() <= 0;
        END;
        Window.CLOSE;
        */

    end;

    local procedure CreateMongoIndizes()
    var
        EcmSetup: Record "ECMBridge Setup";
        FMHeader: Record "Fieldmapping Header";
        FMLine: Record "Fieldmapping Line";
        Command: Text;
        TenantId: Text[100];
        CommandFile: File;
        CommandStream: OutStream;
        CommandsGenerated: array[100] of Text;
        "Fields": Text;
        Name: Text;
        i: Integer;
        j: Integer;
        CmdExists: Boolean;
        Path: Text;
        FileMgt: Codeunit "File Management";
    begin
        Path := FileMgt.SaveFileDialog('Ausgabedatei auswählen', '*.txt', '');
        if Path = '' then
            exit;
        CommandFile.Create(Path);
        CommandFile.CreateOutStream(CommandStream);
        EcmSetup.Get;
        Command := 'db = db.getSiblingDB("' + EcmSetup."Company Name" + '");';
        CommandStream.WriteText(Command);
        CommandStream.WriteText;
        FMHeader.Init;
        FMHeader.SetFilter("Action Type", '%1|%2', FMHeader."Action Type"::Category, FMHeader."Action Type"::Query);
        FMHeader.SetRange("Schema Type", FMHeader."Schema Type"::ECMBridge);
        if FMHeader.FindSet then begin
            repeat
                Clear(Fields);
                Clear(Name);
                Name := 'USR';
                Clear(FMLine);
                FMLine.Init;
                FMLine.SetRange("Entry No.", FMHeader."Entry No.");
                if FMLine.FindFirst then begin
                    repeat
                        if (FMLine."NAV Field No." <> 0) or (FMLine."Alternative Value" <> '') then begin
                            if Fields <> '' then
                                Fields += ',';
                            FMLine.CalcFields("Schema Field Name");
                            Fields += '"Indizes.' + FMLine."Schema Field Name" + '":1';
                            Name += '_' + FMLine."Schema Field Name";
                        end;
                    until FMLine.Next = 0;
                    Fields += ',"Options.Category":1,"Current":1,"Deleted":1';
                end;
                if StrLen(Name) > 30 then
                    Name := CopyStr(Name, 1, 120);
                if Name <> 'USR' then begin
                    Command := 'db.Documents.Document.createIndex({' + Fields + '}, {name:"' + Name + '"});';
                    CmdExists := false;
                    for j := 1 to i do begin
                        if CommandsGenerated[j] = Command then
                            CmdExists := true;
                    end;
                    if not CmdExists then begin
                        CommandStream.WriteText(Command);
                        CommandStream.WriteText;
                        i += 1;
                        CommandsGenerated[i] := Command;
                    end;
                end;
            until FMHeader.Next = 0;
        end;
        CommandFile.Close;
        Message('Die Befehlsdatei zur Anlage der Indizes wurde unter %1 angelegt', Path);
    end;

    [EventSubscriber(ObjectType::Codeunit, 5408910, 'ECMOnBeforeSaveAsPDF', '', true, false)]
    local procedure ECMOnECMBeforeSaveAsPDF(var FilePathVar: Text; var ReportSelectionsVar: Record "Report Selections"; RecordPar: Variant; ActionTypePar: Option Print,Mail,SendToDisk,SendToZip; var IsHandled: Boolean)
    var
        ReportSelectionsLoc: Record "Report Selections";
        DocPrintLoc: Codeunit "Document-Print";
        RecRefLoc: RecordRef;
        FieldRefLoc: FieldRef;
        ReportIDLoc: Integer;
    begin
        // Start KVS001.mfe
        // IF NOT DocPrintLoc.KFWReportSaveAsPDF(ReportSelectionsLoc."Report ID",FilePathVar,RecordPar) THEN BEGIN
        //  FilePathVar := '';
        // END;
        if IsHandled then
            exit;
        // Start KVS002.kha
        //IsHandled := FALSE;
        //IF NOT DocPrintLoc.KFWReportSaveAsPDF(ReportSelectionsVar."Report ID",FilePathVar,RecordPar) THEN BEGIN
        //  FilePathVar := '';
        //END ELSE BEGIN
        if DocPrintLoc.KFWReportSaveAsPDF(ReportSelectionsVar."Report ID", FilePathVar, RecordPar) then
            IsHandled := true;
        //END;
        // Stop KVS002.kha
        // Stop KVS001.mfe
    end;
}

