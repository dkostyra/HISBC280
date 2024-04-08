codeunit 50501 "HISAddition Mgt."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     54           created
    //                         93           Check User Permission After Calculate Additions
    //                         96           GetAdditionLevel2 (2 Only!)
    //                         112          Job Specific Addition Rates
    //                         156          Respcenterspecific Rates
    //                         957          Add Indirect Costs to Calculations
    //                         1150         Lvl 1 Overhead NOT in Unit Cost
    //                         1287         Update Addition Rates before Renaming Product Groups
    //                         1287         Check Runtrigger before delete AdditionRates while deleting Gen. Product Posting Group

    Permissions = tabledata "KVSPSA Job Budget Entry" = rm;

    var
        GLSetup: Record "General Ledger Setup";
        AdditionSetup: Record "HISAddition Setup";
        JobStatusBudgetModifCheck: Codeunit HISJobStatusBudgetModifCheck;
        HasGotAdditionSetup: Boolean;
        HasGotGLSetup: Boolean;
        ResponsibilityCenterCode: Code[10];
        LastJobNo: Code[20];
        C_KVS_CompanyNotHandledErr: Label 'Company wide Writing is not implemented. Please check, if necessary.';
        C_KVS_MultipleRatesFoundErr: Label 'With Filter %1 multiple Addition Rates have been found.';
        C_KVS_Space: Label ' ';
        C_KVS_TypeAllErr: Label '%1 %2 must not be used, else no addition can be found (Missing Gen. Product Posting Group).';
        C_KVS_UnsupportedFieldNotSupportedErr: Label '%1 must not be used, this is not usable with the addition calculations.';

    local procedure GetAdditionSetup()
    begin
        if HasGotAdditionSetup then
            exit;
        AdditionSetup.Get();
        HasGotAdditionSetup := true;
    end;

    local procedure GetGLSetup()
    begin
        if HasGotGLSetup then
            exit;
        GLSetup.Get();
        HasGotGLSetup := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Product Posting Group", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteAdditionRatesAfterDeleteGenProductGrp(var Rec: Record "Gen. Product Posting Group"; RunTrigger: Boolean)
    var
        AdditionRateLoc: Record "HISAddition Rate";
    begin
        if Rec.IsTemporary then
            exit;

        if not RunTrigger then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);

        AdditionRateLoc.Reset();
        AdditionRateLoc.SetRange("Gen. Product Posting Group", Rec.Code);
        AdditionRateLoc.DeleteAll(true);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Responsibility Center", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteAdditionRatesAfterDeleteResponsibilityCenter(var Rec: Record "Responsibility Center"; RunTrigger: Boolean)
    var
        AdditionRateLoc: Record "HISAddition Rate";
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);

        AdditionRateLoc.Reset();
        AdditionRateLoc.SetRange("Responsibility Center", Rec.Code);
        AdditionRateLoc.DeleteAll(true);
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterValidateEvent, "KVSPSAResponsibility Center", false, false)]
    local procedure UpdateAdditionRatesAfterValidateResponsibilityCenterInJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        AdditionRate2Loc: Record "HISAddition Rate";
        AdditionRateLoc: Record "HISAddition Rate";
    begin
        AdditionRateLoc.Reset();
        AdditionRateLoc.SetRange("Job No.", Rec."No.");
        if AdditionRateLoc.IsEmpty then
            exit;
        if AdditionRateLoc.FindSet(true) then
            repeat
                if not AdditionRate2Loc.Get(
                  Rec."KVSPSAResponsibility Center", AdditionRateLoc."Job No.", AdditionRateLoc."Addition Code", AdditionRateLoc."Gen. Product Posting Group", AdditionRateLoc."Starting Date")
                then begin
                    AdditionRate2Loc := AdditionRateLoc;
                    AdditionRate2Loc."Responsibility Center" := Rec."KVSPSAResponsibility Center";
                    AdditionRate2Loc.UpdateDefaultRate();
                    AdditionRate2Loc.Insert();
                    AdditionRateLoc.Delete(false);
                end;
            until AdditionRateLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", OnAfterInsertEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeInsertJobLedgerEntry(var Rec: Record "Job Ledger Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);
        CalculateAdditionsInJobLedgerEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyJobLedgerEntry(var Rec: Record "Job Ledger Entry"; var xRec: Record "Job Ledger Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);
        CalculateAdditionsInJobLedgerEntry(Rec);
    end;

    local procedure CalculateAdditionsInJobLedgerEntry(var JobLedgerEntryVar: Record "Job Ledger Entry")
    var
        Item: Record Item;
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        if (JobLedgerEntryVar.Type = Enum::"Job Journal Line Type"::Item) and
            (JobLedgerEntryVar."No." <> '')
        then
            Item.Get(JobLedgerEntryVar."No.");

        JobLedgerEntryVar.GetAdditionEntry(JobLedgerEntryAdd);

        CalculateFields(
          JobLedgerEntryVar."Job No.", JobLedgerEntryVar."Gen. Prod. Posting Group", JobLedgerEntryVar."Posting Date", JobLedgerEntryVar."Total Cost (LCY)", Item."Indirect Cost %",
          JobLedgerEntryAdd."Overhead Level 1 (LCY)", JobLedgerEntryAdd."Overhead Level 2 (LCY)", JobLedgerEntryAdd."HISTotalCostwithOverhead (LCY)",
          JobLedgerEntryAdd."HISSales Overhead (LCY)", JobLedgerEntryAdd."HISAdministrationOverhead(LCY)", JobLedgerEntryAdd."HISRisk Overhead (LCY)", JobLedgerEntryAdd."HISInterest Overhead (LCY)");

        JobLedgerEntryAdd.modify(false);
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, OnBeforeInsertEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeInsertPSAJobPSPLine(var Rec: Record KVSPSAJobPSPLine; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);
        CalculateAdditionsInPSAJobPSPLine(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);
        CalculateAdditionsInPSAJobPSPLine(Rec);
        JobStatusBudgetModifCheck.CheckUserPermissionBeforeModificationPSPLine(Rec, xRec, RunTrigger);
    end;

    local procedure CalculateAdditionsInPSAJobPSPLine(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine)
    var
        ExtPSAJobPSPLineLoc: Codeunit HISExtPSAJobPSPLine;
    begin
        CalculateFields(
          PSAJobPSPLineVar."Job No.", ExtPSAJobPSPLineLoc.GetGenProductPostingGrp(PSAJobPSPLineVar), PSAJobPSPLineVar."Starting Date", PSAJobPSPLineVar."Total Cost (LCY)", 0,
          PSAJobPSPLineVar."HISPSP Overhead Level 1 (LCY)", PSAJobPSPLineVar."HISPSP Overhead Level 2 (LCY)", PSAJobPSPLineVar."HISPSPTotalCost with Oh (LCY)",
          PSAJobPSPLineVar."HISPSP Sales Overhead (LCY)", PSAJobPSPLineVar."HISPSPAdministration Oh. (LCY)", PSAJobPSPLineVar."HISPSP Risk Overhead (LCY)", PSAJobPSPLineVar."HISPSP Interest Overhead (LCY)");
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);
        CalculateAdditionsInPSAJobBudgetLine(Rec);
        JobStatusBudgetModifCheck.CheckUserPermissionBeforeModificationBudgetLine(Rec, xRec, RunTrigger);
    end;

    local procedure CalculateAdditionsInPSAJobBudgetLine(var PSAJobBudgetLineVar: Record "KVSPSA Job Budget Line")
    var
        ItemLoc: Record Item;
        ExtPSAJobBudgetLineLoc: Codeunit "HISExt. PSA Job Budget Line";
        UnitCostLCYLoc: Decimal;
    begin
        if (PSAJobBudgetLineVar.Type = PSAJobBudgetLineVar.Type::Item) and
           (PSAJobBudgetLineVar."No." <> '')
        then
            ItemLoc.Get(PSAJobBudgetLineVar."No.");
        UnitCostLCYLoc := CalculateUnitCostFromDirectCostWithAddition(PSAJobBudgetLineVar."Direct Unit Cost (LCY)", ItemLoc."Indirect Cost %", PSAJobBudgetLineVar."Job No.", ExtPSAJobBudgetLineLoc.GetGenProdPostingGrp(PSAJobBudgetLineVar), PSAJobBudgetLineVar."Starting Date");
        if PSAJobBudgetLineVar."Unit Cost (LCY)" <> UnitCostLCYLoc then
            PSAJobBudgetLineVar.Validate("Unit Cost (LCY)", UnitCostLCYLoc);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", OnBeforeInsertEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeInsertPSAJobBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);

        CalculateAdditionsInPSAJobBudgetEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);
        CalculateAdditionsInPSAJobBudgetEntry(Rec);
        JobStatusBudgetModifCheck.CheckUserPermissionBeforeModificationBudgetEntry(Rec, xRec, RunTrigger);
    end;

    local procedure CalculateAdditionsInPSAJobBudgetEntry(var PSAJobBudgetEntryVar: Record "KVSPSA Job Budget Entry")
    var
        ItemLoc: Record Item;
        PSAJobBudgetLineLoc: Record "KVSPSA Job Budget Line";
        ExtPSAJobBudgetLineLoc: Codeunit "HISExt. PSA Job Budget Line";
    begin
        PSAJobBudgetLineLoc.Get(PSAJobBudgetEntryVar."Job No.", PSAJobBudgetEntryVar."Job Budget Name", PSAJobBudgetEntryVar."Version No.", PSAJobBudgetEntryVar."PSP Line No.", PSAJobBudgetEntryVar."Line No.");
        if (PSAJobBudgetLineLoc.Type = PSAJobBudgetLineLoc.Type::Item) and
            (PSAJobBudgetLineLoc."No." <> '')
        then
            ItemLoc.Get(PSAJobBudgetLineLoc."No.");
        CalculateFields(
          PSAJobBudgetEntryVar."Job No.", ExtPSAJobBudgetLineLoc.GetGenProdPostingGrp(PSAJobBudgetLineLoc), PSAJobBudgetEntryVar.Date, PSAJobBudgetEntryVar."Total Cost (LCY)", ItemLoc."Indirect Cost %",
          PSAJobBudgetEntryVar."HISOverhead Level 1 (LCY)", PSAJobBudgetEntryVar."HISOverhead Level 2 (LCY)", PSAJobBudgetEntryVar."HISTotalCostwithOverhead (LCY)",
          PSAJobBudgetEntryVar."HISSales Overhead (LCY)", PSAJobBudgetEntryVar."HISAdministrationOverhead(LCY)", PSAJobBudgetEntryVar."HISRisk Overhead (LCY)", PSAJobBudgetEntryVar."HISInterest Overhead (LCY)");
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", OnAfterModifyEvent, '', false, false)]
    local procedure CalculateAdditionsInBudgetEntryAfterModifyBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line"; RunTrigger: Boolean)
    var
        PSAJobBudgetEntryLoc: Record "KVSPSA Job Budget Entry";
    begin
        PSAJobBudgetEntryLoc.Reset();
        PSAJobBudgetEntryLoc.SetRange("Job No.", Rec."Job No.");
        PSAJobBudgetEntryLoc.SetRange("Job Budget Name", Rec."Job Budget Name");
        PSAJobBudgetEntryLoc.SetRange("Version No.", Rec."Version No.");
        PSAJobBudgetEntryLoc.SetRange("PSP Line No.", Rec."PSP Line No.");
        PSAJobBudgetEntryLoc.SetRange("Line No.", Rec."Line No.");
        if PSAJobBudgetEntryLoc.FindSet(false) then
            repeat
                CalculateAdditionsInPSAJobBudgetEntry(PSAJobBudgetEntryLoc);
                PSAJobBudgetEntryLoc.Modify(false);
            until PSAJobBudgetEntryLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"HISJob Forecast Detail Line", OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyForecastDetailLine(var Rec: Record "HISJob Forecast Detail Line"; var xRec: Record "HISJob Forecast Detail Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);
        CalculateAdditionsInForecastDetailLine(Rec);
    end;

    local procedure CalculateAdditionsInForecastDetailLine(var JobForecastDetailLineVar: Record "HISJob Forecast Detail Line")
    var
        ItemLoc: Record Item;
    begin
        if (JobForecastDetailLineVar.Type = JobForecastDetailLineVar.Type::Item) and
           (JobForecastDetailLineVar."No." <> '')
        then
            ItemLoc.Get(JobForecastDetailLineVar."No.");
        CalculateFields(
          JobForecastDetailLineVar."Job No.", JobForecastDetailLineVar.GetGenProdPostingGrp(), JobForecastDetailLineVar."Starting Date", JobForecastDetailLineVar."Total EAC", ItemLoc."Indirect Cost %",
          JobForecastDetailLineVar."FC Overhead Level 1 (LCY)", JobForecastDetailLineVar."HISFC Overhead Level 2 (LCY)", JobForecastDetailLineVar."FC Total Cost with Oh. (LCY)",
          JobForecastDetailLineVar."FC Sales Overhead (LCY)", JobForecastDetailLineVar."FC Administration Oh. (LCY)", JobForecastDetailLineVar."FC Risk Overhead (LCY)", JobForecastDetailLineVar."FC Interest Overhead (LCY)");
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Account Entry", OnBeforeInsertEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeInsertPSAJobAccountEntry(var Rec: Record "KVSPSA Job Account Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);
        CalculateAdditionsInPSAJobAccountEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Account Entry", OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobAccountEntry(var Rec: Record "KVSPSA Job Account Entry"; var xRec: Record "KVSPSA Job Account Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);
        CalculateAdditionsInPSAJobAccountEntry(Rec);
    end;

    local procedure CalculateAdditionsInPSAJobAccountEntry(var PSAJobAccountEntryVar: Record "KVSPSA Job Account Entry")
    var
        ItemLoc: Record Item;
        ExtPSAJobAccountEntryLoc: Codeunit "HISExt. PSA Job Account Entry";
    begin
        if (PSAJobAccountEntryVar.Type = PSAJobAccountEntryVar.Type::Item) and
           (PSAJobAccountEntryVar."No." <> '')
        then
            ItemLoc.Get(PSAJobAccountEntryVar."No.");

        CalculateFields(
          PSAJobAccountEntryVar."Job No.", ExtPSAJobAccountEntryLoc.GetGenProdPostingGrp(PSAJobAccountEntryVar), PSAJobAccountEntryVar.Date, PSAJobAccountEntryVar."Total Cost (LCY)", ItemLoc."Indirect Cost %",
          PSAJobAccountEntryVar."HISOverhead Level 1 (LCY)", PSAJobAccountEntryVar."HISOverhead Level 2 (LCY)", PSAJobAccountEntryVar."HISTotalCostwithOverhead (LCY)",
          PSAJobAccountEntryVar."HISSales Overhead (LCY)", PSAJobAccountEntryVar."HISAdministrationOverhead(LCY)", PSAJobAccountEntryVar."HISRisk Overhead (LCY)", PSAJobAccountEntryVar."HISInterest Overhead (LCY)");
    end;
    // ToDo : Forecast
