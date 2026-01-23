report 50001 "HISUpd Cost Ctr from PSP Line"
{
    ApplicationArea = All;
    Caption = 'Update Cost Center from PSP Line';
    UsageCategory = Tasks;
    ProcessingOnly = true;
    Permissions = tabledata "Job Ledger Entry" = rm,
                  tabledata KVSPSAJobTimeLedgerEntry = rm,
                  tabledata "Res. Ledger Entry" = rm;

    dataset
    {
        dataitem(Job; Job)
        {
            RequestFilterFields = "No.", Status;
            dataitem("Job Ledger Entry"; "Job Ledger Entry")
            {
                DataItemLink = "Job No." = field("No.");
                DataItemTableView = where(Type = const(Resource));
                RequestFilterFields = "Posting Date";

                dataitem("Res. Ledger Entry"; "Res. Ledger Entry")
                {
                    DataItemLink = "Entry No." = field("Ledger Entry No.");

                    trigger OnPreDataItem()
                    begin
                        if "Job Ledger Entry"."Ledger Entry Type" <> "Job Ledger Entry"."Ledger Entry Type"::Resource then
                            CurrReport.Break();
                    end;

                    trigger OnAfterGetRecord()
                    begin
                        ProcessResourceLedgerEntry("Res. Ledger Entry");
                    end;
                }

                trigger OnAfterGetRecord()
                begin
                    ProcessJobLedgerEntry("Job Ledger Entry");
                end;
            }

            dataitem("Job Time Ledger Entry"; KVSPSAJobTimeLedgerEntry)
            {
                DataItemLink = "Job No." = field("No.");
                RequestFilterFields = "Posting Date";

                trigger OnAfterGetRecord()
                begin
                    ProcessJobTimeLedgerEntry("Job Time Ledger Entry");
                end;
            }

            trigger OnPreDataItem()
            begin
                if DimensionCodeToUpdate = '' then
                    Error(DimensionCodeMustBeSpecifiedErr);

                GLSetup.Get();
                CheckDimensionCodeIsShortcutDim();

                CounterTotal := 0;
                CounterJobLedgerEntry := 0;
                CounterJobTimeLedgerEntry := 0;
                CounterResourceLedgerEntry := 0;

                Window.Open(ProcessingTxt);
            end;

            trigger OnAfterGetRecord()
            begin
                Window.Update(1, "No.");
            end;

            trigger OnPostDataItem()
            begin
                Window.Close();
                Message(CompletedMsg, CounterJobLedgerEntry, CounterJobTimeLedgerEntry, CounterResourceLedgerEntry, CounterTotal);
            end;
        }
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';

                    field(DimensionCodeToUpdateField; DimensionCodeToUpdate)
                    {
                        ApplicationArea = All;
                        Caption = 'Dimension Code (Cost Center)';
                        TableRelation = Dimension.Code;
                        ToolTip = 'Specifies the dimension code that should be updated from the PSP Line. This must be a shortcut dimension.';

                        trigger OnValidate()
                        begin
                            CheckDimensionCodeIsShortcutDim();
                        end;
                    }
                }
            }
        }
    }

    local procedure ProcessJobLedgerEntry(var JobLedgerEntry: Record "Job Ledger Entry")
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
        DimensionManagement: Codeunit DimensionManagement;
        DimValueCodeFromPSPLine: Code[20];
    begin
        // Get dimension value from PSP Line
        if not GetPSPLine(JobPSPLine, JobLedgerEntry."Job No.", JobLedgerEntry."KVSPSAWork Package Code",
            JobLedgerEntry."KVSPSAPhase Code", JobLedgerEntry."KVSPSATask Code", JobLedgerEntry."KVSPSAStep Code") then
            exit;

        DimValueCodeFromPSPLine := GetDimValueFromPSPLine(JobPSPLine);

        if UpdateDimensionValue(JobLedgerEntry."Dimension Set ID", DimValueCodeFromPSPLine) then begin
            DimensionManagement.UpdateGlobalDimFromDimSetID(
                JobLedgerEntry."Dimension Set ID", JobLedgerEntry."Global Dimension 1 Code", JobLedgerEntry."Global Dimension 2 Code");
            JobLedgerEntry.Modify(false);
            CounterJobLedgerEntry += 1;
            CounterTotal += 1;
        end;
    end;

    local procedure ProcessResourceLedgerEntry(var ResourceLedgerEntry: Record "Res. Ledger Entry")
    var
        JobLedgerEntry: Record "Job Ledger Entry";
        JobPSPLine: Record KVSPSAJobPSPLine;
        DimensionManagement: Codeunit DimensionManagement;
        DimValueCodeFromPSPLine: Code[20];
    begin
        // Get corresponding Job Ledger Entry to retrieve PSP structure
        if not GetJobLedgerEntryFromResourceEntry(ResourceLedgerEntry, JobLedgerEntry) then
            exit;

        // Get dimension value from PSP Line
        if not GetPSPLine(JobPSPLine, JobLedgerEntry."Job No.", JobLedgerEntry."KVSPSAWork Package Code",
            JobLedgerEntry."KVSPSAPhase Code", JobLedgerEntry."KVSPSATask Code", JobLedgerEntry."KVSPSAStep Code") then
            exit;

        DimValueCodeFromPSPLine := GetDimValueFromPSPLine(JobPSPLine);

        if UpdateDimensionValue(ResourceLedgerEntry."Dimension Set ID", DimValueCodeFromPSPLine) then begin
            DimensionManagement.UpdateGlobalDimFromDimSetID(
                ResourceLedgerEntry."Dimension Set ID", ResourceLedgerEntry."Global Dimension 1 Code", ResourceLedgerEntry."Global Dimension 2 Code");
            ResourceLedgerEntry.Modify(false);
            CounterResourceLedgerEntry += 1;
            CounterTotal += 1;
        end;
    end;

    local procedure ProcessJobTimeLedgerEntry(var JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry)
    var
        JobPSPLine: Record KVSPSAJobPSPLine;
        DimensionManagement: Codeunit DimensionManagement;
        DimValueCodeFromPSPLine: Code[20];
    begin
        // Get dimension value from PSP Line
        if not GetPSPLine(JobPSPLine, JobTimeLedgerEntry."Job No.", JobTimeLedgerEntry."Work Package Code",
            JobTimeLedgerEntry."Phase Code", JobTimeLedgerEntry."Task Code", JobTimeLedgerEntry."Step Code") then
            exit;

        DimValueCodeFromPSPLine := GetDimValueFromPSPLine(JobPSPLine);

        if UpdateDimensionValue(JobTimeLedgerEntry."Dimension Set ID", DimValueCodeFromPSPLine) then begin
            DimensionManagement.UpdateGlobalDimFromDimSetID(
                JobTimeLedgerEntry."Dimension Set ID", JobTimeLedgerEntry."Shortcut Dimension 1 Code", JobTimeLedgerEntry."Shortcut Dimension 2 Code");
            JobTimeLedgerEntry.Modify(false);
            CounterJobTimeLedgerEntry += 1;
            CounterTotal += 1;
        end;
    end;

    local procedure GetPSPLine(var JobPSPLine: Record KVSPSAJobPSPLine; JobNo: Code[20]; WorkPackageCode: Code[20]; PhaseCode: Code[20]; TaskCode: Code[20]; StepCode: Code[20]): Boolean
    begin
        JobPSPLine.Reset();
        JobPSPLine.SetRange("Job No.", JobNo);
        JobPSPLine.SetRange("Active", true);
        JobPSPLine.SetRange("No.", WorkPackageCode);
        JobPSPLine.SetRange("Phase Code", PhaseCode);
        JobPSPLine.SetRange("Task Code", TaskCode);
        JobPSPLine.SetRange("Step Code", StepCode);
        exit(JobPSPLine.FindFirst());
    end;

    local procedure GetJobLedgerEntryFromResourceEntry(ResourceLedgerEntry: Record "Res. Ledger Entry"; var JobLedgerEntry: Record "Job Ledger Entry"): Boolean
    begin
        JobLedgerEntry.SetCurrentKey("Ledger Entry Type", "Ledger Entry No.");
        JobLedgerEntry.SetRange("Ledger Entry Type", JobLedgerEntry."Ledger Entry Type"::Resource);
        JobLedgerEntry.SetRange("Ledger Entry No.", ResourceLedgerEntry."Entry No.");
        exit(JobLedgerEntry.FindFirst());
    end;

    local procedure GetDimValueFromPSPLine(JobPSPLine: Record KVSPSAJobPSPLine): Code[20]
    var
        DimSetEntry: Record "Dimension Set Entry";
    begin
        case DimensionCodeToUpdate of
            GLSetup."Shortcut Dimension 1 Code":
                exit(JobPSPLine."Shortcut Dimension 1 Code");
            GLSetup."Shortcut Dimension 2 Code":
                exit(JobPSPLine."Shortcut Dimension 2 Code");
            GLSetup."Shortcut Dimension 3 Code":
                if DimSetEntry.Get(JobPSPLine."Dimension Set ID", DimensionCodeToUpdate) then
                    exit(DimSetEntry."Dimension Value Code");
            GLSetup."Shortcut Dimension 4 Code":
                if DimSetEntry.Get(JobPSPLine."Dimension Set ID", DimensionCodeToUpdate) then
                    exit(DimSetEntry."Dimension Value Code");
            GLSetup."Shortcut Dimension 5 Code":
                if DimSetEntry.Get(JobPSPLine."Dimension Set ID", DimensionCodeToUpdate) then
                    exit(DimSetEntry."Dimension Value Code");
            GLSetup."Shortcut Dimension 6 Code":
                if DimSetEntry.Get(JobPSPLine."Dimension Set ID", DimensionCodeToUpdate) then
                    exit(DimSetEntry."Dimension Value Code");
            GLSetup."Shortcut Dimension 7 Code":
                if DimSetEntry.Get(JobPSPLine."Dimension Set ID", DimensionCodeToUpdate) then
                    exit(DimSetEntry."Dimension Value Code");
            GLSetup."Shortcut Dimension 8 Code":
                if DimSetEntry.Get(JobPSPLine."Dimension Set ID", DimensionCodeToUpdate) then
                    exit(DimSetEntry."Dimension Value Code");
            else
                Error(DimensionMustBeShortcutErr, DimensionCodeToUpdate);
        end;

        exit('');
    end;

    local procedure UpdateDimensionValue(var DimensionSetID: Integer; NewDimValueCode: Code[20]): Boolean
    var
        KVSPSADimensionManagement: Codeunit KVSPSADimensionManagement;
        OperationType: Option " ","Add",AddAndModIfy;
        OldDimSetID: Integer;
        CurrentDimValue: Code[20];
    begin
        // Get current dimension value
        CurrentDimValue := GetCurrentDimValue(DimensionSetID);

        // If already the same value, no update needed
        if CurrentDimValue = NewDimValueCode then
            exit(false);

        // Skip if new dimension value is empty
        if NewDimValueCode = '' then
            exit(false);

        // Update dimension set
        OldDimSetID := DimensionSetID;
        DimensionSetID := KVSPSADimensionManagement.UpdateDimensionInExistingSet(OldDimSetID, DimensionCodeToUpdate, NewDimValueCode, false, OperationType::AddAndModIfy);
        exit(OldDimSetID <> DimensionSetID);
    end;

    local procedure GetCurrentDimValue(DimensionSetID: Integer): Code[20]
    var
        DimSetEntry: Record "Dimension Set Entry";
    begin
        if DimSetEntry.Get(DimensionSetID, DimensionCodeToUpdate) then
            exit(DimSetEntry."Dimension Value Code");
        exit('');
    end;

    local procedure CheckDimensionCodeIsShortcutDim()
    begin
        if DimensionCodeToUpdate = '' then
            exit;

        GLSetup.Get();

        if not (DimensionCodeToUpdate in [
            GLSetup."Shortcut Dimension 1 Code",
            GLSetup."Shortcut Dimension 2 Code",
            GLSetup."Shortcut Dimension 3 Code",
            GLSetup."Shortcut Dimension 4 Code",
            GLSetup."Shortcut Dimension 5 Code",
            GLSetup."Shortcut Dimension 6 Code",
            GLSetup."Shortcut Dimension 7 Code",
            GLSetup."Shortcut Dimension 8 Code"])
        then
            Error(DimensionMustBeShortcutErr, DimensionCodeToUpdate);
    end;

    var
        GLSetup: Record "General Ledger Setup";
        Window: Dialog;
        DimensionCodeToUpdate: Code[20];
        CounterTotal: Integer;
        CounterJobLedgerEntry: Integer;
        CounterJobTimeLedgerEntry: Integer;
        CounterResourceLedgerEntry: Integer;
        DimensionCodeMustBeSpecifiedErr: Label 'You must specify a Dimension Code to update.';
        DimensionMustBeShortcutErr: Label 'The Dimension Code %1 must be defined as a Shortcut Dimension in General Ledger Setup.', Comment = '%1 = Dimension Code';
        ProcessingTxt: Label 'Processing Job #1####################';
        CompletedMsg: Label 'Update completed.\\Job Ledger Entries updated: %1\Job Time Ledger Entries updated: %2\Resource Ledger Entries updated: %3\Total entries updated: %4', Comment = '%1 = Job Ledger Entry count, %2 = Job Time Ledger Entry count, %3 = Resource Ledger Entry count, %4 = Total count';
}
