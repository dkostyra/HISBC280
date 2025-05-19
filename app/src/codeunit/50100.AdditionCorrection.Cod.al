codeunit 50100 "Addition Correction"
{
    Permissions =
        tabledata "Job Ledger Entry" = M,
        tabledata "Res. Ledger Entry" = M;

    // Ressourcenposten

    // Kostenstellen/trägerposten? - Notwendig?

    // Projektkontoposten -> Können komplett neu erstellt werden.

    // Forecast posten u. Hist Forcast Posten -> Werden abgelöst durch rollierende Planung?

    // Budgetposten -> Sind im Stapel ggfs. enthalten?

    // Job Document Line`-> Stapel?

    // Projektbewertungs Einrichtung ändern (Manuelle Änderung - durch Hörmann) (Logik
    //Jetzt: oft 32zeilig, eine zeile Einstandsbetrag, eine Zeile Stufe 1, eine zeile einstandsbetrag - stufe 1) (A, B , C)
    // neu: auch 3zeilig, eine Zeile Stufe 1, Eine Zeile Einstandsbetrag, eine Zeile einstandsbetrag + Stufe 1. (B, C, A)
    // Projektkontenschema Einrichtung ändern (Manuelle Änderung - durch Hörmann) (Projektauswertungsbericht)

    // Weitere Punkte?

    // Projektposten mit Menge (Basis) = 0?
    // Ist EP (ursp.) = EP und EP Betrag
    // EK-Preis wird nicht geändert
    // Keine Fremdwärungen vorhanden

    // Ressourcenposten aus Projektposten ändern anhand der Ressourcen Postennr. im Projektposten (Ledger Entry Type, Ledger Entry No.)

    // Laufzeitoptimierung
    // Neue Felder Addition Setup
    // - Commit after (integer)
    // - Committed (integer)
    // Schleife mit commit und speicherung des letzten verarbeiteten Posten LfdNr.
    // Bei Neustart bei gespeichertem Posten anfangen.

    trigger OnRun()
    var
        AdditionSetup: Record HISAdditionSetup;
        UserSetup: Record "User Setup";
        ConfirmManagement: Codeunit "Confirm Management";
        UpdateAdditionManualSubscribers: Codeunit HISAdditionManualSubscribers;
        WithCheck: Boolean;
        WithWindow: Boolean;
        CheckValuesQst: Label 'Do you want to check the values?';
        ShowWindowQst: Label 'Do you want to see a progress window?';

    begin
        // needed for report, check before failing too late
        UserSetup.Get(UserId);
        UserSetup.TestField("HISEdit Job Closing", true);
        UserSetup.TestField("HISAllow Job Status Change", true);

        if not AdditionSetup.Get() then
            exit;
        if AdditionSetup.OverheadLevel1NotInUnitCost then // already set - do nothing
            exit;

        WithCheck := ConfirmManagement.GetResponseOrDefault(CheckValuesQst, true);
        WithWindow := ConfirmManagement.GetResponseOrDefault(ShowWindowQst, false);
        AdditionSetup.OverheadLevel1NotInUnitCost := true;
        AdditionSetup.Modify();

        BindSubscription(UpdateAdditionManualSubscribers);

        HandleJobLedgerEntries(WithCheck, WithWindow);

        UnbindSubscription(UpdateAdditionManualSubscribers);
        StartUpdateReport();
    end;

    local procedure StartUpdateReport()
    var
        HISUpdateAddition: Report HISUpdateAddition;
    begin
        HISUpdateAddition.SetHideMEssage();
        HISUpdateAddition.UseRequestPage := false;
        HISUpdateAddition.RunModal()
    end;

    local procedure HandleJobLedgerEntries(WithCheck: Boolean; WithWindow: Boolean)
    var
        AdditionSetup: Record HISAdditionSetup;
        OrgJobLedgerEntryRecordRef: RecordRef;
        EntryNoFieldRef: FieldRef;
        FilterString: Label 'WHERE(Entry No.=FILTER(%1..%2))';
        MyFilter: Text;
        LastEntryNo: integer;
        CurrEntryNo: Integer;
        Window: Dialog;
    begin
        AdditionSetup.Get();
        AdditionSetup.TestField("Commit after every");
        OrgJobLedgerEntryRecordRef.Open(56326); // table 56326 "TEMP 169"
        OrgJobLedgerEntryRecordRef.SetLoadFields(1, 2, 50500, 50501, 50509);
        // Remember last orig Entry No.        
        if not OrgJobLedgerEntryRecordRef.FindLast() then
            Error('No Job Ledger Entries available');
        CurrEntryNo := AdditionSetup."Last committed EntryNo";
        EntryNoFieldRef := OrgJobLedgerEntryRecordRef.Field(1); // field(1; "Entry No."; Integer)
        LastEntryNo := EntryNoFieldRef.Value;

        // Do portions until current Entry No equals last Entry No.              
        AdditionSetup.LockTable();
        if WithWindow then begin
            Window.Open('Last Entry %1, Current Entry %2');
            Window.Update(1, LastEntryNo);
        end;
        repeat
            MyFilter := StrSubstNo(FilterString, AdditionSetup."Last committed EntryNo" + 1, AdditionSetup."Last committed EntryNo" + AdditionSetup."Commit after every");
            OrgJobLedgerEntryRecordRef.SetView(MyFilter);
            if OrgJobLedgerEntryRecordRef.FindSet() then
                repeat
                    HandleJobLedgerEntry(OrgJobLedgerEntryRecordRef, WithCheck);
                until OrgJobLedgerEntryRecordRef.Next() = 0;
            EntryNoFieldRef := OrgJobLedgerEntryRecordRef.Field(1);
            CurrEntryNo := EntryNoFieldRef.Value;
            if WithWindow then
                Window.Update(2, CurrEntryNo);
            AdditionSetup."Last committed EntryNo" := CurrEntryNo;
            AdditionSetup.Modify();
            Commit();
        until CurrEntryNo = LastEntryNo;
        if WithWindow then
            Window.Close();
    end;

    local procedure UpdateResLedgerEntryFromJobLedgerEntry(JobLedgerEntry: Record "Job Ledger Entry")
    var
        ResourceLedgerEntry: Record "Res. Ledger Entry";
    begin
        if JobLedgerEntry."Ledger Entry Type" <> Enum::"Job Ledger Entry Type"::Resource then
            exit;

        if not ResourceLedgerEntry.Get(JobLedgerEntry."Ledger Entry No.") then
            exit;

        // TODO  HIS ggfs. abgleich mit Orig-Record aus Temp-Tabelle Migration?

        ResourceLedgerEntry."Unit Cost" := JobLedgerEntry."Unit Cost (LCY)";
        ResourceLedgerEntry."Total Cost" := JobLedgerEntry."Total Cost (LCY)";
        ResourceLedgerEntry.Modify();
    end;

    local procedure HandleJobLedgerEntry(var OrgJobLedgerEntryRecordRef: RecordRef; WithCheck: Boolean)
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
        Job: Record Job;
        JobLedgerEntry: Record "Job Ledger Entry";
        EntryNoFieldRef, JobNoFieldRef, OverHeadLevel1LCYFieldRef, OverHeadLevel2LCYFieldRef, TotalCostWithOverheadLCYFieldRef : FieldRef;
        JobNo: Code[20];
        OverheadValueOneLCY, OverheadValueTwoLCY, TotalCostWithOverhead : Decimal;
        EntryNo: Integer;
        DifferenceToLargeErr: Label 'The difference between old and new %1 in job ledger entry %2 is more than %3.', Comment = '%1 Field To Check, %2 = Entry Number, %3 - allowed difference';
    begin
        OverHeadLevel1LCYFieldRef := OrgJobLedgerEntryRecordRef.Field(50500); // field(50500; "Overhead Level 1 (LCY)"; Decimal)
        OverheadValueOneLCY := OverHeadLevel1LCYFieldRef.Value;
        if OverheadValueOneLCY = 0 then
            exit;

        JobNoFieldRef := OrgJobLedgerEntryRecordRef.Field(2); // field(2; "Job No."; Code[20])
        Evaluate(JobNo, JobNoFieldRef.Value);

        if not Job.Get(JobNo) then
            exit;

        if Job.Status = Enum::"Job Status"::Completed then
            exit;

        EntryNoFieldRef := OrgJobLedgerEntryRecordRef.Field(1); // field(1; "Entry No."; Integer)
        EntryNo := EntryNoFieldRef.Value;

        JobLedgerEntry.Get(EntryNo);
        JobLedgerEntry."Total Cost (LCY)" := JobLedgerEntry."Total Cost (LCY)" - OverheadValueOneLCY;
        if JobLedgerEntry."Quantity (Base)" <> 0 then
            JobLedgerEntry."Unit Cost (LCY)" := JobLedgerEntry."Total Cost (LCY)" / JobLedgerEntry."Quantity (Base)"
        else
            JobLedgerEntry."Unit Cost (LCY)" := JobLedgerEntry."Unit Cost (LCY)" - OverheadValueOneLCY;
        JobLedgerEntry.TestField("Currency Factor", 1);  // Mal oder Durch CurrFaktor?
        JobLedgerEntry."Unit Cost" := JobLedgerEntry."Unit Cost (LCY)";
        JobLedgerEntry."Total Cost" := JobLedgerEntry."Total Cost (LCY)";
        JobLedgerEntry."Original Total Cost (LCY)" := JobLedgerEntry."Total Cost (LCY)";
        JobLedgerEntry."Original Total Cost" := JobLedgerEntry."Total Cost";
        JobLedgerEntry."Original Unit Cost" := JobLedgerEntry."Unit Cost";
        JobLedgerEntry."Original Unit Cost (LCY)" := JobLedgerEntry."Unit Cost (LCY)";
        JobLedgerEntry.Modify();
        // Modify sorgt jetzt für die ERstellung bzw. Aktualisierung des Postens HISJobLedgerEntryAdd

        UpdateResLedgerEntryFromJobLedgerEntry(JobLedgerEntry);

        if not WithCheck then
            exit;

        JobLedgerEntryAdd.Get(JobLedgerEntry."Entry No.");

        if Abs(JobLedgerEntryAdd.OverheadLevel1LCY - OverheadValueOneLCY) > 1 then
            Error(DifferenceToLargeErr, JobLedgerEntryAdd.FieldCaption(OverheadLevel1LCY), JobLedgerEntry."Entry No.", 1);

        OverHeadLevel2LCYFieldRef := OrgJobLedgerEntryRecordRef.Field(50501); // field(50501; "Overhead Level 2 (LCY)"; Decimal)
        OverheadValueTwoLCY := OverHeadLevel2LCYFieldRef.Value;

        if Abs(JobLedgerEntryAdd.OverheadLevel2LCY - OverheadValueTwoLCY) > 0.05 then
            Error(DifferenceToLargeErr, JobLedgerEntryAdd.FieldCaption(OverheadLevel2LCY), JobLedgerEntry."Entry No.", 0.05);

        TotalCostWithOverheadLCYFieldRef := OrgJobLedgerEntryRecordRef.Field(50509); // field(50501; "Overhead Level 2 (LCY)"; Decimal)
        TotalCostWithOverhead := TotalCostWithOverheadLCYFieldRef.Value;

        if Abs((JobLedgerEntryAdd.TotalCostWithOverheadLCY) - TotalCostWithOverhead) > 0.1 then
            Error(DifferenceToLargeErr, JobLedgerEntryAdd.FieldCaption(TotalCostWithOverheadLCY), JobLedgerEntry."Entry No.", 0.1);
    end;
}
