report 50099 HISApplyDeleteRessourceName
{
    ApplicationArea = All;
    Caption = 'ApplyDeleteRessourceName';
    dataset
    {
        dataitem(Resource; Resource)
        {
        }
    }

    procedure ApplyRessourceName(ResourcePar: Record Resource)
    begin
        JobLedgerENtry.SetRange("KVSPSAEfficiency Resource No.", ResourcePar."No.");
        if JobLedgerENtry.FindSet() then
            repeat
                if JobLedgerENtry."KVSPSAEfficiency Resource Name" <> '' then begin
                    JobLedgerENtry."KVSPSAEfficiency Resource Name" := ResourcePar.Name;
                    JobLedgerENtry.Modify(false);
                end;
            until JobLedgerENtry.Next() = 0;
    end;

    procedure DeleteRessourceName(ResourcePar: Record Resource)
    begin
        JobLedgerENtry.SetRange("KVSPSAEfficiency Resource No.", ResourcePar."No.");
        if JobLedgerENtry.FindSet() then
            repeat
                if JobLedgerENtry."KVSPSAEfficiency Resource Name" <> '' then begin
                    JobLedgerENtry."KVSPSAEfficiency Resource Name" := KVSRetiredEmployeeLbl;
                    JobLedgerENtry.Modify(false);
                end;
            until JobLedgerENtry.Next() = 0;
    end;

    var
        JobLedgerENtry: Record "Job Ledger Entry";
        KVSRetiredEmployeeLbl: Label 'Retired Employee';
}
