codeunit 50501 HISAdditionManagement
{
    Permissions = tabledata "KVSPSA Job Budget Entry" = rm;

    var
        GlobalGLSetup: Record "General Ledger Setup";
        AdditionSetup: Record HISAdditionSetup;
        JobStatusBudgetModifCheck: Codeunit HISJobStatusBudgetModifCheck;
        GlobalResponsibilityCenterCode: Code[10];
        LastJobNo: Code[20];
        CompanyNotHandledErr: Label 'Company wide Writing is not implemented. Please check, if necessary.';
        MultipleRatesFoundErr: Label 'With Filter %1 multiple Addition Rates have been found.';
        UnsupportedFieldNotSupportedErr: Label '%1 %2 must not be used, this is not usable with the addition calculations.';

    internal procedure CalculateUnitCostFromDirectCostWithAddition(DirectUnitCost: Decimal; IndirectCostPercentage: Decimal; JobNo: Code[20]; GeneralProductPostingGroup: Code[20]; Date: Date) UnitCostWithAddition: Decimal
    begin
        GetGLSetup();

        GetAdditionSetup();
        if AdditionSetup.OverheadLevel1NotInUnitCost then begin
            UnitCostWithAddition := DirectUnitCost;
            exit;
        end;

        UnitCostWithAddition := DirectUnitCost * (1 + (GetAdditionLevel1(JobNo, GeneralProductPostingGroup, Date, false) + IndirectCostPercentage) / 100);
        UnitCostWithAddition := Round(UnitCostWithAddition, GlobalGLSetup."Unit-Amount Rounding Precision");
    end;

    internal procedure GetAdditionLevel1(JobNoPar: Code[20]; GeneralProductPostingGroup: Code[20]; Date: Date; IsInternalCall: Boolean) AdditionInPercentage: Decimal
    var
        AdditionLoc: Record HISAddition;
    begin
        if not IsInternalCall then begin
            GetAdditionSetup();
            if AdditionSetup.OverheadLevel1NotInUnitCost then
                exit(0);
        end;
        AdditionLoc.Reset();
        AdditionLoc.SetRange(Level, Enum::HISAdditionLevel::LevelOne);
        if not AdditionLoc.FindSet(false) then
            exit(0);

        repeat
            AdditionInPercentage := AdditionInPercentage + FindAdditionRate(JobNoPar, AdditionLoc.Code, GeneralProductPostingGroup, Date);
        until AdditionLoc.Next() = 0;
        exit(AdditionInPercentage);
    end;

    internal procedure GetAdditionLevel2(JobNoPar: Code[20]; GenProdPostingGroupPar: Code[10]; DatePar: Date) AddRetValue: Decimal
    var
        AdditionLoc: Record HISAddition;
    begin
        AdditionLoc.Reset();
        AdditionLoc.SetRange(Level, Enum::HISAdditionLevel::LevelTwo);
        if not AdditionLoc.FindSet(false) then
            exit(0);

        repeat
            AddRetValue := AddRetValue + FindAdditionRate(JobNoPar, AdditionLoc.Code, GenProdPostingGroupPar, DatePar);
        until AdditionLoc.Next() = 0;
        exit(AddRetValue);
    end;

    internal procedure InsertJobSpecificRates(JobNoPar: Code[20])
    var
        AdditionRateLoc: Record HISAdditionRate;
        JobAdditionRateLoc: Record HISAdditionRate;
        JobLoc: Record Job;
    begin
        if JobNoPar = '' then
            exit;

        JobLoc.Get(JobNoPar);

        AdditionRateLoc.Reset();
        AdditionRateLoc.SetRange(JobNo, '');
        AdditionRateLoc.SetFilter("EndingDate", '%1..|%2', JobLoc."Starting Date", 0D);
        if JobLoc."KVSPSAResponsibility Center" <> '' then begin
            AdditionRateLoc.SetRange(ResponsibilityCenter, JobLoc."KVSPSAResponsibility Center");
            if AdditionRateLoc.IsEmpty then
                AdditionRateLoc.SetRange(ResponsibilityCenter, '');
        end else
            AdditionRateLoc.SetRange(ResponsibilityCenter, '');
        if AdditionRateLoc.FindSet(false) then
            repeat
                if not JobAdditionRateLoc.Get(JobLoc."KVSPSAResponsibility Center", JobNoPar, AdditionRateLoc.AdditionCode, AdditionRateLoc.GeneralProductPostingGroup, AdditionRateLoc.StartingDate) then begin
                    JobAdditionRateLoc := AdditionRateLoc;
                    JobAdditionRateLoc.ResponsibilityCenter := JobLoc."KVSPSAResponsibility Center";
                    JobAdditionRateLoc.JobNo := JobNoPar;
                    JobAdditionRateLoc."DefaultAdditionPercentage" := JobAdditionRateLoc."AdditionPercentage";
                    JobAdditionRateLoc.Insert(true);
                end;
            until AdditionRateLoc.Next() = 0;
        // Wenn Zuständigkeitseinheitenspezifisch nur ein Teil der Zuschläge vorgeschlagen sind, dann fehlen diese bei der Einrichtung
        if JobLoc."KVSPSAResponsibility Center" <> '' then begin
            AdditionRateLoc.SetRange(ResponsibilityCenter, '');
            if AdditionRateLoc.FindSet(false) then
                repeat
                    if not JobAdditionRateLoc.Get(JobLoc."KVSPSAResponsibility Center", JobNoPar, AdditionRateLoc.AdditionCode, AdditionRateLoc.GeneralProductPostingGroup, AdditionRateLoc.StartingDate) then begin
                        JobAdditionRateLoc := AdditionRateLoc;
                        JobAdditionRateLoc.ResponsibilityCenter := JobLoc."KVSPSAResponsibility Center";
                        JobAdditionRateLoc.JobNo := JobNoPar;
                        JobAdditionRateLoc."DefaultAdditionPercentage" := JobAdditionRateLoc."AdditionPercentage";
                        JobAdditionRateLoc.Insert(true);
                    end;
                until AdditionRateLoc.Next() = 0;
        end;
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

    [Obsolete('Move to Rolling Planning', '23.1')]
#pragma warning disable AL0432 // TODO: - Rolling Planning
    local procedure CalculateAdditionsInJobForecastLine(var JobForecastLineVar: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432 // TODO: - Rolling Planning
    var
        ExtJobForecastLineLoc: Codeunit "HISExt. Job Forecast Line";
    begin
        CalculateFields(
          JobForecastLineVar."Job No.", ExtJobForecastLineLoc.GetGenProductPostingGrp(JobForecastLineVar), JobForecastLineVar."Starting Date", JobForecastLineVar."Total EAC", 0,
          JobForecastLineVar."HISFC Overhead Level 1 (LCY)", JobForecastLineVar."HISFC Overhead Level 2 (LCY)", JobForecastLineVar."HISFCTotalCostwithOh(LCY)",
          JobForecastLineVar."HISFC Sales Overhead (LCY)", JobForecastLineVar."HISFC Administration Oh. (LCY)", JobForecastLineVar."HISFC Risk Overhead (LCY)", JobForecastLineVar."HISFC Interest Overhead (LCY)");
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

    local procedure CalculateAdditionsInPSAJobPSPLine(var PSAJobPSPLineVar: Record KVSPSAJobPSPLine)
    var
        ExtPSAJobPSPLineLoc: Codeunit HISExtPSAJobPSPLine;
    begin
        CalculateFields(
          PSAJobPSPLineVar."Job No.", ExtPSAJobPSPLineLoc.GetGenProductPostingGrp(PSAJobPSPLineVar), PSAJobPSPLineVar."Starting Date", PSAJobPSPLineVar."Total Cost (LCY)", 0,
          PSAJobPSPLineVar."HISPSP Overhead Level 1 (LCY)", PSAJobPSPLineVar."HISPSP Overhead Level 2 (LCY)", PSAJobPSPLineVar."HISPSPTotalCost with Oh (LCY)",
          PSAJobPSPLineVar."HISPSP Sales Overhead (LCY)", PSAJobPSPLineVar."HISPSPAdministration Oh. (LCY)", PSAJobPSPLineVar."HISPSP Risk Overhead (LCY)", PSAJobPSPLineVar."HISPSP Interest Overhead (LCY)");
    end;

    local procedure CalculateFields(JobNoPar: Code[20]; GenProductPostingGrpPar: Code[10]; DatePar: Date; BaseValuePar: Decimal; IndirectCostPar: Decimal; var OverheadLevel1Var: Decimal; var OverheadLevel2Var: Decimal; var TotalCostInlOverheadVar: Decimal; var SalesOHVar: Decimal; var AdmOHVar: Decimal; var RiskOHVar: Decimal; var InterestOHVar: Decimal)
    begin
        if GenProductPostingGrpPar = '' then
            exit;
        GetGLSetup();
        GetAdditionSetup();

        if AdditionSetup.OverheadLevel1NotInUnitCost then begin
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

    local procedure FindAdditionRate(JobNoPar: Code[20]; AdditionCodePar: Code[10]; GenProdGrpPar: Code[10]; PostingDatePar: Date): Decimal
    var
        AdditionRateLoc: Record HISAdditionRate;
        FoundLoc: Boolean;
        QtyLoc: Integer;
    begin
        if AdditionCodePar = '' then
            exit(0);

        GetRespFromJob(JobNoPar);

        AdditionRateLoc.Reset();
        AdditionRateLoc.SetRange(AdditionCode, AdditionCodePar);
        AdditionRateLoc.SetRange(GeneralProductPostingGroup, GenProdGrpPar);
        AdditionRateLoc.SetFilter(StartingDate, '..%1', PostingDatePar);
        AdditionRateLoc.SetFilter("EndingDate", '%1..|%2', PostingDatePar, 0D);
        if JobNoPar <> '' then begin
            AdditionRateLoc.SetRange(JobNo, JobNoPar);
            FoundLoc := not AdditionRateLoc.IsEmpty;
        end;
        if not FoundLoc then begin
            AdditionRateLoc.SetRange(JobNo, '');
            if GlobalResponsibilityCenterCode <> '' then begin
                AdditionRateLoc.SetRange(ResponsibilityCenter, GlobalResponsibilityCenterCode);
                FoundLoc := not AdditionRateLoc.IsEmpty;
            end;
            if not FoundLoc then
                AdditionRateLoc.SetRange(ResponsibilityCenter, '');
        end;
        QtyLoc := AdditionRateLoc.Count;
        if QtyLoc = 0 then
            exit(0);
        if QtyLoc > 1 then
            Error(MultipleRatesFoundErr, AdditionRateLoc.GetFilters);
        AdditionRateLoc.FindFirst();
        exit(AdditionRateLoc."AdditionPercentage");
    end;

    local procedure GetAdditionSetup()
    begin
        AdditionSetup.GetRecordOnce();
    end;

    local procedure GetGLSetup()
    begin
        GlobalGLSetup.GetRecordOnce();
    end;

    local procedure GetRespFromJob(JobNo: Code[20])
    var
        Job: Record Job;
    begin
        if LastJobNo = JobNo then
            exit;
        if JobNo = '' then begin
            GlobalResponsibilityCenterCode := '';
            exit;
        end;

        Job.Get(JobNo);
        GlobalResponsibilityCenterCode := Job."KVSPSAResponsibility Center";
    end;

    local procedure HandleAdministrationOverhead(JobNoPar: Code[20]; GenProdPostingGrpPar: Code[10]; PostingDatePar: Date; BaseAmtPar: Decimal; var TargetAmtVar: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNoPar, AdditionSetup.AdministrOverheadAddition, GenProdPostingGrpPar, PostingDatePar);
        TargetAmtVar := RoundAddition(BaseAmtPar * RateLoc / 100);
    end;

    local procedure HandleInterestOverhead(JobNoPar: Code[20]; GenProdPostingGrpPar: Code[10]; PostingDatePar: Date; BaseAmtPar: Decimal; var TargetAmtVar: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNoPar, AdditionSetup.InterestOverheadAddition, GenProdPostingGrpPar, PostingDatePar);
        TargetAmtVar := RoundAddition(BaseAmtPar * RateLoc / 100);
    end;

    local procedure HandleRiskOverhead(JobNoPar: Code[20]; GenProdPostingGrpPar: Code[10]; PostingDatePar: Date; BaseAmtPar: Decimal; var TargetAmtVar: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNoPar, AdditionSetup.RiskOverheadAddition, GenProdPostingGrpPar, PostingDatePar);
        TargetAmtVar := RoundAddition(BaseAmtPar * RateLoc / 100);
    end;

    local procedure HandleSalesOverhead(JobNoPar: Code[20]; GenProdPostingGrpPar: Code[10]; PostingDatePar: Date; BaseAmtPar: Decimal; var TargetAmtVar: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNoPar, AdditionSetup.SalesOverheadAddition, GenProdPostingGrpPar, PostingDatePar);
        TargetAmtVar := RoundAddition(BaseAmtPar * RateLoc / 100);
    end;

    local procedure RoundAddition(BaseValue: Decimal): Decimal
    begin
        exit(Round(BaseValue, GlobalGLSetup."Amount Rounding Precision"));
    end;
    // ToDo : Forecast
    [Obsolete('Move to Rolling Planning', '23.1')]
#pragma warning disable AL0432 // TODO: -  Rolling Planning
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeInsertEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeInsertJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432 // TODO: -  Rolling Planning
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
#pragma warning disable AL0432 // TODO: -  Rolling Planning            
        CalculateAdditionsInJobForecastLine(Rec);
#pragma warning restore AL0432 // TODO: -  Rolling Planning
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Account Entry", OnBeforeInsertEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeInsertPSAJobAccountEntry(var Rec: Record "KVSPSA Job Account Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInPSAJobAccountEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", OnBeforeInsertEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeInsertPSAJobBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);

        CalculateAdditionsInPSAJobBudgetEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, OnBeforeInsertEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeInsertPSAJobPSPLine(var Rec: Record KVSPSAJobPSPLine)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInPSAJobPSPLine(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"HISJob Forecast Detail Line", OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyForecastDetailLine(var Rec: Record "HISJob Forecast Detail Line"; var xRec: Record "HISJob Forecast Detail Line")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInForecastDetailLine(Rec);
    end;

    [Obsolete('Move to Rolling Planning', '23.1')]
#pragma warning disable AL0432 // TODO: -  Rolling Planning

    [EventSubscriber(ObjectType::Table, Database::"KVSPSAJob Forecast Line", OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyJobForecastLine(var Rec: Record "KVSPSAJob Forecast Line"; var xRec: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432 // TODO: -  Rolling Planning
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
#pragma warning disable AL0432 // TODO: -  Rolling Planning            
        CalculateAdditionsInJobForecastLine(Rec);
#pragma warning restore AL0432 // TODO: -  Rolling Planning        
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Account Entry", OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobAccountEntry(var Rec: Record "KVSPSA Job Account Entry"; var xRec: Record "KVSPSA Job Account Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInPSAJobAccountEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInPSAJobBudgetEntry(Rec);
        JobStatusBudgetModifCheck.CheckUserPermissionBeforeModificationBudgetEntry(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInPSAJobBudgetLine(Rec);
        JobStatusBudgetModifCheck.CheckUserPermissionBeforeModificationBudgetLine(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInPSAJobPSPLine(Rec);
        JobStatusBudgetModifCheck.CheckUserPermissionBeforeModificationPSPLine(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Line", OnAfterModifyEvent, '', false, false)]
    local procedure CalculateAdditionsInBudgetEntryAfterModifyBudgetLine(var Rec: Record "KVSPSA Job Budget Line"; var xRec: Record "KVSPSA Job Budget Line")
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



    [EventSubscriber(ObjectType::Table, Database::"Responsibility Center", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteAdditionRatesAfterDeleteResponsibilityCenter(var Rec: Record "Responsibility Center")
    var
        AdditionRateLoc: Record HISAdditionRate;
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);

        AdditionRateLoc.Reset();
        AdditionRateLoc.SetRange(ResponsibilityCenter, Rec.Code);
        AdditionRateLoc.DeleteAll(true);
    end;

    [EventSubscriber(ObjectType::Table, Database::Job, OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteJobAdditionRatesAfterDeleteJob(var Rec: Record Job)
    var
        AdditionRate: Record HISAdditionRate;
    begin
        if Rec.IsTemporary or
           (Rec."No." = '')
        then
            exit;

        AdditionRate.Reset();
        AdditionRate.SetRange(JobNo, Rec."No.");
        if not AdditionRate.IsEmpty then
            AdditionRate.DeleteAll(false);
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeValidateEvent, "Costing Method", false, false)]
    local procedure ForbidCostingMethodStandardInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    begin
        if Rec."Costing Method" = Enum::"Costing Method"::Standard then
            Error(UnsupportedFieldNotSupportedErr, Rec.FieldCaption("Costing Method"), Rec."Costing Method");
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeValidateEvent, "Indirect Cost %", false, false)]
    local procedure ForbidIndirectCostsInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        GenProductPostingGroupLoc: Record "Gen. Product Posting Group";
    begin
        if Rec."Indirect Cost %" <> 0 then begin
            Rec.TestField("Gen. Prod. Posting Group");
            GenProductPostingGroupLoc.Get(Rec."Gen. Prod. Posting Group");
            GenProductPostingGroupLoc.TestField("HISUseIndirectCost%", true);
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeValidateEvent, "Overhead Rate", false, false)]
    local procedure ForbidOverheadRateInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    begin
        if Rec."Overhead Rate" <> 0 then
            Error(UnsupportedFieldNotSupportedErr, Rec.FieldCaption("Overhead Rate"));
    end;

    [EventSubscriber(ObjectType::Table, Database::Resource, OnAfterValidateEvent, "Gen. Prod. Posting Group", false, false)]
    local procedure GetActualIndirectCostAfterValidateGenProdPostingGrpForRessource(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        Rec.TestField("Gen. Prod. Posting Group");
        Rec.Validate("Indirect Cost %");
    end;

    [EventSubscriber(ObjectType::Table, Database::Resource, OnBeforeValidateEvent, "Indirect Cost %", false, false)]
    local procedure GetActualIndirectCostBeforeValidateIndirectCostForRessource(var Rec: Record Resource; var xRec: Record Resource; CurrFieldNo: Integer)
    begin
        Rec.TestField("Gen. Prod. Posting Group");
        Rec."Indirect Cost %" := GetAdditionLevel1('', Rec."Gen. Prod. Posting Group", WorkDate(), false);
    end;



    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", OnBeforeCheckLineTypeOnIndirectCostPercentUpdate, '', false, false)]
    local procedure SkipOnBeforeCheckLineTypeOnIndirectCostPercentUpdateForSeveralLineTypes(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
        if PurchaseLine.Type <> PurchaseLine.Type::"Charge (Item)" then
            IsHandled := true;
    end;








    #region JobLedgerEntry
    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobLedgerEntryAdd, 'M')]
    local procedure CalculateAdditionsInJobLedgerEntry(var JobLedgerEntryVar: Record "Job Ledger Entry")
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
        Item: Record Item;
    begin
        if (JobLedgerEntryVar.Type = Enum::"Job Journal Line Type"::Item) and
            (JobLedgerEntryVar."No." <> '')
        then
            Item.Get(JobLedgerEntryVar."No.");

        JobLedgerEntryVar.GetAdditionEntry(JobLedgerEntryAdd);

        CalculateFields(
          JobLedgerEntryVar."Job No.", JobLedgerEntryVar."Gen. Prod. Posting Group", JobLedgerEntryVar."Posting Date", JobLedgerEntryVar."Total Cost (LCY)", Item."Indirect Cost %",
          JobLedgerEntryAdd.OverheadLevel1LCY, JobLedgerEntryAdd.OverheadLevel2LCY, JobLedgerEntryAdd.TotalCostwithOverheadLCY,
          JobLedgerEntryAdd.SalesOverheadLCY, JobLedgerEntryAdd.AdministrationOverheadLCY, JobLedgerEntryAdd.RiskOverheadLCY, JobLedgerEntryAdd.InterestOverheadLCY);

        JobLedgerEntryAdd.Modify(false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", OnAfterInsertEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeInsertJobLedgerEntry(var Rec: Record "Job Ledger Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInJobLedgerEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", OnAfterModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyJobLedgerEntry(var Rec: Record "Job Ledger Entry"; var xRec: Record "Job Ledger Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInJobLedgerEntry(Rec);
    end;
    #endregion
}
