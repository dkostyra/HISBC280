report 50000 HISApplyDeleteRessourceName
{
    ApplicationArea = All;
    Caption = 'ApplyDeleteRessourceName';
    ProcessingOnly = true;
    UsageCategory = None;
    Permissions = TableData "Job Ledger Entry" = rm;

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
        JobLedgerENtry.SetRange("KVSPSAEfficiency Resource No.", ResourceNo);
        if JobLedgerENtry.FindSet() then
            repeat
                if JobLedgerENtry."KVSPSAEfficiency Resource Name" <> '' then begin
                    JobLedgerENtry."KVSPSAEfficiency Resource Name" := NewResName;
                    JobLedgerENtry.Modify(false);
                end;
            until JobLedgerENtry.Next() = 0;
    end;
}
