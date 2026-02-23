codeunit 50504 "HISMigrate Record Links"
{
    trigger OnRun()
    begin
        MigrateRecordLinks();
    end;

    local procedure MigrateRecordLinks()
    var
        RecordLink: Record "Record Link";
        TempRecordLink: Record "Record Link" temporary;
        ConfirmMgt: Codeunit "Confirm Management";
        Counter: Integer;
        Fixed: Integer;
    begin
        if not ConfirmMgt.GetResponseOrDefault('Möchten Sie die Record Links migrieren?', false) then
            exit;

        if RecordLink.FindSet() then
            repeat
                if not ValidateRecordLink(RecordLink) then begin
                    TempRecordLink := RecordLink;
                    TempRecordLink.Insert();
                    Counter += 1;
                end;
            until RecordLink.Next() = 0;

        if Counter > 0 then begin
            Message('%1 ungültige Record Links gefunden. Migration wird gestartet...', Counter);

            if TempRecordLink.FindSet() then
                repeat
                    if RepairRecordLinkBySystemId(TempRecordLink) then
                        Fixed += 1;
                until TempRecordLink.Next() = 0;

            Message('Migration abgeschlossen.\Gefunden: %1\Repariert: %2\Verbleibend: %3', Counter, Fixed, Counter - Fixed);
        end else
            Message('Alle Record Links sind gültig. Keine Migration erforderlich.');
    end;

    local procedure ValidateRecordLink(RecordLink: Record "Record Link"): Boolean
    var
        RecRef: RecordRef;
    begin
        exit(RecRef.Get(RecordLink."Record ID"));
    end;

    local procedure RepairRecordLinkBySystemId(var TempRecordLink: Record "Record Link" temporary): Boolean
    var
        RecordLink: Record "Record Link";
        RecRef: RecordRef;
        FldRef: FieldRef;
        TableNo: Integer;
        OldSystemId: Guid;
    begin
        TableNo := TempRecordLink."Record ID".TableNo;
        if TableNo = 0 then
            exit(false);

        OldSystemId := ExtractSystemIdFromRecordId(TempRecordLink."Record ID");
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
            if RecordLink.Get(TempRecordLink."Link ID") then begin
                RecordLink."Record ID" := RecRef.RecordId;
                RecordLink.Modify();
                RecRef.Close();
                exit(true);
            end;
        end;

        RecRef.Close();
        exit(false);
    end;

    local procedure ExtractSystemIdFromRecordId(RecId: RecordId): Guid
    var
        RecIdText: Text;
        GuidText: Text;
        StartPos: Integer;
    begin
        RecIdText := Format(RecId);
        // RecordId Format in BC: 'TableName: Key1=Value1,Key2=Value2'
        // Bei SystemId-basierten Tabellen enthält es die SystemId

        // Versuche SystemId aus dem Format zu extrahieren
        if StrPos(RecIdText, '{') > 0 then begin
            StartPos := StrPos(RecIdText, '{');
            GuidText := CopyStr(RecIdText, StartPos, StrPos(RecIdText, '}') - StartPos + 1);
            exit(GuidText);
        end;

        exit(CreateGuid());
    end;

    procedure MigrateRecordLinksByTable(TableNo: Integer)
    var
        RecordLink: Record "Record Link";
        TempRecordLink: Record "Record Link" temporary;
        ConfirmMgt: Codeunit "Confirm Management";
        Counter: Integer;
        Fixed: Integer;
    begin
        if not ConfirmMgt.GetResponseOrDefault(StrSubstNo('Möchten Sie die Record Links für Tabelle %1 migrieren?', TableNo), false) then
            exit;

        if RecordLink.FindSet() then
            repeat
                if RecordLink."Record ID".TableNo() = TableNo then
                    if not ValidateRecordLink(RecordLink) then begin
                        TempRecordLink := RecordLink;
                        TempRecordLink.Insert();
                        Counter += 1;
                    end;
            until RecordLink.Next() = 0;

        if TempRecordLink.FindSet() then
            repeat
                if RepairRecordLinkBySystemId(TempRecordLink) then
                    Fixed += 1;
            until TempRecordLink.Next() = 0;

        Message('Tabelle %1:\Ungültige Links: %2\Repariert: %3', TableNo, Counter, Fixed);
    end;

    procedure GetInvalidRecordLinksCount(): Integer
    var
        RecordLink: Record "Record Link";
        Counter: Integer;
    begin
        if RecordLink.FindSet() then
            repeat
                if not ValidateRecordLink(RecordLink) then
                    Counter += 1;
            until RecordLink.Next() = 0;
        exit(Counter);
    end;
}
