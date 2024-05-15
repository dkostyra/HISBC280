pageextension 50183 HISKVSADVAdvancePlanningChart extends "KVSADVAdvance Planning Chart"
{
    layout
    {
        // Add changes to page layout here
    }

    actions
    {
        // Add changes to page actions here
    }

    var
        TotalSalesAmount, RemainingAmount : Decimal;
        HISEnterNoOfCopiesTxt: Label 'Enter quantity of copies', Comment = 'Bitte Anzahl Kopien eingeben';


    trigger OnModifyRecord(): Boolean
    var
        HISNoModificationAllowedErr: Label 'It is not allowed to modify this record.', Comment = 'Dieser Datensatz kann nicht mehr verändert werden.';
    begin
        if Rec."Advance Invoice No." <> '' then
            if (Rec.Description = xRec.Description) and (Rec."Description 2" = xRec."Description 2") and
               (Rec."KVSPSAADVMilestone passed" = xRec."KVSPSAADVMilestone passed")
            then
                Error(HISNoModificationAllowedErr);
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        Rec.TestField("Advance Invoice No.");
    end;

    trigger OnOpenPage()
    begin
        TotalSalesAmount := CalcSalesAmountPSP;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if SumClosingPlanningEntries <> 0 then
            RemainingAmount := TotalSalesAmount - SumClosingPlanningEntries
        else
            RemainingAmount := TotalSalesAmount - SumAdvancePlanningEntries;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        // TODO: Abstimmung welche Summen in Anzahlungsplan angezeigt werden sollen. Ggf. Überarbeitung
        if SumClosingPlanningEntries <> 0 then
            RemainingAmount := TotalSalesAmount - SumClosingPlanningEntries
        else
            RemainingAmount := TotalSalesAmount - SumAdvancePlanningEntries;

        // TODO: ECM
        //IF FilePlanActive THEN BEGIN
        //    CurrPage.FilePlan.PAGE.InitECMBridge(TABLENAME, GETPOSITION(FALSE), 0, 0, TRUE, CurrPage.OBJECTID);
        //    CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        //END;
    end;

    local procedure CalcSalesAmountPSP(): Decimal;
    var
        Job: Record Job;
        AdvanceChain: Record KVSADVAdvanceChain;
    begin
        AdvanceChain.SetLoadFields("Source Table ID", "Source Record SystemID");
        AdvanceChain.Get(Rec."Advance Chain Entry No.");
        if AdvanceChain."Source Table ID" = Database::Job then
            exit(0);
        if not Job.GetBySystemId(AdvanceChain."Source Record SystemID") then
            exit(0);
        Job.CalcFields("HISJob Proceeds");
        exit(Job."HISJob Proceeds");
    end;
}