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
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        Rec.TestField("Res.-No.");
        Rec.TestField(Date);
        JobLedgerEntryLoc.Reset();
        JobLedgerEntryLoc.SetRange(Type, JobLedgerEntryLoc.Type::Resource);
        JobLedgerEntryLoc.SetRange("No.", Rec."Res.-No.");
        JobLedgerEntryLoc.SetRange("Posting Date", CalcDate('<-CM>', Rec.Date), CalcDate('<+CM>', Rec.Date));
        JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);
        Report.Run(Report::KVSPSAJobEntriesPerEmployeeJ, true, true, JobLedgerEntryLoc);
    end;

    internal procedure PrintJobTimeEntryPerEmployee()
    var
        JobTimeLedgerEntryLoc: Record KVSPSAJobTimeLedgerEntry;
    begin
        Rec.TestField("Res.-No.");
        Rec.TestField(Date);
        JobTimeLedgerEntryLoc.Reset();
        JobTimeLedgerEntryLoc.SetRange("Resource No.", Rec."Res.-No.");
        JobTimeLedgerEntryLoc.SetRange("Posting Date", CalcDate('<-CM>', Rec.Date), CalcDate('<+CM>', Rec.Date));
        Report.Run(Report::KVSPSAJobTimeEntrPerEmployeeJ, true, true, JobTimeLedgerEntryLoc);
    end;

    internal procedure PrintTVCard()
    var
        EmployeeTLoc: Record EmployeeTVX;
        TimeCardTVX: Report TimeCardTVX;
    begin
        Rec.TestField("No.");
        Rec.TestField(Date);

        EmployeeTLoc.SetRange("Employee No. - Resource", Rec."No.");
        EmployeeTLoc.FindFirst();
        TimeCardTVX.Def(EmployeeTLoc."No.");
        TimeCardTVX.SetTableView(EmployeeTLoc);
        TimeCardTVX.RunModal();
    end;
}
