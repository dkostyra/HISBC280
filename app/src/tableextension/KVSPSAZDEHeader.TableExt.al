tableextension 50199 "HISKVSPSAZDE-Header" extends "KVSPSAZDE-Header"
{

    fields
    {
        modify("Job No.")
        {
            trigger onafterValidate()
            var
                Job: Record Job;
            begin
                if Rec."Job No." = '' then
                    exit;
                Job.Get(Rec."Job no.");
                Job.TestField(HISLost, false);
            end;
        }
    }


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

    internal procedure PrintJobTimeEntryPerEmployee()
    var
        JobTimeLedgerEntryLoc: Record KVSPSAJobTimeLedgerEntry;
    begin
        REc.TestField("Res.-No.");
        REc.TestField(Date);
        JobTimeLedgerEntryLoc.Reset;
        JobTimeLedgerEntryLoc.SetRange("Resource No.", REc."Res.-No.");
        JobTimeLedgerEntryLoc.SetRange("Posting Date", CalcDate('<-CM>', REc.Date), CalcDate('<+CM>', REc.Date));
        REPORT.Run(REPORT::KVSPSAJobTimeEntrPerEmployeeJ, true, true, JobTimeLedgerEntryLoc);
    end;

    internal procedure PrintJobEntryPerEmployee()
    var
        JobLedgerEntryLoc: Record "Job Ledger Entry";
    begin
        Rec.TestField("Res.-No.");
        Rec.TestField(Date);
        JobLedgerEntryLoc.Reset;
        JobLedgerEntryLoc.SetRange(Type, JobLedgerEntryLoc.Type::Resource);
        JobLedgerEntryLoc.SetRange("No.", Rec."Res.-No.");
        JobLedgerEntryLoc.SetRange("Posting Date", CalcDate('<-CM>', Rec.Date), CalcDate('<+CM>', Rec.Date));
        JobLedgerEntryLoc.SetRange("Entry Type", JobLedgerEntryLoc."Entry Type"::Usage);
        REPORT.Run(REPORT::KVSPSAJobEntriesPerEmployeeJ, true, true, JobLedgerEntryLoc);
    end;
}
