report 50099 HISApplyDeleteRessourceName
{
    Caption = 'ApplyDeleteRessourceName';
    dataset
    {
        dataitem(Resource; Resource)
        {
        }
    }

    procedure ApplyRessourceName(ResourcePar: Record Resource)
    begin
        JobLedgerEntry.SETRANGE("KVSPSAEfficiency Resource No.", ResourcePar."No.");
        IF JobLedgerEntry.FINDSET THEN
            REPEAT
                IF JobLedgerEntry."KVSPSAEfficiency Resource Name" <> '' THEN BEGIN
                    JobLedgerEntry."KVSPSAEfficiency Resource Name" := ResourcePar.Name;
                    JobLedgerEntry.MODIFY(FALSE);
                END;
            UNTIL JobLedgerEntry.NEXT = 0;
    end;

    procedure DeleteRessourceName(ResourcePar: Record Resource)
    begin
        JobLedgerEntry.SETRANGE("KVSPSAEfficiency Resource No.", ResourcePar."No.");
        IF JobLedgerEntry.FINDSET THEN
            REPEAT
                IF JobLedgerEntry."KVSPSAEfficiency Resource Name" <> '' THEN BEGIN
                    JobLedgerEntry."KVSPSAEfficiency Resource Name" := KVSRetiredEmployeeLbl;
                    JobLedgerEntry.MODIFY(FALSE);
                END;
            UNTIL JobLedgerEntry.NEXT = 0;
    end;

    var
        JobLedgerENtry: Record "Job Ledger Entry";
        KVSRetiredEmployeeLbl: Label 'Retired Employee';
}