#pragma warning disable AL0432
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeInsertEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeInsertJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);
        CalculateAdditionsInJobForecastLine(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(C_KVS_CompanyNotHandledErr);
        CalculateAdditionsInJobForecastLine(Rec);
    end;

    local procedure CalculateAdditionsInJobForecastLine(var JobForecastLineVar: Record "KVSPSAJob Forecast Line")
    var
        ExtJobForecastLineLoc: Codeunit "HISExt. Job Forecast Line";
    begin
        CalculateFields(
          JobForecastLineVar."Job No.", ExtJobForecastLineLoc.GetGenProductPostingGrp(JobForecastLineVar), JobForecastLineVar."Starting Date", JobForecastLineVar."Total EAC", 0,
          JobForecastLineVar."HISFC Overhead Level 1 (LCY)", JobForecastLineVar."HISFC Overhead Level 2 (LCY)", JobForecastLineVar."HISFCTotalCostwithOh(LCY)",
          JobForecastLineVar."HISFC Sales Overhead (LCY)", JobForecastLineVar."HISFC Administration Oh. (LCY)", JobForecastLineVar."HISFC Risk Overhead (LCY)", JobForecastLineVar."HISFC Interest Overhead (LCY)");
    end;

    local procedure CalculateFields(JobNoPar: Code[20]; GenProductPostingGrpPar: Code[10]; DatePar: Date; BaseValuePar: Decimal; IndirectCostPar: Decimal; var OverheadLevel1Var: Decimal; var OverheadLevel2Var: Decimal; var TotalCostInlOverheadVar: Decimal; var SalesOHVar: Decimal; var AdmOHVar: Decimal; var RiskOHVar: Decimal; var InterestOHVar: Decimal)
    begin
        if GenProductPostingGrpPar = '' then
            exit;
        GetGLSetup();
        GetAdditionSetup();

        if AdditionSetup."Ovrhd Level 1 Not in Unit Cost" then begin
            OverheadLevel1Var := BaseValuePar * ((IndirectCostPar + GetAdditionLevel1(JobNoPar, GenProductPostingGrpPar, DatePar, true)) / 100);
            OverheadLevel1Var := RoundAddition(OverheadLevel1Var);

            HandleSalesOverhead(JobNoPar, GenProductPostingGrpPar, DatePar, BaseValuePar + OverheadLevel1Var, SalesOHVar);
            HandleAdministrationOverhead(JobNoPar, GenProductPostingGrpPar, DatePar, BaseValuePar + OverheadLevel1Var, AdmOHVar);
            HandleRiskOverhead(JobNoPar, GenProductPostingGrpPar, DatePar, BaseValuePar + OverheadLevel1Var, RiskOHVar);
            HandleInterestOverhead(JobNoPar, GenProductPostingGrpPar, DatePar, BaseValuePar + OverheadLevel1Var, InterestOHVar);
            OverheadLevel2Var := SalesOHVar + AdmOHVar + RiskOHVar + InterestOHVar;
            TotalCostInlOverheadVar := OverheadLevel2Var + BaseValuePar + OverheadLevel1Var;
        end else begin
            OverheadLevel1Var := BaseValuePar - (BaseValuePar / (1 + (IndirectCostPar + GetAdditionLevel1(JobNoPar, GenProductPostingGrpPar, DatePar, false)) / 100));
            OverheadLevel1Var := RoundAddition(OverheadLevel1Var);

            HandleSalesOverhead(JobNoPar, GenProductPostingGrpPar, DatePar, BaseValuePar, SalesOHVar);
            HandleAdministrationOverhead(JobNoPar, GenProductPostingGrpPar, DatePar, BaseValuePar, AdmOHVar);
            HandleRiskOverhead(JobNoPar, GenProductPostingGrpPar, DatePar, BaseValuePar, RiskOHVar);
            HandleInterestOverhead(JobNoPar, GenProductPostingGrpPar, DatePar, BaseValuePar, InterestOHVar);
            OverheadLevel2Var := SalesOHVar + AdmOHVar + RiskOHVar + InterestOHVar;
            TotalCostInlOverheadVar := OverheadLevel2Var + BaseValuePar;
        end;
    end;

    local procedure RoundAddition(BaseValue: Decimal): Decimal
    begin
        exit(Round(BaseValue, GLSetup."Amount Rounding Precision"));
    end;

    local procedure FindAdditionRate(JobNoPar: Code[20]; AdditionCodePar: Code[10]; GenProdGrpPar: Code[10]; PostingDatePar: Date): Decimal
    var
        AdditionRateLoc: Record "HISAddition Rate";
        FoundLoc: Boolean;
        QtyLoc: Integer;
    begin
        if AdditionCodePar = '' then
            exit(0);

        GetRespFromJob(JobNoPar);

        AdditionRateLoc.Reset();
        AdditionRateLoc.SetRange("Addition Code", AdditionCodePar);
        AdditionRateLoc.SetRange("Gen. Product Posting Group", GenProdGrpPar);
        AdditionRateLoc.SetFilter("Starting Date", '..%1', PostingDatePar);
        AdditionRateLoc.SetFilter("Ending Date", '%1..|%2', PostingDatePar, 0D);
        if JobNoPar <> '' then begin
            AdditionRateLoc.SetRange("Job No.", JobNoPar);
            FoundLoc := not AdditionRateLoc.IsEmpty;
        end;
        if not FoundLoc then begin
            AdditionRateLoc.SetRange("Job No.", '');
            if ResponsibilityCenterCode <> '' then begin
                AdditionRateLoc.SetRange("Responsibility Center", ResponsibilityCenterCode);
                FoundLoc := not AdditionRateLoc.IsEmpty;
            end;
            if not FoundLoc then
                AdditionRateLoc.SetRange("Responsibility Center", '');
        end;
        QtyLoc := AdditionRateLoc.Count;
        if QtyLoc = 0 then
            exit(0);
        if QtyLoc > 1 then
            Error(C_KVS_MultipleRatesFoundErr, AdditionRateLoc.GetFilters);
        AdditionRateLoc.FindFirst();
        exit(AdditionRateLoc."Addition %");
    end;

    local procedure HandleSalesOverhead(JobNoPar: Code[20]; GenProdPostingGrpPar: Code[10]; PostingDatePar: Date; BaseAmtPar: Decimal; var TargetAmtVar: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNoPar, AdditionSetup."HISSales Overhead Addition", GenProdPostingGrpPar, PostingDatePar);
        TargetAmtVar := RoundAddition(BaseAmtPar * RateLoc / 100);
    end;

    local procedure HandleAdministrationOverhead(JobNoPar: Code[20]; GenProdPostingGrpPar: Code[10]; PostingDatePar: Date; BaseAmtPar: Decimal; var TargetAmtVar: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNoPar, AdditionSetup."Administr. Overhead Addition", GenProdPostingGrpPar, PostingDatePar);
        TargetAmtVar := RoundAddition(BaseAmtPar * RateLoc / 100);
    end;

    local procedure HandleRiskOverhead(JobNoPar: Code[20]; GenProdPostingGrpPar: Code[10]; PostingDatePar: Date; BaseAmtPar: Decimal; var TargetAmtVar: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNoPar, AdditionSetup."Risk Overhead Addition", GenProdPostingGrpPar, PostingDatePar);
        TargetAmtVar := RoundAddition(BaseAmtPar * RateLoc / 100);
    end;

    local procedure HandleInterestOverhead(JobNoPar: Code[20]; GenProdPostingGrpPar: Code[10]; PostingDatePar: Date; BaseAmtPar: Decimal; var TargetAmtVar: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNoPar, AdditionSetup."Interest Overhead Addition", GenProdPostingGrpPar, PostingDatePar);
        TargetAmtVar := RoundAddition(BaseAmtPar * RateLoc / 100);
    end;

    [EventSubscriber(ObjectType::Table, Database::Resource, OnBeforeValidateEvent, "Indirect Cost %", false, false)]
    local procedure GetActualIndirectCostBeforeValidateIndirectCostForRessource(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        Rec.TestField("Gen. Prod. Posting Group");
        Rec."Indirect Cost %" := GetAdditionLevel1('', Rec."Gen. Prod. Posting Group", WorkDate(), false);
    end;

    [EventSubscriber(ObjectType::Table, Database::Resource, OnAfterValidateEvent, "Gen. Prod. Posting Group", false, false)]
    local procedure GetActualIndirectCostAfterValidateGenProdPostingGrpForRessource(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        Rec.TestField("Gen. Prod. Posting Group");
        Rec.Validate("Indirect Cost %");
    end;

    internal procedure GetAdditionLevel1(JobNoPar: Code[20]; GenProdPostingGroupPar: Code[10]; DatePar: Date; InternalCallPar: Boolean) AddRetValue: Decimal
    var
        AdditionLoc: Record HISAddition;
    begin
        if not InternalCallPar then begin
            GetAdditionSetup();
            if AdditionSetup."Ovrhd Level 1 Not in Unit Cost" then
                exit(0);
        end;
        AdditionLoc.Reset();
        AdditionLoc.SetRange(Level, AdditionLoc.Level::"Level 1");
        if not AdditionLoc.FindSet(false) then
            exit(0);

        repeat
            AddRetValue := AddRetValue + FindAdditionRate(JobNoPar, AdditionLoc.Code, GenProdPostingGroupPar, DatePar);
        until AdditionLoc.Next() = 0;
        exit(AddRetValue);
    end;

    internal procedure GetAdditionLevel2(JobNoPar: Code[20]; GenProdPostingGroupPar: Code[10]; DatePar: Date) AddRetValue: Decimal
    var
        AdditionLoc: Record HISAddition;
    begin
        AdditionLoc.Reset();
        AdditionLoc.SetRange(Level, AdditionLoc.Level::"Level 2");
        if not AdditionLoc.FindSet(false) then
            exit(0);

        repeat
            AddRetValue := AddRetValue + FindAdditionRate(JobNoPar, AdditionLoc.Code, GenProdPostingGroupPar, DatePar);
        until AdditionLoc.Next() = 0;
        exit(AddRetValue);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Resource Cost", OnBeforeValidateEvent, "KVSPSAIndirect Cost %", false, false)]
    local procedure GetActualIndirectCostBeforeValidateIndirectCostForRessourceCost(var Rec: Record "Resource Cost"; var xRec: Record "Resource Cost"; CurrFieldNo: Integer)
    var
        ResourceLoc: Record Resource;
        ResourceGroupLoc: Record "Resource Group";
        GenProductPostingGrpLoc: Code[10];
    begin
        case Rec.Type of
            Rec.Type::All:

                Error(C_KVS_TypeAllErr, Rec.FieldCaption(Type), Rec.Type);
            Rec.Type::"Group(Resource)":
                begin
                    Rec.TestField(Code);
                    ResourceGroupLoc.Get(Rec.Code);
                    GenProductPostingGrpLoc := ResourceGroupLoc.KVSPSAGenProductPostingGroup;
                end;
            Rec.Type::Resource:
                begin
                    Rec.TestField(Code);
                    ResourceLoc.Get(Rec.Code);
                    GenProductPostingGrpLoc := ResourceLoc."Gen. Prod. Posting Group";
                end;
        end;

        Rec."KVSPSAIndirect Cost %" := GetAdditionLevel1('', GenProductPostingGrpLoc, Rec."KVSPSAStarting Date", false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Resource Cost", OnAfterValidateEvent, Code, false, false)]
    local procedure ValidateIndirectCostAfterValidateCodeForRessourceCost(var Rec: Record "Resource Cost"; var xRec: Record "Resource Cost"; CurrFieldNo: Integer)
    begin
        if Rec."Direct Unit Cost" <> 0 then
            Rec.Validate("KVSPSAIndirect Cost %");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Resource Cost", OnAfterValidateEvent, "KVSPSAStarting Date", false, false)]
    local procedure ValidateIndirectCostAfterValidateStartingDateForRessourceCost(var Rec: Record "Resource Cost"; var xRec: Record "Resource Cost"; CurrFieldNo: Integer)
    begin
        if Rec."Direct Unit Cost" <> 0 then
            Rec.Validate("KVSPSAIndirect Cost %");
    end;

    [EventSubscriber(ObjectType::Table, Database::"Resource Cost", OnAfterValidateEvent, Type, false, false)]
    local procedure ValidateIndirectCostAfterValidateTypeForRessourceCost(var Rec: Record "Resource Cost"; var xRec: Record "Resource Cost"; CurrFieldNo: Integer)
    begin
        if Rec."Direct Unit Cost" <> 0 then
            Rec.Validate("KVSPSAIndirect Cost %");
    end;
# pragma warning restore AL0432
    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeValidateEvent, "Costing Method", false, false)]
    local procedure ForbidCostingMethodStandardInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    begin
        if Rec."Costing Method" = Rec."Costing Method"::Standard then
            Error(C_KVS_UnsupportedFieldNotSupportedErr, Rec.FieldCaption("Costing Method") + C_KVS_Space + Format(Rec."Costing Method"));
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeValidateEvent, "Indirect Cost %", false, false)]
    local procedure ForbidIndirectCostsInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        GenProductPostingGroupLoc: Record "Gen. Product Posting Group";
    begin
        if Rec."Indirect Cost %" <> 0 then begin
            Rec.TestField("Gen. Prod. Posting Group");
            GenProductPostingGroupLoc.Get(Rec."Gen. Prod. Posting Group");
            GenProductPostingGroupLoc.TestField("HISUse Indirect Cost %", true);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeValidateEvent, "Overhead Rate", false, false)]
    local procedure ForbidOverheadRateInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    begin
        if Rec."Overhead Rate" <> 0 then
            Error(C_KVS_UnsupportedFieldNotSupportedErr, Rec.FieldCaption("Overhead Rate"));
    end;

    internal procedure CalculateUnitCostFromDirectCostWithAddition(DirectUnitCostPar: Decimal; IndirectCostPar: Decimal; JobNoPar: Code[20]; GenProdPostingGroupPar: Code[10]; DatePar: Date) UnitCostRetValue: Decimal
    begin
        GetGLSetup();

        GetAdditionSetup();
        if AdditionSetup."Ovrhd Level 1 Not in Unit Cost" then begin
            UnitCostRetValue := DirectUnitCostPar;
            exit;
        end;

        UnitCostRetValue := DirectUnitCostPar * (1 + (GetAdditionLevel1(JobNoPar, GenProdPostingGroupPar, DatePar, false) + IndirectCostPar) / 100);
        UnitCostRetValue := Round(UnitCostRetValue, GLSetup."Unit-Amount Rounding Precision");
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteJobAdditionRatesAfterDeleteJob(var Rec: Record Job; RunTrigger: Boolean)
    var
        AdditionRateLoc: Record "HISAddition Rate";
    begin
        if Rec.IsTemporary or
           (Rec."No." = '')
        then
            exit;

        AdditionRateLoc.Reset();
        AdditionRateLoc.SetRange("Job No.", Rec."No.");
        if not AdditionRateLoc.IsEmpty then
            AdditionRateLoc.DeleteAll(false);
    end;

    internal procedure InsertJobSpecificRates(JobNoPar: Code[20])
    var
        AdditionRateLoc: Record "HISAddition Rate";
        JobAdditionRateLoc: Record "HISAddition Rate";
        JobLoc: Record Job;
    begin
        if JobNoPar = '' then
            exit;

        JobLoc.Get(JobNoPar);

        AdditionRateLoc.Reset();
        AdditionRateLoc.SetRange("Job No.", '');
        AdditionRateLoc.SetFilter("Ending Date", '%1..|%2', JobLoc."Starting Date", 0D);
        if JobLoc."KVSPSAResponsibility Center" <> '' then begin
            AdditionRateLoc.SetRange("Responsibility Center", JobLoc."KVSPSAResponsibility Center");
            if AdditionRateLoc.IsEmpty then
                AdditionRateLoc.SetRange("Responsibility Center", '');
        end else
            AdditionRateLoc.SetRange("Responsibility Center", '');
        if AdditionRateLoc.FindSet(false) then
            repeat
                if not JobAdditionRateLoc.Get(JobLoc."KVSPSAResponsibility Center", JobNoPar, AdditionRateLoc."Addition Code", AdditionRateLoc."Gen. Product Posting Group", AdditionRateLoc."Starting Date") then begin
                    JobAdditionRateLoc := AdditionRateLoc;
                    JobAdditionRateLoc."Responsibility Center" := JobLoc."KVSPSAResponsibility Center";
                    JobAdditionRateLoc."Job No." := JobNoPar;
                    JobAdditionRateLoc."Default Addition %" := JobAdditionRateLoc."Addition %";
                    JobAdditionRateLoc.Insert(true);
                end;
            until AdditionRateLoc.Next() = 0;
        // Wenn Zuständigkeitseinheitenspezifisch nur ein Teil der Zuschläge vorgeschlagen sind, dann fehlen diese bei der Einrichtung
        if JobLoc."KVSPSAResponsibility Center" <> '' then begin
            AdditionRateLoc.SetRange("Responsibility Center", '');
            if AdditionRateLoc.FindSet(false) then
                repeat
                    if not JobAdditionRateLoc.Get(JobLoc."KVSPSAResponsibility Center", JobNoPar, AdditionRateLoc."Addition Code", AdditionRateLoc."Gen. Product Posting Group", AdditionRateLoc."Starting Date") then begin
                        JobAdditionRateLoc := AdditionRateLoc;
                        JobAdditionRateLoc."Responsibility Center" := JobLoc."KVSPSAResponsibility Center";
                        JobAdditionRateLoc."Job No." := JobNoPar;
                        JobAdditionRateLoc."Default Addition %" := JobAdditionRateLoc."Addition %";
                        JobAdditionRateLoc.Insert(true);
                    end;
                until AdditionRateLoc.Next() = 0;
        end;
    end;

    local procedure GetRespFromJob(JobNoPar: Code[20])
    var
        JobLoc: Record Job;
    begin
        if LastJobNo = JobNoPar then
            exit;
        if JobNoPar = '' then begin
            ResponsibilityCenterCode := '';
            exit;
        end;

        JobLoc.Get(JobNoPar);
        ResponsibilityCenterCode := JobLoc."KVSPSAResponsibility Center";
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Product Posting Group", OnBeforeRenameEvent, '', false, false)]
    local procedure UpdateAdditionRatesBeforeRenameGenProductPostingGrp(var Rec: Record "Gen. Product Posting Group"; var xRec: Record "Gen. Product Posting Group"; RunTrigger: Boolean)
    var
        AdditionRate2Loc: Record "HISAddition Rate";
        AdditionRateLoc: Record "HISAddition Rate";
    begin
        AdditionRateLoc.SetRange("Gen. Product Posting Group", xRec.Code);
        if AdditionRateLoc.FindSet(true) then
            repeat
                AdditionRate2Loc := AdditionRateLoc;
                AdditionRate2Loc."Gen. Product Posting Group" := Rec.Code;
                AdditionRate2Loc.Insert(false);
                AdditionRateLoc.Delete(false);
            until AdditionRateLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Responsibility Center", OnBeforeRenameEvent, '', false, false)]
    local procedure UpdateAdditionRatesBeforeRenameResponsibilityCenter(var Rec: Record "Responsibility Center"; var xRec: Record "Responsibility Center"; RunTrigger: Boolean)
    var
        AdditionRate2Loc: Record "HISAddition Rate";
        AdditionRateLoc: Record "HISAddition Rate";
    begin
        AdditionRateLoc.SetRange("Responsibility Center", xRec.Code);
        if AdditionRateLoc.FindSet(true) then
            repeat
                AdditionRate2Loc := AdditionRateLoc;
                AdditionRate2Loc."Responsibility Center" := Rec.Code;
                AdditionRate2Loc.Insert(false);
                AdditionRateLoc.Delete(false);
            until AdditionRateLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnBeforeRenameEvent, '', false, false)]
    local procedure UpdateAdditionRatesBeforeRenameJob(var Rec: Record Job; var xRec: Record Job; RunTrigger: Boolean)
    var
        AdditionRate2Loc: Record "HISAddition Rate";
        AdditionRateLoc: Record "HISAddition Rate";
    begin
        AdditionRateLoc.SetRange("Job No.", xRec."No.");
        if AdditionRateLoc.FindSet(true) then
            repeat
                AdditionRate2Loc := AdditionRateLoc;
                AdditionRate2Loc."Job No." := Rec."No.";
                AdditionRate2Loc.Insert(false);
                AdditionRateLoc.Delete(false);
            until AdditionRateLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeCheckLineTypeOnIndirectCostPercentUpdate, '', false, false)]
    local procedure SkipOnBeforeCheckLineTypeOnIndirectCostPercentUpdateForSeveralLineTypes(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        if PurchaseLine.Type <> PurchaseLine.Type::"Charge (Item)" then
            IsHandled := true;
    end;
}
