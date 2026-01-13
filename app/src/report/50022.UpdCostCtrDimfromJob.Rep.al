report 50022 "HISUpd Cost Ctr Dim from Job"
{
    ApplicationArea = All;
    Caption = 'Update Cost Center Dimension from Job';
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
                ProcessJobLedgerEntries();
                ProcessJobTimeLedgerEntries();
                ProcessResourceLedgerEntries();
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
                        ToolTip = 'Specifies the dimension code that should be updated from the Job. This must be a shortcut dimension.';

                        trigger OnValidate()
                        begin
                            CheckDimensionCodeIsShortcutDim();
                        end;
                    }
                }
            }
        }
    }

    local procedure ProcessJobLedgerEntries()
    var
        JobLedgerEntry: Record "Job Ledger Entry";
        DimensionManagement: Codeunit DimensionManagement;
        DimValueCodeFromJob: Code[20];
        DimensionNo: Integer;
    begin
        JobLedgerEntry.SetRange("Job No.", Job."No.");
        JobLedgerEntry.SetRange(Type, JobLedgerEntry.Type::Resource);

        if JobLedgerEntry.FindSet(true) then
            repeat
                DimValueCodeFromJob := GetDimValueFromJob(DimensionNo);

                if UpdateDimensionValue(JobLedgerEntry."Dimension Set ID", DimValueCodeFromJob, DimensionNo) then begin
                    DimensionManagement.UpdateGlobalDimFromDimSetID(
                        JobLedgerEntry."Dimension Set ID", JobLedgerEntry."Global Dimension 1 Code", JobLedgerEntry."Global Dimension 2 Code");
                    JobLedgerEntry.Modify(false);
                    CounterJobLedgerEntry += 1;
                    CounterTotal += 1;
                end;
            until JobLedgerEntry.Next() = 0;
    end;

    local procedure ProcessJobTimeLedgerEntries()
    var
        JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry;
        DimensionManagement: Codeunit DimensionManagement;
        DimValueCodeFromJob: Code[20];
        DimensionNo: Integer;
    begin
        JobTimeLedgerEntry.SetRange("Job No.", Job."No.");

        if JobTimeLedgerEntry.FindSet(true) then
            repeat
                DimValueCodeFromJob := GetDimValueFromJob(DimensionNo);

                if UpdateDimensionValue(JobTimeLedgerEntry."Dimension Set ID", DimValueCodeFromJob, DimensionNo) then begin
                    DimensionManagement.UpdateGlobalDimFromDimSetID(
                      JobTimeLedgerEntry."Dimension Set ID", JobTimeLedgerEntry."Shortcut Dimension 1 Code", JobTimeLedgerEntry."Shortcut Dimension 2 Code");
                    JobTimeLedgerEntry.Modify(false);
                    CounterJobTimeLedgerEntry += 1;
                    CounterTotal += 1;
                end;
            until JobTimeLedgerEntry.Next() = 0;
    end;

    local procedure ProcessResourceLedgerEntries()
    var
        ResourceLedgerEntry: Record "Res. Ledger Entry";
        DimensionManagement: Codeunit DimensionManagement;
        DimValueCodeFromJob: Code[20];
        DimensionNo: Integer;
    begin
        ResourceLedgerEntry.SetRange("Job No.", Job."No.");

        if ResourceLedgerEntry.FindSet(true) then
            repeat
                DimValueCodeFromJob := GetDimValueFromJob(DimensionNo);

                if UpdateDimensionValue(ResourceLedgerEntry."Dimension Set ID", DimValueCodeFromJob, DimensionNo) then begin
                    DimensionManagement.UpdateGlobalDimFromDimSetID(
                        ResourceLedgerEntry."Dimension Set ID", ResourceLedgerEntry."Global Dimension 1 Code", ResourceLedgerEntry."Global Dimension 2 Code");
                    ResourceLedgerEntry.Modify(false);
                    CounterResourceLedgerEntry += 1;
                    CounterTotal += 1;
                end;
            until ResourceLedgerEntry.Next() = 0;
    end;

    local procedure GetDimValueFromJob(var DimensionNo: Integer): Code[20]
    begin
        case DimensionCodeToUpdate of
            GLSetup."Shortcut Dimension 1 Code":
                begin
                    DimensionNo := 1;
                    exit(Job."Global Dimension 1 Code");
                end;
            GLSetup."Shortcut Dimension 2 Code":
                begin
                    DimensionNo := 2;
                    exit(Job."Global Dimension 2 Code");
                end;
            GLSetup."Shortcut Dimension 3 Code":
                begin
                    DimensionNo := 3;
                    exit(GetShortCutDimensionValue(Job."No.", DimensionCodeToUpdate));
                end;
            GLSetup."Shortcut Dimension 4 Code":
                begin
                    DimensionNo := 4;
                    exit(GetShortCutDimensionValue(Job."No.", DimensionCodeToUpdate));
                end;
            GLSetup."Shortcut Dimension 5 Code":
                begin
                    DimensionNo := 5;
                    exit(GetShortCutDimensionValue(Job."No.", DimensionCodeToUpdate));
                end;
            GLSetup."Shortcut Dimension 6 Code":
                begin
                    DimensionNo := 6;
                    exit(GetShortCutDimensionValue(Job."No.", DimensionCodeToUpdate));
                end;
            GLSetup."Shortcut Dimension 7 Code":
                begin
                    DimensionNo := 7;
                    exit(GetShortCutDimensionValue(Job."No.", DimensionCodeToUpdate));
                end;
            GLSetup."Shortcut Dimension 8 Code":
                begin
                    DimensionNo := 8;
                    exit(GetShortCutDimensionValue(Job."No.", DimensionCodeToUpdate));
                end;
            else
                Error(DimensionMustBeShortcutErr, DimensionCodeToUpdate);
        end;
    end;

    local procedure GetShortCutDimensionValue(JobNo: Code[20]; DimensionCode: Code[20]): Code[20]
    var
        DefaultDimension: Record "Default Dimension";
    begin
        if DefaultDimension.Get(Database::Job, JobNo, DimensionCode) then
            exit(DefaultDimension."Dimension Value Code");

        exit('');
    end;

    local procedure UpdateDimensionValue(var DimensionSetID: Integer; NewDimValueCode: Code[20]; DimensionNo: Integer): Boolean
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
