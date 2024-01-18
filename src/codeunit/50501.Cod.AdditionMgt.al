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

    Permissions = TableData "PSA Job Budget Entry" = rm;

    trigger OnRun()
    begin
    end;

    var
        C_KVS_CompanyNotHandledErr: Label 'Company wide Writing is not implemented. Please check, if necessary.';
        AdditionSetup: Record "Addition Setup";
        C_KVS_MultipleRatesFoundErr: Label 'With Filter %1 multiple Addition Rates have been found.';
        C_KVS_TypeAllErr: Label '%1 %2 must not be used, else no addition can be found (Missing Gen. Product Posting Group).';
        C_KVS_UnsupportedFieldNotSupportedErr: Label '%1 must not be used, this is not usable with the addition calculations.';
        GLSetup: Record "General Ledger Setup";
        JobStatusBudgetModifCheck: Codeunit "Job Status/Budget Modif. Check";
        HasGotAdditionSetup: Boolean;
        HasGotGLSetup: Boolean;
        C_KVS_Space: Label ' ';
        LastJobNo: Code[20];
        ResponsibilityCenterCode: Code[10];

    local procedure GetAdditionSetup()
    begin
        if HasGotAdditionSetup then begin
            exit;
        end;
        AdditionSetup.Get;
        HasGotAdditionSetup := true;
    end;

    local procedure GetGLSetup()
    begin
        if HasGotGLSetup then begin
            exit;
        end;
        GLSetup.Get;
        HasGotGLSetup := true;
    end;

    [EventSubscriber(ObjectType::Table, 251, 'OnAfterDeleteEvent', '', false, false)]
    local procedure DeleteAdditionRatesAfterDeleteGenProductGrp(var Rec: Record "Gen. Product Posting Group"; RunTrigger: Boolean)
    var
        AdditionRateLoc: Record "Addition Rate";
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if not RunTrigger then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;


        AdditionRateLoc.Reset;
        AdditionRateLoc.SetRange("Gen. Product Posting Group", Rec.Code);
        AdditionRateLoc.DeleteAll(true);
    end;

    [EventSubscriber(ObjectType::Table, 5714, 'OnAfterDeleteEvent', '', false, false)]
    local procedure DeleteAdditionRatesAfterDeleteResponsibilityCenter(var Rec: Record "Responsibility Center"; RunTrigger: Boolean)
    var
        AdditionRateLoc: Record "Addition Rate";
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;

        AdditionRateLoc.Reset;
        AdditionRateLoc.SetRange("Responsibility Center", Rec.Code);
        AdditionRateLoc.DeleteAll(true);
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnAfterValidateEvent', 'Responsibility Center', false, false)]
    local procedure UpdateAdditionRatesAfterValidateResponsibilityCenterInJob(var Rec: Record Job; var xRec: Record Job; CurrFieldNo: Integer)
    var
        AdditionRateLoc: Record "Addition Rate";
        AdditionRate2Loc: Record "Addition Rate";
    begin
        AdditionRateLoc.Reset;
        AdditionRateLoc.SetRange("Job No.", Rec."No.");
        if AdditionRateLoc.IsEmpty then begin
            exit;
        end;
        if AdditionRateLoc.FindSet(true, true) then begin
            repeat
                if not AdditionRate2Loc.Get(
                  Rec."Responsibility Center", AdditionRateLoc."Job No.", AdditionRateLoc."Addition Code", AdditionRateLoc."Gen. Product Posting Group", AdditionRateLoc."Starting Date")
                then begin
                    AdditionRate2Loc := AdditionRateLoc;
                    AdditionRate2Loc."Responsibility Center" := Rec."Responsibility Center";
                    AdditionRate2Loc.UpdateDefaultRate;
                    AdditionRate2Loc.Insert;
                    AdditionRateLoc.Delete(false);
                end;
            until AdditionRateLoc.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 169, 'OnBeforeInsertEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeInsertJobLedgerEntry(var Rec: Record "Job Ledger Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;
        CalculateAdditionsInJobLedgerEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 169, 'OnBeforeModifyEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeModifyJobLedgerEntry(var Rec: Record "Job Ledger Entry"; var xRec: Record "Job Ledger Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;
        CalculateAdditionsInJobLedgerEntry(Rec);
    end;

    local procedure CalculateAdditionsInJobLedgerEntry(var JobLedgerEntryVar: Record "Job Ledger Entry")
    var
        ItemLoc: Record Item;
    begin
        if (JobLedgerEntryVar.Type = JobLedgerEntryVar.Type::Item) and
            (JobLedgerEntryVar."No." <> '')
        then begin
            ItemLoc.Get(JobLedgerEntryVar."No.");
        end;
        CalculateFields(
          JobLedgerEntryVar."Job No.", JobLedgerEntryVar."Gen. Prod. Posting Group", JobLedgerEntryVar."Posting Date", JobLedgerEntryVar."Total Cost (LCY)", ItemLoc."Indirect Cost %",
          JobLedgerEntryVar."Overhead Level 1 (LCY)", JobLedgerEntryVar."Overhead Level 2 (LCY)", JobLedgerEntryVar."Total Cost with Overhead (LCY)",
          JobLedgerEntryVar."Sales Overhead (LCY)", JobLedgerEntryVar."Administration Overhead (LCY)", JobLedgerEntryVar."Risk Overhead (LCY)", JobLedgerEntryVar."Interest Overhead (LCY)");
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeInsertEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeInsertPSAJobPSPLine(var Rec: Record "PSA Job PSP Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;
        CalculateAdditionsInPSAJobPSPLine(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5026264, 'OnBeforeModifyEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobPSPLine(var Rec: Record "PSA Job PSP Line"; var xRec: Record "PSA Job PSP Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;
        CalculateAdditionsInPSAJobPSPLine(Rec);
        JobStatusBudgetModifCheck.CheckUserPermissionBeforeModificationPSPLine(Rec, xRec, RunTrigger);
    end;

    local procedure CalculateAdditionsInPSAJobPSPLine(var PSAJobPSPLineVar: Record "PSA Job PSP Line")
    var
        ExtPSAJobPSPLineLoc: Codeunit "Ext. PSA Job PSP Line";
    begin
        CalculateFields(
          PSAJobPSPLineVar."Job No.", ExtPSAJobPSPLineLoc.GetGenProductPostingGrp(PSAJobPSPLineVar), PSAJobPSPLineVar."Starting Date", PSAJobPSPLineVar."Total Cost (LCY)", 0,
          PSAJobPSPLineVar."PSP Overhead Level 1 (LCY)", PSAJobPSPLineVar."PSP Overhead Level 2 (LCY)", PSAJobPSPLineVar."PSP Total Cost with Oh. (LCY)",
          PSAJobPSPLineVar."PSP Sales Overhead (LCY)", PSAJobPSPLineVar."PSP Administration Oh. (LCY)", PSAJobPSPLineVar."PSP Risk Overhead (LCY)", PSAJobPSPLineVar."PSP Interest Overhead (LCY)");
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnBeforeModifyEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;
        CalculateAdditionsInPSAJobBudgetLine(Rec);
        JobStatusBudgetModifCheck.CheckUserPermissionBeforeModificationBudgetLine(Rec, xRec, RunTrigger);
    end;

    local procedure CalculateAdditionsInPSAJobBudgetLine(var PSAJobBudgetLineVar: Record "PSA Job Budget Line")
    var
        ItemLoc: Record Item;
        ExtPSAJobBudgetLineLoc: Codeunit "Ext. PSA Job Budget Line";
        UnitCostLCYLoc: Decimal;
    begin
        if (PSAJobBudgetLineVar.Type = PSAJobBudgetLineVar.Type::Item) and
           (PSAJobBudgetLineVar."No." <> '')
        then begin
            ItemLoc.Get(PSAJobBudgetLineVar."No.");
        end;
        UnitCostLCYLoc := CalculateUnitCostFromDirectCostWithAddition(PSAJobBudgetLineVar."Direct Unit Cost (LCY)", ItemLoc."Indirect Cost %", PSAJobBudgetLineVar."Job No.", ExtPSAJobBudgetLineLoc.GetGenProdPostingGrp(PSAJobBudgetLineVar), PSAJobBudgetLineVar."Starting Date");
        if PSAJobBudgetLineVar."Unit Cost (LCY)" <> UnitCostLCYLoc then begin
            PSAJobBudgetLineVar.Validate("Unit Cost (LCY)", UnitCostLCYLoc);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeInsertEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeInsertPSAJobBudgetEntry(var Rec: Record "PSA Job Budget Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;

        CalculateAdditionsInPSAJobBudgetEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5026262, 'OnBeforeModifyEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobBudgetEntry(var Rec: Record "PSA Job Budget Entry"; var xRec: Record "PSA Job Budget Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;
        CalculateAdditionsInPSAJobBudgetEntry(Rec);
        JobStatusBudgetModifCheck.CheckUserPermissionBeforeModificationBudgetEntry(Rec, xRec, RunTrigger);
    end;

    local procedure CalculateAdditionsInPSAJobBudgetEntry(var PSAJobBudgetEntryVar: Record "PSA Job Budget Entry")
    var
        PSAJobBudgetLineLoc: Record "PSA Job Budget Line";
        ExtPSAJobBudgetLineLoc: Codeunit "Ext. PSA Job Budget Line";
        ItemLoc: Record Item;
    begin
        PSAJobBudgetLineLoc.Get(PSAJobBudgetEntryVar."Job No.", PSAJobBudgetEntryVar."Job Budget Name", PSAJobBudgetEntryVar."Version No.", PSAJobBudgetEntryVar."PSP Line No.", PSAJobBudgetEntryVar."Line No.");
        if (PSAJobBudgetLineLoc.Type = PSAJobBudgetLineLoc.Type::Item) and
            (PSAJobBudgetLineLoc."No." <> '')
        then begin
            ItemLoc.Get(PSAJobBudgetLineLoc."No.");
        end;
        CalculateFields(
          PSAJobBudgetEntryVar."Job No.", ExtPSAJobBudgetLineLoc.GetGenProdPostingGrp(PSAJobBudgetLineLoc), PSAJobBudgetEntryVar.Date, PSAJobBudgetEntryVar."Total Cost (LCY)", ItemLoc."Indirect Cost %",
          PSAJobBudgetEntryVar."Overhead Level 1 (LCY)", PSAJobBudgetEntryVar."Overhead Level 2 (LCY)", PSAJobBudgetEntryVar."Total Cost with Overhead (LCY)",
          PSAJobBudgetEntryVar."Sales Overhead (LCY)", PSAJobBudgetEntryVar."Administration Overhead (LCY)", PSAJobBudgetEntryVar."Risk Overhead (LCY)", PSAJobBudgetEntryVar."Interest Overhead (LCY)");
    end;

    [EventSubscriber(ObjectType::Table, 5026261, 'OnAfterModifyEvent', '', false, false)]
    local procedure CalculateAdditionsInBudgetEntryAfterModifyBudgetLine(var Rec: Record "PSA Job Budget Line"; var xRec: Record "PSA Job Budget Line"; RunTrigger: Boolean)
    var
        PSAJobBudgetEntryLoc: Record "PSA Job Budget Entry";
    begin
        PSAJobBudgetEntryLoc.Reset;
        PSAJobBudgetEntryLoc.SetRange("Job No.", Rec."Job No.");
        PSAJobBudgetEntryLoc.SetRange("Job Budget Name", Rec."Job Budget Name");
        PSAJobBudgetEntryLoc.SetRange("Version No.", Rec."Version No.");
        PSAJobBudgetEntryLoc.SetRange("PSP Line No.", Rec."PSP Line No.");
        PSAJobBudgetEntryLoc.SetRange("Line No.", Rec."Line No.");
        if PSAJobBudgetEntryLoc.FindSet(false, false) then begin
            repeat
                CalculateAdditionsInPSAJobBudgetEntry(PSAJobBudgetEntryLoc);
                PSAJobBudgetEntryLoc.Modify(false);
            until PSAJobBudgetEntryLoc.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 50600, 'OnBeforeModifyEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeModifyForecastDetailLine(var Rec: Record "Job Forecast Detail Line"; var xRec: Record "Job Forecast Detail Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;
        CalculateAdditionsInForecastDetailLine(Rec);
    end;

    local procedure CalculateAdditionsInForecastDetailLine(var JobForecastDetailLineVar: Record "Job Forecast Detail Line")
    var
        ItemLoc: Record Item;
    begin
        if (JobForecastDetailLineVar.Type = JobForecastDetailLineVar.Type::Item) and
           (JobForecastDetailLineVar."No." <> '')
        then begin
            ItemLoc.Get(JobForecastDetailLineVar."No.");
        end;
        CalculateFields(
          JobForecastDetailLineVar."Job No.", JobForecastDetailLineVar.GetGenProdPostingGrp, JobForecastDetailLineVar."Starting Date", JobForecastDetailLineVar."Total EAC", ItemLoc."Indirect Cost %",
          JobForecastDetailLineVar."FC Overhead Level 1 (LCY)", JobForecastDetailLineVar."FC Overhead Level 2 (LCY)", JobForecastDetailLineVar."FC Total Cost with Oh. (LCY)",
          JobForecastDetailLineVar."FC Sales Overhead (LCY)", JobForecastDetailLineVar."FC Administration Oh. (LCY)", JobForecastDetailLineVar."FC Risk Overhead (LCY)", JobForecastDetailLineVar."FC Interest Overhead (LCY)");
    end;

    [EventSubscriber(ObjectType::Table, 5026272, 'OnBeforeInsertEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeInsertPSAJobAccountEntry(var Rec: Record "PSA Job Account Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;
        CalculateAdditionsInPSAJobAccountEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5026272, 'OnBeforeModifyEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobAccountEntry(var Rec: Record "PSA Job Account Entry"; var xRec: Record "PSA Job Account Entry"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;
        CalculateAdditionsInPSAJobAccountEntry(Rec);
    end;

    local procedure CalculateAdditionsInPSAJobAccountEntry(var PSAJobAccountEntryVar: Record "PSA Job Account Entry")
    var
        ItemLoc: Record Item;
        ExtPSAJobAccountEntryLoc: Codeunit "Ext. PSA Job Account Entry";
    begin
        if (PSAJobAccountEntryVar.Type = PSAJobAccountEntryVar.Type::Item) and
           (PSAJobAccountEntryVar."No." <> '')
        then begin
            ItemLoc.Get(PSAJobAccountEntryVar."No.");
        end;

        CalculateFields(
          PSAJobAccountEntryVar."Job No.", ExtPSAJobAccountEntryLoc.GetGenProdPostingGrp(PSAJobAccountEntryVar), PSAJobAccountEntryVar.Date, PSAJobAccountEntryVar."Total Cost (LCY)", ItemLoc."Indirect Cost %",
          PSAJobAccountEntryVar."Overhead Level 1 (LCY)", PSAJobAccountEntryVar."Overhead Level 2 (LCY)", PSAJobAccountEntryVar."Total Cost with Overhead (LCY)",
          PSAJobAccountEntryVar."Sales Overhead (LCY)", PSAJobAccountEntryVar."Administration Overhead (LCY)", PSAJobAccountEntryVar."Risk Overhead (LCY)", PSAJobAccountEntryVar."Interest Overhead (LCY)");
    end;

    [EventSubscriber(ObjectType::Table, 5026101, 'OnBeforeInsertEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeInsertJobForecastLine(var Rec: Record "Job Forecast Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;
        CalculateAdditionsInJobForecastLine(Rec);
    end;

    [EventSubscriber(ObjectType::Table, 5026101, 'OnBeforeModifyEvent', '', false, false)]
    local procedure CalculateAdditionsBeforeModifyJobForecastLine(var Rec: Record "Job Forecast Line"; var xRec: Record "Job Forecast Line"; RunTrigger: Boolean)
    begin
        if Rec.IsTemporary then begin
            exit;
        end;

        if Rec.CurrentCompany <> CompanyName then begin
            Error(C_KVS_CompanyNotHandledErr);
        end;
        CalculateAdditionsInJobForecastLine(Rec);
    end;

    local procedure CalculateAdditionsInJobForecastLine(var JobForecastLineVar: Record "Job Forecast Line")
    var
        ExtJobForecastLineLoc: Codeunit "Ext. Job Forecast Line";
    begin
        CalculateFields(
          JobForecastLineVar."Job No.", ExtJobForecastLineLoc.GetGenProductPostingGrp(JobForecastLineVar), JobForecastLineVar."Starting Date", JobForecastLineVar."Total EAC", 0,
          JobForecastLineVar."FC Overhead Level 1 (LCY)", JobForecastLineVar."FC Overhead Level 2 (LCY)", JobForecastLineVar."FC Total Cost with Oh. (LCY)",
          JobForecastLineVar."FC Sales Overhead (LCY)", JobForecastLineVar."FC Administration Oh. (LCY)", JobForecastLineVar."FC Risk Overhead (LCY)", JobForecastLineVar."FC Interest Overhead (LCY)");
    end;

    local procedure CalculateFields(JobNoPar: Code[20]; GenProductPostingGrpPar: Code[10]; DatePar: Date; BaseValuePar: Decimal; IndirectCostPar: Decimal; var OverheadLevel1Var: Decimal; var OverheadLevel2Var: Decimal; var TotalCostInlOverheadVar: Decimal; var SalesOHVar: Decimal; var AdmOHVar: Decimal; var RiskOHVar: Decimal; var InterestOHVar: Decimal)
    begin
        if GenProductPostingGrpPar = '' then begin
            exit;
        end;
        GetGLSetup;
        GetAdditionSetup;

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
        AdditionRateLoc: Record "Addition Rate";
        QtyLoc: Integer;
        FoundLoc: Boolean;
    begin
        if AdditionCodePar = '' then begin
            exit(0);
        end;

        GetRespFromJob(JobNoPar);

        AdditionRateLoc.Reset;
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
            if not FoundLoc then begin
                AdditionRateLoc.SetRange("Responsibility Center", '');
            end;
        end;
        QtyLoc := AdditionRateLoc.Count;
        if QtyLoc = 0 then begin
            exit(0);
        end;
        if QtyLoc > 1 then begin
            Error(C_KVS_MultipleRatesFoundErr, AdditionRateLoc.GetFilters);
        end;
        AdditionRateLoc.FindFirst;
        exit(AdditionRateLoc."Addition %");
    end;

    local procedure HandleSalesOverhead(JobNoPar: Code[20]; GenProdPostingGrpPar: Code[10]; PostingDatePar: Date; BaseAmtPar: Decimal; var TargetAmtVar: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNoPar, AdditionSetup."Sales Overhead Addition", GenProdPostingGrpPar, PostingDatePar);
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

    [EventSubscriber(ObjectType::Table, 156, 'OnBeforeValidateEvent', 'Indirect Cost %', false, false)]
    local procedure GetActualIndirectCostBeforeValidateIndirectCostForRessource(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        Rec.TestField("Gen. Prod. Posting Group");
        Rec."Indirect Cost %" := GetAdditionLevel1('', Rec."Gen. Prod. Posting Group", WorkDate, false);
    end;

    [EventSubscriber(ObjectType::Table, 156, 'OnAfterValidateEvent', 'Gen. Prod. Posting Group', false, false)]
    local procedure GetActualIndirectCostAfterValidateGenProdPostingGrpForRessource(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        Rec.TestField("Gen. Prod. Posting Group");
        Rec.Validate("Indirect Cost %");
    end;

    [Scope('Internal')]
    procedure GetAdditionLevel1(JobNoPar: Code[20]; GenProdPostingGroupPar: Code[10]; DatePar: Date; InternalCallPar: Boolean) AddRetValue: Decimal
    var
        AdditionLoc: Record Addition;
    begin
        if not InternalCallPar then begin
            GetAdditionSetup;
            if AdditionSetup."Ovrhd Level 1 Not in Unit Cost" then begin
                exit(0);
            end;
        end;
        AdditionLoc.Reset;
        AdditionLoc.SetRange(Level, AdditionLoc.Level::"Level 1");
        if not AdditionLoc.FindSet(false, false) then begin
            exit(0);
        end;

        repeat
            AddRetValue := AddRetValue + FindAdditionRate(JobNoPar, AdditionLoc.Code, GenProdPostingGroupPar, DatePar);
        until AdditionLoc.Next = 0;
        exit(AddRetValue);
    end;

    [Scope('Internal')]
    procedure GetAdditionLevel2(JobNoPar: Code[20]; GenProdPostingGroupPar: Code[10]; DatePar: Date) AddRetValue: Decimal
    var
        AdditionLoc: Record Addition;
    begin
        AdditionLoc.Reset;
        AdditionLoc.SetRange(Level, AdditionLoc.Level::"Level 2");
        if not AdditionLoc.FindSet(false, false) then begin
            exit(0);
        end;

        repeat
            AddRetValue := AddRetValue + FindAdditionRate(JobNoPar, AdditionLoc.Code, GenProdPostingGroupPar, DatePar);
        until AdditionLoc.Next = 0;
        exit(AddRetValue);
    end;

    [EventSubscriber(ObjectType::Table, 202, 'OnBeforeValidateEvent', 'Indirect Cost %', false, false)]
    local procedure GetActualIndirectCostBeforeValidateIndirectCostForRessourceCost(var Rec: Record "Resource Cost"; var xRec: Record "Resource Cost"; CurrFieldNo: Integer)
    var
        ResourceGroupLoc: Record "Resource Group";
        ResourceLoc: Record Resource;
        GenProductPostingGrpLoc: Code[10];
    begin
        case Rec.Type of
            Rec.Type::All:
                begin
                    Error(C_KVS_TypeAllErr, Rec.FieldCaption(Type), Rec.Type);
                end;
            Rec.Type::"Group(Resource)":
                begin
                    Rec.TestField(Code);
                    ResourceGroupLoc.Get(Rec.Code);
                    GenProductPostingGrpLoc := ResourceGroupLoc."Gen. Product Posting Group";
                end;
            Rec.Type::Resource:
                begin
                    Rec.TestField(Code);
                    ResourceLoc.Get(Rec.Code);
                    GenProductPostingGrpLoc := ResourceLoc."Gen. Prod. Posting Group";
                end;
        end;

        Rec."Indirect Cost %" := GetAdditionLevel1('', GenProductPostingGrpLoc, Rec."Starting Date", false);
    end;

    [EventSubscriber(ObjectType::Table, 202, 'OnAfterValidateEvent', 'Code', false, false)]
    local procedure ValidateIndirectCostAfterValidateCodeForRessourceCost(var Rec: Record "Resource Cost"; var xRec: Record "Resource Cost"; CurrFieldNo: Integer)
    begin
        if Rec."Direct Unit Cost" <> 0 then begin
            Rec.Validate("Indirect Cost %");
        end;
    end;

    [EventSubscriber(ObjectType::Table, 202, 'OnAfterValidateEvent', 'Starting Date', false, false)]
    local procedure ValidateIndirectCostAfterValidateStartingDateForRessourceCost(var Rec: Record "Resource Cost"; var xRec: Record "Resource Cost"; CurrFieldNo: Integer)
    begin
        if Rec."Direct Unit Cost" <> 0 then begin
            Rec.Validate("Indirect Cost %");
        end;
    end;

    [EventSubscriber(ObjectType::Table, 202, 'OnAfterValidateEvent', 'Type', false, false)]
    local procedure ValidateIndirectCostAfterValidateTypeForRessourceCost(var Rec: Record "Resource Cost"; var xRec: Record "Resource Cost"; CurrFieldNo: Integer)
    begin
        if Rec."Direct Unit Cost" <> 0 then begin
            Rec.Validate("Indirect Cost %");
        end;
    end;

    [EventSubscriber(ObjectType::Table, 27, 'OnBeforeValidateEvent', 'Costing Method', false, false)]
    local procedure ForbidCostingMethodStandardInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    begin
        if Rec."Costing Method" = Rec."Costing Method"::Standard then begin
            Error(C_KVS_UnsupportedFieldNotSupportedErr, Rec.FieldCaption("Costing Method") + C_KVS_Space + Format(Rec."Costing Method"));
        end;
    end;

    [EventSubscriber(ObjectType::Table, 27, 'OnBeforeValidateEvent', 'Indirect Cost %', false, false)]
    local procedure ForbidIndirectCostsInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        GenProductPostingGroupLoc: Record "Gen. Product Posting Group";
    begin
        if Rec."Indirect Cost %" <> 0 then begin
            Rec.TestField("Gen. Prod. Posting Group");
            GenProductPostingGroupLoc.Get(Rec."Gen. Prod. Posting Group");
            GenProductPostingGroupLoc.TestField("Use Indirect Cost %", true);
        end;
    end;

    [EventSubscriber(ObjectType::Table, 27, 'OnBeforeValidateEvent', 'Overhead Rate', false, false)]
    local procedure ForbidOverheadRateInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    begin
        if Rec."Overhead Rate" <> 0 then begin
            Error(C_KVS_UnsupportedFieldNotSupportedErr, Rec.FieldCaption("Overhead Rate"));
        end;
    end;

    [Scope('Internal')]
    procedure CalculateUnitCostFromDirectCostWithAddition(DirectUnitCostPar: Decimal; IndirectCostPar: Decimal; JobNoPar: Code[20]; GenProdPostingGroupPar: Code[10]; DatePar: Date) UnitCostRetValue: Decimal
    begin
        GetGLSetup;

        GetAdditionSetup;
        if AdditionSetup."Ovrhd Level 1 Not in Unit Cost" then begin
            UnitCostRetValue := DirectUnitCostPar;
            exit;
        end;

        UnitCostRetValue := DirectUnitCostPar * (1 + (GetAdditionLevel1(JobNoPar, GenProdPostingGroupPar, DatePar, false) + IndirectCostPar) / 100);
        UnitCostRetValue := Round(UnitCostRetValue, GLSetup."Unit-Amount Rounding Precision");
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnAfterDeleteEvent', '', false, false)]
    local procedure DeleteJobAdditionRatesAfterDeleteJob(var Rec: Record Job; RunTrigger: Boolean)
    var
        AdditionRateLoc: Record "Addition Rate";
    begin
        if Rec.IsTemporary or
           (Rec."No." = '')
        then begin
            exit;
        end;

        AdditionRateLoc.Reset;
        AdditionRateLoc.SetRange("Job No.", Rec."No.");
        if not AdditionRateLoc.IsEmpty then begin
            AdditionRateLoc.DeleteAll(false);
        end;
    end;

    [Scope('Internal')]
    procedure InsertJobSpecificRates(JobNoPar: Code[20])
    var
        JobLoc: Record Job;
        AdditionRateLoc: Record "Addition Rate";
        JobAdditionRateLoc: Record "Addition Rate";
    begin
        if JobNoPar = '' then begin
            exit;
        end;

        JobLoc.Get(JobNoPar);

        AdditionRateLoc.Reset;
        AdditionRateLoc.SetRange("Job No.", '');
        AdditionRateLoc.SetFilter("Ending Date", '%1..|%2', JobLoc."Starting Date", 0D);
        if JobLoc."Responsibility Center" <> '' then begin
            AdditionRateLoc.SetRange("Responsibility Center", JobLoc."Responsibility Center");
            if AdditionRateLoc.IsEmpty then begin
                AdditionRateLoc.SetRange("Responsibility Center", '');
            end;
        end else begin
            AdditionRateLoc.SetRange("Responsibility Center", '');
        end;
        if AdditionRateLoc.FindSet(false, false) then begin
            repeat
                if not JobAdditionRateLoc.Get(JobLoc."Responsibility Center", JobNoPar, AdditionRateLoc."Addition Code", AdditionRateLoc."Gen. Product Posting Group", AdditionRateLoc."Starting Date") then begin
                    JobAdditionRateLoc := AdditionRateLoc;
                    JobAdditionRateLoc."Responsibility Center" := JobLoc."Responsibility Center";
                    JobAdditionRateLoc."Job No." := JobNoPar;
                    JobAdditionRateLoc."Default Addition %" := JobAdditionRateLoc."Addition %";
                    JobAdditionRateLoc.Insert(true);
                end;
            until AdditionRateLoc.Next = 0;
        end;
        // Wenn Zuständigkeitseinheitenspezifisch nur ein Teil der Zuschläge vorgeschlagen sind, dann fehlen diese bei der Einrichtung
        if JobLoc."Responsibility Center" <> '' then begin
            AdditionRateLoc.SetRange("Responsibility Center", '');
            if AdditionRateLoc.FindSet(false, false) then begin
                repeat
                    if not JobAdditionRateLoc.Get(JobLoc."Responsibility Center", JobNoPar, AdditionRateLoc."Addition Code", AdditionRateLoc."Gen. Product Posting Group", AdditionRateLoc."Starting Date") then begin
                        JobAdditionRateLoc := AdditionRateLoc;
                        JobAdditionRateLoc."Responsibility Center" := JobLoc."Responsibility Center";
                        JobAdditionRateLoc."Job No." := JobNoPar;
                        JobAdditionRateLoc."Default Addition %" := JobAdditionRateLoc."Addition %";
                        JobAdditionRateLoc.Insert(true);
                    end;
                until AdditionRateLoc.Next = 0;
            end;
        end;
    end;

    local procedure GetRespFromJob(JobNoPar: Code[20])
    var
        JobLoc: Record Job;
    begin
        if LastJobNo = JobNoPar then begin
            exit;
        end;
        if JobNoPar = '' then begin
            ResponsibilityCenterCode := '';
            exit;
        end;

        JobLoc.Get(JobNoPar);
        ResponsibilityCenterCode := JobLoc."Responsibility Center";
    end;

    [EventSubscriber(ObjectType::Table, 251, 'OnBeforeRenameEvent', '', false, false)]
    local procedure UpdateAdditionRatesBeforeRenameGenProductPostingGrp(var Rec: Record "Gen. Product Posting Group"; var xRec: Record "Gen. Product Posting Group"; RunTrigger: Boolean)
    var
        AdditionRateLoc: Record "Addition Rate";
        AdditionRate2Loc: Record "Addition Rate";
    begin
        AdditionRateLoc.SetRange("Gen. Product Posting Group", xRec.Code);
        if AdditionRateLoc.FindSet(true, false) then begin
            repeat
                AdditionRate2Loc := AdditionRateLoc;
                AdditionRate2Loc."Gen. Product Posting Group" := Rec.Code;
                AdditionRate2Loc.Insert(false);
                AdditionRateLoc.Delete(false);
            until AdditionRateLoc.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 5714, 'OnBeforeRenameEvent', '', false, false)]
    local procedure UpdateAdditionRatesBeforeRenameResponsibilityCenter(var Rec: Record "Responsibility Center"; var xRec: Record "Responsibility Center"; RunTrigger: Boolean)
    var
        AdditionRateLoc: Record "Addition Rate";
        AdditionRate2Loc: Record "Addition Rate";
    begin
        AdditionRateLoc.SetRange("Responsibility Center", xRec.Code);
        if AdditionRateLoc.FindSet(true, false) then begin
            repeat
                AdditionRate2Loc := AdditionRateLoc;
                AdditionRate2Loc."Responsibility Center" := Rec.Code;
                AdditionRate2Loc.Insert(false);
                AdditionRateLoc.Delete(false);
            until AdditionRateLoc.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 167, 'OnBeforeRenameEvent', '', false, false)]
    local procedure UpdateAdditionRatesBeforeRenameJob(var Rec: Record Job; var xRec: Record Job; RunTrigger: Boolean)
    var
        AdditionRateLoc: Record "Addition Rate";
        AdditionRate2Loc: Record "Addition Rate";
    begin
        AdditionRateLoc.SetRange("Job No.", xRec."No.");
        if AdditionRateLoc.FindSet(true, false) then begin
            repeat
                AdditionRate2Loc := AdditionRateLoc;
                AdditionRate2Loc."Job No." := Rec."No.";
                AdditionRate2Loc.Insert(false);
                AdditionRateLoc.Delete(false);
            until AdditionRateLoc.Next = 0;
        end;
    end;

    [EventSubscriber(ObjectType::Table, 39, 'OnBeforeCheckLineTypeOnIndirectCostPercentUpdate', '', false, false)]
    local procedure SkipOnBeforeCheckLineTypeOnIndirectCostPercentUpdateForSeveralLineTypes(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        if PurchaseLine.Type <> PurchaseLine.Type::"Charge (Item)" then begin
            IsHandled := true;
        end
    end;
}

