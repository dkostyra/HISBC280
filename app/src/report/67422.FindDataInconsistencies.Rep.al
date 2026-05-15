report 67422 HISFindDataInconsistencies
{
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Find Data Inconsistencies between Job Ledger Entry and Time Ledger Entry';
    ApplicationArea = All;
    DefaultRenderingLayout = ExcelList;
    ObsoleteReason = 'Only for debugging and making sure the data is consistent';
    ObsoleteState = Pending;
    ObsoleteTag = '2026-05-15';

    dataset
    {
        dataitem(JobTimeLedgerEntry; KVSPSAJobTimeLedgerEntry)
        {
            column(Entry_No_; "Entry No.") { IncludeCaption = true; }
            column(Posting_Date; "Posting Date") { IncludeCaption = true; }
            column(Job_No_; "Job No.") { IncludeCaption = true; }
            column(Resource_No_; "Resource No.") { IncludeCaption = true; }
            column(Status; GlobalStatusText) { }

            trigger OnAfterGetRecord()
            begin
                CheckTimeEntry(JobTimeLedgerEntry);
            end;
        }

    }
    rendering
    {
        layout(ExcelList)
        {
            Type = Excel;
            Caption = 'Job Time Ledger Entry Inconsistencies';
            LayoutFile = 'JobtimeLedgerEntryInconsistencies.xlsx';
        }
    }
    trigger OnPreReport()
    var
        JobsSetup: Record "Jobs Setup";
    begin
        JobsSetup.Get();
        // make sure, that the posting should be immeadiatly. 
        // else, the job time ledger entry might not be transferred to the job, or might be changed to another task numer or job during the transfer
        // as a decision of the project leader.
        JobsSetup.TestField("KVSPSAZDE Posting", JobsSetup."KVSPSAZDE Posting"::"Job-TimeAndJobLedgerEntry");
    end;

    var
        GlobalStatusText: Text;

    local procedure CheckTimeEntry(var JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry)
    var
        JobLedgerEntry: Record "Job Ledger Entry";
    begin
        GlobalStatusText := '';

        if JobTimeLedgerEntry."Transfered Job Entry No." = 0 then begin
            GlobalStatusText := 'Not transferred to Job Ledger Entry';
            exit;
        end;

        if not JobLedgerEntry.Get(JobTimeLedgerEntry."Transfered Job Entry No.") then begin
            GlobalStatusText := 'Transferred to Job Ledger Entry, but the Job Ledger Entry is missing';
            exit;
        end;

        if not TestSeveralFields(JobLedgerEntry, JobTimeLedgerEntry) then begin
            GlobalStatusText := GetLastErrorText;
            exit;
        end;

        if GlobalStatusText = '' then
            CurrReport.Skip();
    end;

    [TryFunction]
    local procedure TestSeveralFields(JobLedgerEntry: Record "Job Ledger Entry"; JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry)
    begin
        jobledgerentry.testfield("Job No.", JobTimeLedgerEntry."Job No.");
        jobledgerentry.testfield(Type, Enum::"Job Journal Line Type"::Resource);
        JobLedgerEntry.testfield("No.", JobTimeLedgerEntry."Resource No.");
        JobLedgerEntry.testfield("Posting Date", JobTimeLedgerEntry."Posting Date");
        JobLedgerEntry.testfield("KVSPSAWork Package Code", JobTimeLedgerEntry."Work Package Code");
        JobLedgerEntry.testfield("KVSPSAEntry No. Time Ledger", JobTimeLedgerEntry."Entry No.");
    end;
}