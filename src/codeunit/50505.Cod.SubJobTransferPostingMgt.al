codeunit 50505 "Sub Job Transfer Posting Mgt."
{
    var
        C_KVS_UsageDiffQst: Label 'The value in line %1 for the transfer posting has a planned value of %2, and an actual value of %3, which makes a difference of %4. Do you want to continue?';
        C_KVS_UsageMissingErr: Label 'In PSP Line %1 the usage from the other job is missing. To continue, post this usage or correct the budgeted total cost.';

    [EventSubscriber(ObjectType::Table, Database::Job, 'OnBeforeValidateEvent', 'KVSPSAClosing Invoice created', false, false)]
    local procedure CheckPostingsFromSubJobsBeforeSetClosingIvoice(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        WorkPackageLoc: Record "KVSPSAWork Package";
    begin
        if not Rec."KVSPSAClosing Invoice created" then
            exit;

        WorkPackageLoc.Reset();
        WorkPackageLoc.SetCurrentKey("HISCheckUsageOnClosing Invoice");
        WorkPackageLoc.SetRange("HISCheckUsageOnClosing Invoice", true);
        if not WorkPackageLoc.FindSet(false) then
            exit;

        repeat
            CheckWorkPackageInPSPLines(Rec."No.", WorkPackageLoc.Code);
        until WorkPackageLoc.Next() = 0;
    end;

    local procedure CheckWorkPackageInPSPLines(JobNoPar: Code[20]; WorkPackageCodePar: Code[20])
    var
        PSAJobPSPLineLoc: Record KVSPSAJobPSPLine;
    begin
        PSAJobPSPLineLoc.Reset();
        PSAJobPSPLineLoc.SetRange("Job No.", JobNoPar);
        PSAJobPSPLineLoc.SetRange(Active, true);
        PSAJobPSPLineLoc.SetRange(Type, PSAJobPSPLineLoc.Type::"Work Package");
        PSAJobPSPLineLoc.SetRange("No.", WorkPackageCodePar);
        PSAJobPSPLineLoc.SetAutoCalcFields("Usage Total Cost (LCY)");
        if not PSAJobPSPLineLoc.FindSet(false) then
            exit;

        repeat
            CheckUsageInPSPLine(PSAJobPSPLineLoc);
        until PSAJobPSPLineLoc.Next() = 0;
    end;

    local procedure CheckUsageInPSPLine(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine)
    var
        DifferenceLoc: Decimal;
    begin
        if PSAJobPSPLineVar."Total Cost (LCY)" = 0 then
            exit; // Yes, could also be used as a filter...

        if PSAJobPSPLineVar."Usage Total Cost (LCY)" = 0 then
            Error(C_KVS_UsageMissingErr, PSAJobPSPLineVar.GetLineNoAndUniquePos());

        if PSAJobPSPLineVar."Usage Total Cost (LCY)" <> PSAJobPSPLineVar."Total Cost (LCY)" then begin
            DifferenceLoc := PSAJobPSPLineVar."Total Cost (LCY)" - PSAJobPSPLineVar."Usage Total Cost (LCY)";

            if DifferenceLoc = 0 then
                exit;
            if not Confirm(C_KVS_UsageDiffQst, false, PSAJobPSPLineVar.GetLineNoAndUniquePos(), PSAJobPSPLineVar."Total Cost (LCY)", PSAJobPSPLineVar."Usage Total Cost (LCY)", DifferenceLoc) then
                Error('');
        end;
    end;
}
