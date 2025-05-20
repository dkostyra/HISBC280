codeunit 50029 HISImportAdvance
{
    TableNo = "KVSADVAdvance Planning Entry";

    trigger OnRun()
    var
        AdvImport: Record HISAdvanceImport;
        SkipRecord: Boolean;
        TestRun: Boolean;
        NoMod: Integer;
        NoNotFound: Integer;
        NoOfDuplicates: Integer;
        NoSkipped: Integer;
    begin
        if not AdvImport.IsEmpty then
            if Confirm('Delete Imported Records?', false) then begin
                AdvImport.DeleteAll();
                exit;
            end;
        if Confirm('Test run?') then
            TestRun := true;

        if Rec.FindSet() then
            repeat
                SkipRecord := false;
                AdvImport.SetRange("Job No.", Rec."Job No.");
                AdvImport.SetRange("Date of Invoice", Rec."Date of Invoice");
                AdvImport.SetRange("Adv. Amount", Rec."Adv.Amount");
                AdvImport.SetRange("Advance Invoice No.", Rec."Advance Invoice No.");
                AdvImport.SetRange("Source Account No.", Rec."Source Account No.");
                AdvImport.SetRange("Work Package Code", Rec."KVSPSAADVWork Package Code");
                AdvImport.SetRange(Description, Rec.Description);

                case Rec."Source Table ID" of
                    Database::Job:
                        AdvImport.SetRange("Source Type", AdvImport."Source Type"::Projekt);
                    Database::"Sales Header":
                        AdvImport.SetRange("Source Type", AdvImport."Source Type"::Verkauf);
                    Database::"Purchase Header":
                        AdvImport.SetRange("Source Type", AdvImport."Source Type"::Einkauf);
                    else
                        SkipRecord := true;
                end;
                case Rec."Planing Type" of
                    Enum::KVSADVAdvancePlanningType::Advance:
                        AdvImport.SetRange("Planing Type", AdvImport."Planing Type"::Anzahlung);

                    Enum::KVSADVAdvancePlanningType::"Closing Invoice":
                        AdvImport.SetRange("Planing Type", AdvImport."Planing Type"::Schlussrechnung);

#pragma warning disable AL0603
                    3:
#pragma warning restore AL0603
                        AdvImport.SetRange("Planing Type", AdvImport."Planing Type"::"VK-Rechnung");
#pragma warning restore
                end;
                if AdvImport.FindSet() then begin

                    if AdvImport.Count <> 1 then begin
                        NoOfDuplicates += 1;
                        SkipRecord := true;
                    end;
                end else begin
                    SkipRecord := true;
                    NoNotFound += 1;
                end;
                if not SkipRecord then begin
                    Rec."Description 2" := AdvImport."Description 2";
                    Rec."HISCustomer Reference No." := AdvImport."Customer Reference No.";
                    Rec."HISMilestone UserID" := AdvImport."Milestone UserID";
                    Rec."HISGuarantee Statement No." := AdvImport."Guarantee Statement No.";
                    Rec."HISMilestone Date" := AdvImport."Milestone Date";
                    if not TestRun then
                        Rec.Modify();
                    NoMod += 1;

                end else
                    NoSkipped += 1;
            until Rec.Next() = 0;
        Message('No Mod: %1, No Skipped %2, No not Found: %3, Duplicates: %4', NoMod, NoSkipped, NoNotFound, NoOfDuplicates);
    end;
}
