report 50107 "HISRepair Record Links"
{
    ApplicationArea = All;
    Caption = 'Record Links reparieren';
    ProcessingOnly = true;
    UsageCategory = Administration;

    dataset
    {
        dataitem(RecordLink; "Record Link")
        {
            trigger OnPreDataItem()
            begin
                if FilterTableNo <> 0 then
                    SetFilter("Record ID", GetTableFilter(FilterTableNo));
                if FilterCompany <> '' then
                    SetRange(Company, FilterCompany);
            end;

            trigger OnAfterGetRecord()
            var
                RecRef: RecordRef;
            begin
                TotalLinks += 1;

                if not RecRef.Get(RecordLink."Record ID") then begin
                    InvalidLinks += 1;

                    if not TestOnly then
                        if TryRepairLink(RecordLink) then
                            RepairedLinks += 1
                        else
                            if DeleteInvalid then begin
                                RecordLink.Delete();
                                DeletedLinks += 1;
                            end;
                end else begin
                    if (OldServer <> '') and (NewServer <> '') then
                        if UpdateServerInNote(RecordLink) then
                            UpdatedNotes += 1;
                end;
            end;

            trigger OnPostDataItem()
            begin
                if GuiAllowed then
                    Message('Analyse abgeschlossen:\Gesamt: %1\Ungültig: %2\Repariert: %3\Gelöscht: %4\Notizen aktualisiert: %5',
                            TotalLinks, InvalidLinks, RepairedLinks, DeletedLinks, UpdatedNotes);
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Optionen';

                    field(TestOnlyCtrl; TestOnly)
                    {
                        ApplicationArea = All;
                        Caption = 'Nur testen (keine Änderungen)';
                        ToolTip = 'Wenn aktiviert, werden keine Änderungen vorgenommen';
                    }
                    field(DeleteInvalidCtrl; DeleteInvalid)
                    {
                        ApplicationArea = All;
                        Caption = 'Ungültige Links löschen';
                        Enabled = not TestOnly;
                        ToolTip = 'Löscht Links, die nicht repariert werden können';
                    }
                    field(FilterTableNoCtrl; FilterTableNo)
                    {
                        ApplicationArea = All;
                        Caption = 'Tabellennummer filtern';
                        ToolTip = 'Nur Links für diese Tabelle verarbeiten (0 = alle)';
                        TableRelation = AllObjWithCaption."Object ID" where("Object Type" = const(Table));
                    }
                    field(FilterCompanyCtrl; FilterCompany)
                    {
                        ApplicationArea = All;
                        Caption = 'Mandant filtern';
                        ToolTip = 'Nur Links für diesen Mandanten verarbeiten (leer = alle)';
                        TableRelation = Company;
                    }
                    field(OldServerCtrl; OldServer)
                    {
                        ApplicationArea = All;
                        Caption = 'Alter Servername';
                        ToolTip = 'Alter Servername in URLs (z.B. OLDSERVER)';
                    }
                    field(NewServerCtrl; NewServer)
                    {
                        ApplicationArea = All;
                        Caption = 'Neuer Servername';
                        ToolTip = 'Neuer Servername in URLs (z.B. NEWSERVER)';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            if NewServer = '' then
                NewServer := GetCurrentServerName();
            if OldServer = '' then
                OldServer := FindMostCommonOldServer();
        end;
    }

    var
        DeleteInvalid: Boolean;
        TestOnly: Boolean;
        DeletedLinks: Integer;
        FilterTableNo: Integer;
        FilterCompany: Text[30];
        OldServer: Text[250];
        NewServer: Text[250];
        InvalidLinks: Integer;
        RepairedLinks: Integer;
        UpdatedNotes: Integer;
        TotalLinks: Integer;

    local procedure TryRepairLink(var RecordLink: Record "Record Link"): Boolean
    var
        RecRef: RecordRef;
        FldRef: FieldRef;
        TableNo: Integer;
        OldSystemId: Guid;
    begin
        TableNo := RecordLink."Record ID".TableNo;
        if TableNo = 0 then
            exit(false);

        OldSystemId := ExtractSystemId(RecordLink."Record ID");
        if IsNullGuid(OldSystemId) then
            exit(false);

        RecRef.Open(TableNo);
        if not RecRef.FieldExist(2000000000) then begin
            RecRef.Close();
            exit(false);
        end;

        FldRef := RecRef.Field(2000000000);
        FldRef.SetRange(OldSystemId);

        if RecRef.FindFirst() then begin
            RecordLink."Record ID" := RecRef.RecordId;
            RecordLink.Modify();
            RecRef.Close();
            exit(true);
        end;

        RecRef.Close();
        exit(false);
    end;

    local procedure ExtractSystemId(RecId: RecordId): Guid
    var
        RecIdText: Text;
        GuidText: Text;
        StartPos: Integer;
        EndPos: Integer;
    begin
        RecIdText := Format(RecId);

        StartPos := StrPos(RecIdText, '{');
        if StartPos > 0 then begin
            EndPos := StrPos(RecIdText, '}');
            if EndPos > StartPos then begin
                GuidText := CopyStr(RecIdText, StartPos, EndPos - StartPos + 1);
                exit(GuidText);
            end;
        end;

        exit(CreateGuid());
    end;

    local procedure GetTableFilter(TableNo: Integer): Text
    begin
        exit(StrSubstNo('%1:*', TableNo));
    end;

    local procedure UpdateServerInNote(var RecordLink: Record "Record Link"): Boolean
    var
        NewNote: Text;
        NewURL1: Text;
        NoteText: Text;
        HasChanges: Boolean;
    begin
        if (RecordLink.Type <> RecordLink.Type::Note) and (RecordLink.Type <> RecordLink.Type::Link) then
            exit(false);

        if TestOnly then begin
            if StrPos(UpperCase(RecordLink.URL1), UpperCase(OldServer)) > 0 then
                exit(true);
            if RecordLink.Note.HasValue then begin
                RecordLink.Note.CreateInStream(NoteInStream);
                NoteInStream.ReadText(NoteText);
                exit(StrPos(UpperCase(NoteText), UpperCase(OldServer)) > 0);
            end;
            exit(false);
        end;

        if RecordLink.URL1 <> '' then begin
            NewURL1 := RecordLink.URL1;
            NewURL1 := ReplaceText(NewURL1, OldServer, NewServer);
            if NewURL1 <> RecordLink.URL1 then begin
                RecordLink.URL1 := CopyStr(NewURL1, 1, MaxStrLen(RecordLink.URL1));
                HasChanges := true;
            end;
        end;

        if RecordLink.Note.HasValue then begin
            RecordLink.Note.CreateInStream(NoteInStream);
            NoteInStream.ReadText(NewNote);
            if StrPos(UpperCase(NewNote), UpperCase(OldServer)) > 0 then begin
                NewNote := ReplaceText(NewNote, OldServer, NewServer);
                Clear(RecordLink.Note);
                RecordLink.Note.CreateOutStream(NoteOutStream);
                NoteOutStream.WriteText(NewNote);
                HasChanges := true;
            end;
        end;

        if HasChanges then begin
            RecordLink.Modify();
            exit(true);
        end;

        exit(false);
    end;

    local procedure ReplaceText(SourceText: Text; OldValue: Text; NewValue: Text): Text
    var
        Position: Integer;
    begin
        Position := StrPos(UpperCase(SourceText), UpperCase(OldValue));
        while Position > 0 do begin
            SourceText := DelStr(SourceText, Position, StrLen(OldValue));
            SourceText := InsStr(SourceText, NewValue, Position);
            Position := StrPos(UpperCase(SourceText), UpperCase(OldValue));
        end;
        exit(SourceText);
    end;

    var
        NoteInStream: InStream;
        NoteOutStream: OutStream;

    local procedure GetCurrentServerName(): Text[250]
    var
        Url: Text;
        ServerName: Text[250];
        StartPos: Integer;
        EndPos: Integer;
    begin
        Url := GetUrl(ClientType::Web);
        StartPos := StrPos(Url, '://');
        if StartPos > 0 then begin
            StartPos += 3;
            EndPos := StrPos(CopyStr(Url, StartPos), '/');
            if EndPos > 0 then
                ServerName := CopyStr(Url, StartPos, EndPos - 1)
            else
                ServerName := CopyStr(Url, StartPos);
            EndPos := StrPos(ServerName, ':');
            if EndPos > 0 then
                ServerName := CopyStr(ServerName, 1, EndPos - 1);
        end;
        exit(ServerName);
    end;

    local procedure FindMostCommonOldServer(): Text[250]
    var
        RecordLink: Record "Record Link";
        ServerName: Text[250];
        CurrentServer: Text[250];
        NoteText: Text;
        InStr: InStream;
    begin
        CurrentServer := GetCurrentServerName();
        if RecordLink.FindSet() then
            repeat
                if RecordLink.URL1 <> '' then begin
                    ServerName := ExtractServerFromUrl(RecordLink.URL1);
                    if (ServerName <> '') and (ServerName <> CurrentServer) then
                        exit(ServerName);
                end;
                if RecordLink.Note.HasValue then begin
                    RecordLink.Note.CreateInStream(InStr);
                    InStr.ReadText(NoteText);
                    ServerName := ExtractServerFromUrl(NoteText);
                    if (ServerName <> '') and (ServerName <> CurrentServer) then
                        exit(ServerName);
                end;
            until RecordLink.Next() = 0;
        exit('');
    end;

    local procedure ExtractServerFromUrl(Url: Text): Text[250]
    var
        ServerName: Text[250];
        StartPos: Integer;
        EndPos: Integer;
    begin
        StartPos := StrPos(Url, '://');
        if StartPos > 0 then begin
            StartPos += 3;
            EndPos := StrPos(CopyStr(Url, StartPos), '/');
            if EndPos > 0 then
                ServerName := CopyStr(Url, StartPos, EndPos - 1)
            else
                ServerName := CopyStr(Url, StartPos);
            EndPos := StrPos(ServerName, ':');
            if EndPos > 0 then
                ServerName := CopyStr(ServerName, 1, EndPos - 1);
        end;
        exit(ServerName);
    end;
}
