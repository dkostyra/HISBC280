tableextension 50199 "HISKVSPSAZDE-Header" extends "KVSPSAZDE-Header"
{
    fields
    {
        modify("Job No.")
        {
            trigger OnAfterValidate()
            var
                Job: Record Job;
            begin
                if Rec."Job No." = '' then
                    exit;
                Job.Get(Rec."Job No.");
                Job.TestField(HISLost, false);
            end;
        }
    }

    internal procedure PrintJobEntryPerEmployee()
    var
        JobLedgerEntry: Record "Job Ledger Entry";
    begin
        Rec.TestField("No.");
        Rec.TestField(Date);
        JobLedgerEntry.Reset();
        JobLedgerEntry.SetRange(Type, Enum::"Job Journal Line Type"::Resource);
        JobLedgerEntry.SetRange("No.", Rec."No.");
        JobLedgerEntry.SetRange("Posting Date", CalcDate('<-CM>', Rec.Date), CalcDate('<+CM>', Rec.Date));
        JobLedgerEntry.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Usage);
        Report.Run(Report::KVSPSAJobEntriesPerEmployeeJ, true, true, JobLedgerEntry);
    end;

    internal procedure PrintJobTimeEntryPerEmployee()
    var
        KVSPSAJobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry;
    begin
        Rec.TestField("No.");
        Rec.TestField(Date);
        KVSPSAJobTimeLedgerEntry.Reset();
        KVSPSAJobTimeLedgerEntry.SetRange("Resource No.", Rec."No.");
        KVSPSAJobTimeLedgerEntry.SetRange("Posting Date", CalcDate('<-CM>', Rec.Date), CalcDate('<+CM>', Rec.Date));
        Report.Run(Report::KVSPSAJobTimeEntrPerEmployeeJ, true, true, KVSPSAJobTimeLedgerEntry);
    end;

    internal procedure PrintTVCard()
    var
        EmployeeTVX: Record EmployeeTVX;
        TimeCardTVX: Report TimeCardTVX;
    begin
        Rec.TestField("No.");
        Rec.TestField(Date);

        EmployeeTVX.SetRange("Employee No. - Resource", Rec."No.");
        EmployeeTVX.FindFirst();
        EmployeeTVX.SetRecFilter();
        TimeCardTVX.Def(EmployeeTVX."No.");
        TimeCardTVX.SetTableView(EmployeeTVX);
        TimeCardTVX.RunModal();
    end;
}
