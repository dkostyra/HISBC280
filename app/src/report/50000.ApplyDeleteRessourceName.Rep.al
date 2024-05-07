report 50000 HISApplyDeleteRessourceName
{
    ApplicationArea = All;
    Caption = 'ApplyDeleteRessourceName';
    Permissions = tabledata "Job Ledger Entry" = rm;
    ProcessingOnly = true;
    UsageCategory = None;

    procedure ApplyRessourceName(ResourcePar: Record Resource)
    begin
        UpdateJobLedgerEntries(ResourcePar."No.", ResourcePar.Name);
    end;

    procedure DeleteRessourceName(ResourcePar: Record Resource)
    var
        KVSRetiredEmployeeLbl: Label 'Retired Employee', MaxLength = 100;
    begin
        UpdateJobLedgerEntries(ResourcePar."No.", KVSRetiredEmployeeLbl);
    end;

    local procedure UpdateJobLedgerEntries(ResourceNo: Code[20]; NewResName: Text[100])
    var
        JobLedgerEntry: Record "Job Ledger Entry";
    begin
        JobLedgerEntry.SetRange("KVSPSAEfficiency Resource No.", ResourceNo);
        if JobLedgerEntry.FindSet() then
            repeat
                if JobLedgerEntry."KVSPSAEfficiency Resource Name" <> '' then begin
                    JobLedgerEntry."KVSPSAEfficiency Resource Name" := NewResName;
                    JobLedgerEntry.Modify(false);
                end;
            until JobLedgerEntry.Next() = 0;
    end;
}
