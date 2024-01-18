table 5408916 "HISArchiving Job"
{

    fields
    {
        field(10; "Entry No."; Integer)
        {
            Caption = 'Job No.';
        }
        field(20; "Fieldmapping No."; Integer)
        {
            Caption = 'Fieldmapping No.';
            TableRelation = "Fieldmapping Header"."Entry No.";
        }
        field(30; "Table ID"; Integer)
        {
            Caption = 'Table Id';
            TableRelation = Object.ID WHERE (Type = CONST (Table));
        }
        field(40; "Record Position"; Text[250])
        {
            Caption = 'Record position';
        }
        field(50; "Action Type"; Option)
        {
            Caption = 'Action Type';
            OptionMembers = Archive,"Query";
        }
        field(60; "Action Object"; Option)
        {
            Caption = 'Action Object';
            OptionCaption = 'Index,Report,Scan,File,Image,Tray,Print Document,Store Incoming,Update Incoming,Show Document,Edit Document,Incoming Documents';
            OptionMembers = Index,"Report",Scan,File,Image,Tray,"Print Document","Store Incoming","Update Incoming","Show Document","Edit Document","Incoming Documents";
        }
        field(70; "File Name"; Text[250])
        {
            Caption = 'file name';
        }
        field(80; "Batch Code"; Code[10])
        {
            Caption = 'Batch code';
        }
        field(90; State; Option)
        {
            Caption = 'State';
            OptionMembers = New,Processed,Error;
        }
        field(100; "User ID"; Code[50])
        {
            Caption = 'User Id';
        }
        field(110; "Date"; Date)
        {
            Caption = 'Date';
        }
        field(120; "Time"; Time)
        {
            Caption = 'Time';
        }
        field(130; Description; Text[250])
        {
            Caption = 'Description';
        }
        field(140; "Processing Date"; Date)
        {
            Caption = 'Processing date';
        }
        field(150; "Processing Time"; Time)
        {
            Caption = 'Processing time';
        }
        field(160; "Archive History Entry No."; Integer)
        {
            Caption = 'Archive history entry no.';
            TableRelation = "Archive History"."Entry No." WHERE ("Table ID" = FIELD ("Table ID"),
                                                                 "Record Position" = FIELD ("Record Position"));
        }
        field(170; "Delayed Processing"; Boolean)
        {
            Caption = 'Delayed processing';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        Text0001: Label 'Job erzeugt';
        Text0002: Label 'Fehler beim Starten der ECMBridge Direct Access';
        Text0003: Label 'ECMBridge Direct Access mit Fehler beendet';
        Text0004: Label 'ECMBridge Direct Access mit ok beendet';

    [Scope('Internal')]
    procedure CreateJob(FieldMapNo: Integer; TableID: Integer; RecPosition: Text[1024]; ActionObject: Integer; ActionType: Integer; Filename: Text[250]; BatchCode: Code[10]; UserId: Code[50]) JobID: Integer
    var
        ArchivingJobLoc: Record "Archiving Job";
        FldMapHeadLoc: Record "Fieldmapping Header";
        LastEntryNoLoc: Integer;
    begin
        if not FldMapHeadLoc.Get(FieldMapNo) then begin
            FldMapHeadLoc.SetRange("Action Type", ActionType);
            FldMapHeadLoc.SetRange("Action Object", ActionObject);
            FldMapHeadLoc.SetRange("Schema Type", FldMapHeadLoc."Schema Type"::SAPERION);
            if not FldMapHeadLoc.FindSet then exit(0);
        end;
        if ArchivingJobLoc.Find('+') then
            LastEntryNoLoc := ArchivingJobLoc."Entry No."
        else
            LastEntryNoLoc := 0;
        ArchivingJobLoc.Init;
        ArchivingJobLoc."Entry No." := LastEntryNoLoc;
        ArchivingJobLoc."Fieldmapping No." := FieldMapNo;
        ArchivingJobLoc."Table ID" := TableID;
        ArchivingJobLoc."Record Position" := RecPosition;
        ArchivingJobLoc."Action Type" := ActionType;
        ArchivingJobLoc."Action Object" := ActionObject;
        ArchivingJobLoc."File Name" := Filename;
        ArchivingJobLoc."Batch Code" := BatchCode;
        ArchivingJobLoc.State := ArchivingJobLoc.State::New;
        ArchivingJobLoc."User ID" := UserId;
        ArchivingJobLoc.Date := Today;
        ArchivingJobLoc.Time := SYSTEM.Time;
        ArchivingJobLoc.Description := Text0001;
        ArchivingJobLoc."Delayed Processing" := FldMapHeadLoc."Delayed Processing";
        repeat
            ArchivingJobLoc."Entry No." += 1;
        until ArchivingJobLoc.Insert;
        Commit;
        exit(ArchivingJobLoc."Entry No.");
    end;

    [Scope('Internal')]
    procedure ProcessJob(JobEntryNo: Integer; var Document: Record "ECMBridge Document") OK: Boolean
    var
        ECMBridgeLoc: Codeunit ECMBridge;
        ArchivingJobLoc: Record "Archiving Job";
    begin
        if not ArchivingJobLoc.Get(JobEntryNo) then exit(false);
        with ArchivingJobLoc do begin
            State := State::Error;
            Description := Text0002;
            "Processing Date" := Today;
            "Processing Time" := SYSTEM.Time;
            Modify;
            Commit;
            OK := ECMBridgeLoc.StartSaperion("Fieldmapping No.", "Table ID", "Record Position", "Action Object", "Action Type", "File Name",
                                               "Batch Code", Document, JobEntryNo, "Archive History Entry No.");
            if not OK then begin
                State := State::Error;
                Description := Text0003;
                "Processing Date" := Today;
                "Processing Time" := SYSTEM.Time;
            end else begin
                State := State::Processed;
                Description := Text0004;
                "Processing Date" := Today;
                "Processing Time" := SYSTEM.Time;
            end;
            Modify;
            Commit;
        end;
    end;
}

