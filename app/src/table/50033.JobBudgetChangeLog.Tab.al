table 50033 "HISJob Budget Change Log"
{
    Caption = 'Job Budget Change Log';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            Caption = 'Entry No.';
        }
        field(2; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(3; "Job No."; Code[20])
        {
            Caption = 'Job No.';
            TableRelation = Job."No.";
        }
        field(4; "Version No."; Code[20])
        {
            Caption = 'Version No.';
        }
        field(5; "Work Package Code"; Code[70])
        {
            Caption = 'Work Package Code';
            TableRelation = "KVSPSAWork Package".Code where(Code = field("Work Package Code"));
        }
        field(6; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(7; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
        }
        field(8; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(9; "Total Price (LCY)"; Decimal)
        {
            Caption = 'Total Price (LCY)';
        }
        field(10; Active; Boolean)
        {
            Caption = 'Active';
        }
        field(11; "Work Status"; Enum KVSPSAWorkStatusType)
        {
            Caption = 'Work Status';
        }
        field(12; "HISCustomer Reference"; Text[50])
        {
            Caption = 'Customer Reference';
        }
        field(20; "Old Value"; Text[250])
        {
            Caption = 'Old Value';
        }
        field(21; "New Value"; Text[250])
        {
            Caption = 'New Value';
        }
        field(22; Difference; Decimal)
        {
            Caption = 'Difference';
        }
        field(23; "Change Log Entry No."; Integer)
        {
            Caption = 'Change Log Entry No.';
            TableRelation = "Change Log Entry"."Entry No." where("Entry No." = field("Change Log Entry No."));
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    procedure InsertNewRecord(ChangeLogEntry: Record "Change Log Entry")
    var
        JobBudEntry: Record "HISJob Budget Change Log";
        JobPSPLine: Record KVSPSAJobPSPLine;
        RecRef: RecordRef;
        RecFound: Boolean;
        DecNewValue: Decimal;
        DecOldValue: Decimal;
        KeyString: Text[250];
        WhereLabel: Label 'WHERE(%1)', Locked = true;
    begin
        if ChangeLogEntry."Table No." <> Database::KVSPSAJobPSPLine then
            exit;
        if ChangeLogEntry."Field No." <> JobPSPLine.FieldNo("Total Price (LCY)") then
            exit;
        RecFound := false;
        if RecRef.Get(ChangeLogEntry."Record ID") then begin
#pragma warning disable AA0139
            KeyString := RecRef.GetPosition(true);
#pragma warning restore AA0139

            JobPSPLine.SetView(StrSubstNo(WhereLabel, KeyString));
            if JobPSPLine.FindFirst() then begin
                RecFound := true;
                JobBudEntry.Init();
                JobBudEntry.Date := Today;
                JobBudEntry."Job No." := JobPSPLine."Job No.";
                if StrLen(JobPSPLine."Version No.") = 1 then
                    JobBudEntry."Version No." := CopyStr(StrSubstNo('00%1', JobPSPLine."Version No."), 1, MaxStrLen(JobBudEntry."Version No."))
                else
                    JobBudEntry."Version No." := JobPSPLine."Version No.";
                JobBudEntry."Work Package Code" := JobPSPLine."No.";
                JobBudEntry."Line No." := JobPSPLine."Line No.";
                JobBudEntry."Starting Date" := JobPSPLine."Starting Date";
                JobBudEntry.Description := JobPSPLine.Description;
                JobBudEntry.Active := JobPSPLine.Active;
                JobBudEntry."Work Status" := JobPSPLine."Work Status";
                JobBudEntry."HISCustomer Reference" := JobPSPLine."HISCustomer Reference";
                if ChangeLogEntry.GetLocalOldValue() <> '' then begin
                    Evaluate(DecOldValue, ChangeLogEntry.GetLocalOldValue());
                    JobBudEntry."Old Value" := Format(DecOldValue, 0);
                end else begin
                    JobBudEntry."Old Value" := '0';
                    DecOldValue := 0;
                end;

                if ChangeLogEntry.GetLocalNewValue() <> '' then begin
                    Evaluate(DecNewValue, ChangeLogEntry.GetLocalNewValue());
                    JobBudEntry."New Value" := Format(DecNewValue, 0);
                end else begin
                    JobBudEntry."New Value" := '0';
                    DecNewValue := 0;
                end;
                JobBudEntry.Difference := DecNewValue - DecOldValue;
                JobBudEntry."Total Price (LCY)" := DecNewValue;
                JobBudEntry."Change Log Entry No." := ChangeLogEntry."Entry No.";
                JobBudEntry.Insert();
                SetOldEntriesInactive((JobBudEntry));
            end;
        end;
        if not RecFound then begin
            JobBudEntry.Init();
            JobBudEntry.Date := Today;
            if ChangeLogEntry.GetLocalOldValue() = '' then
                DecOldValue := 0
            else
                Evaluate(DecOldValue, ChangeLogEntry.GetLocalOldValue());
            if ChangeLogEntry.GetLocalNewValue() = '' then
                DecNewValue := 0
            else
                Evaluate(DecNewValue, ChangeLogEntry.GetLocalNewValue());
            JobBudEntry."Job No." := CopyStr(ChangeLogEntry."Primary Key Field 1 Value", 1, MaxStrLen(JobBudEntry."Job No."));
            JobBudEntry."Old Value" := Format(DecOldValue, 0);
            JobBudEntry."New Value" := Format(DecNewValue, 0);
            JobBudEntry.Difference := DecNewValue - DecOldValue;
            JobBudEntry."Total Price (LCY)" := DecNewValue;
            JobBudEntry."Change Log Entry No." := ChangeLogEntry."Entry No.";
            JobBudEntry.Insert();
        end;
    end;

    procedure SetOldEntriesInactive(pJobBudEntry: Record "HISJob Budget Change Log")
    var
        lJobBudEntry: Record "HISJob Budget Change Log";
    begin
        lJobBudEntry.SETRANGE("Job No.", pJobBudEntry."Job No.");
        lJobBudEntry.SETRANGE("Line No.", pJobBudEntry."Line No.");
        lJobBudEntry.SETRANGE("Work Package Code", pJobBudEntry."Work Package Code");
        lJobBudEntry.SETFILTER("Version No.", '<>%1', pJobBudEntry."Version No.");
        IF NOT lJobBudEntry.ISEMPTY THEN
            lJobBudEntry.MODIFYALL(Active, FALSE);
    end;
}
