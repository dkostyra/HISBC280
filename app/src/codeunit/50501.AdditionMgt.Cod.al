codeunit 50501 HISAdditionManagement
{
    Permissions = tabledata "KVSPSA Job Budget Entry" = rm;

    var
        GlobalGeneralLedgerSetup: Record "General Ledger Setup";
        GlobalAdditionSetup: Record HISAdditionSetup;
        JobStatusBudgetModifCheck: Codeunit HISJobStatusBudgetModifCheck;
        GlobalResponsibilityCenterCode: Code[10];
        CompanyNotHandledErr: Label 'Writing into other companies is not implemented. Please check, if necessary.';
        MultipleRatesFoundErr: Label 'Multiple addition rates have been found with Filter: %1.';
        UnsupportedFieldNotSupportedErr: Label '%1 %2 must not be used, this is not usable with the addition calculations.';

    internal procedure CalculateUnitCostFromDirectCostWithAddition(DirectUnitCost: Decimal; IndirectCostPercentage: Decimal; JobNo: Code[20]; GeneralProductPostingGroup: Code[20]; Date: Date) UnitCostWithAddition: Decimal
    begin
        GetGLSetup();

        GetAdditionSetup();
        if GlobalAdditionSetup.OverheadLevel1NotInUnitCost then begin
            UnitCostWithAddition := DirectUnitCost;
            exit;
        end;

        UnitCostWithAddition := DirectUnitCost * (1 + (GetAdditionLevel1(JobNo, GeneralProductPostingGroup, Date, false) + IndirectCostPercentage) / 100);
        UnitCostWithAddition := Round(UnitCostWithAddition, GlobalGeneralLedgerSetup."Unit-Amount Rounding Precision");
    end;

    internal procedure GetAdditionLevel1(JobNo: Code[20]; GeneralProductPostingGroup: Code[20]; Date: Date; IsInternalCall: Boolean) AdditionInPercentage: Decimal
    var
        AdditionLoc: Record HISAddition;
    begin
        if not IsInternalCall then begin
            GetAdditionSetup();
            if GlobalAdditionSetup.OverheadLevel1NotInUnitCost then
                exit(0);
        end;
        AdditionLoc.Reset();
        AdditionLoc.SetRange(Level, Enum::HISAdditionLevel::LevelOne);
        if not AdditionLoc.FindSet(false) then
            exit(0);

        repeat
            AdditionInPercentage := AdditionInPercentage + FindAdditionRate(JobNo, AdditionLoc.Code, GeneralProductPostingGroup, Date);
        until AdditionLoc.Next() = 0;
        exit(AdditionInPercentage);
    end;

    internal procedure GetAdditionLevel2(JobNo: Code[20]; GeneralProductPostingGroup: Code[20]; Date: Date) AddRetValue: Decimal
    var
        Addition: Record HISAddition;
    begin
        Addition.Reset();
        Addition.SetRange(Level, Enum::HISAdditionLevel::LevelTwo);
        if not Addition.FindSet(false) then
            exit(0);

        repeat
            AddRetValue := AddRetValue + FindAdditionRate(JobNo, Addition.Code, GeneralProductPostingGroup, Date);
        until Addition.Next() = 0;
        exit(AddRetValue);
    end;

    internal procedure InsertJobSpecificRates(JobNo: Code[20])
    var
        AdditionRate, JobAdditionRate : Record HISAdditionRate;
        Job: Record Job;
    begin
        if JobNo = '' then
            exit;

        Job.Get(JobNo);

        AdditionRate.Reset();
        AdditionRate.SetRange(JobNo, '');
        AdditionRate.SetFilter(EndingDate, '%1..|%2', Job."Starting Date", 0D);
        if Job."KVSPSAResponsibility Center" <> '' then begin
            AdditionRate.SetRange(ResponsibilityCenter, Job."KVSPSAResponsibility Center");
            if AdditionRate.IsEmpty then
                AdditionRate.SetRange(ResponsibilityCenter, '');
        end else
            AdditionRate.SetRange(ResponsibilityCenter, '');
        if AdditionRate.FindSet(false) then
            repeat
                if not JobAdditionRate.Get(Job."KVSPSAResponsibility Center", JobNo, AdditionRate.AdditionCode, AdditionRate.GeneralProductPostingGroup, AdditionRate.StartingDate) then begin
                    JobAdditionRate := AdditionRate;
                    JobAdditionRate.ResponsibilityCenter := Job."KVSPSAResponsibility Center";
                    JobAdditionRate.JobNo := JobNo;
                    JobAdditionRate.DefaultAdditionPercentage := JobAdditionRate.AdditionPercentage;
                    JobAdditionRate.Insert(true);
                end;
            until AdditionRate.Next() = 0;
        // Wenn Zuständigkeitseinheitenspezifisch nur ein Teil der Zuschläge vorgeschlagen sind, dann fehlen diese bei der Einrichtung
        if Job."KVSPSAResponsibility Center" <> '' then begin
            AdditionRate.SetRange(ResponsibilityCenter, '');
            if AdditionRate.FindSet(false) then
                repeat
                    if not JobAdditionRate.Get(Job."KVSPSAResponsibility Center", JobNo, AdditionRate.AdditionCode, AdditionRate.GeneralProductPostingGroup, AdditionRate.StartingDate) then begin
                        JobAdditionRate := AdditionRate;
                        JobAdditionRate.ResponsibilityCenter := Job."KVSPSAResponsibility Center";
                        JobAdditionRate.JobNo := JobNo;
                        JobAdditionRate.DefaultAdditionPercentage := JobAdditionRate.AdditionPercentage;
                        JobAdditionRate.Insert(true);
                    end;
                until AdditionRate.Next() = 0;
        end;
    end;

    local procedure CalculateAdditionsInForecastDetailLine(var JobForecastDetailLine: Record HISJobForecastDetailLine)
    var
        Item: Record Item;
    begin
        if (JobForecastDetailLine.Type = Enum::KVSPSAJobBudgetLineType::Item) and
           (JobForecastDetailLine."No." <> '')
        then
            Item.Get(JobForecastDetailLine."No.");
        CalculateFields(
          JobForecastDetailLine."Job No.", JobForecastDetailLine.GetGeneralProductPostingGroup(), JobForecastDetailLine."Starting Date", JobForecastDetailLine."Total EAC", Item."Indirect Cost %",
          JobForecastDetailLine.FCOverheadLevel1LCY, JobForecastDetailLine.HISFCOverheadLevel2LCY, JobForecastDetailLine.FCTotalCostWithOhLCY,
          JobForecastDetailLine.FCSalesOverheadLCY, JobForecastDetailLine.FCAdministrationOhLCY, JobForecastDetailLine.FCRiskOverheadLCY, JobForecastDetailLine.FCInterestOverheadLCY);
    end;

    [Obsolete('Move to Rolling Planning', '23.1')]
#pragma warning disable AL0432 // TODO: - Rolling Planning
    local procedure CalculateAdditionsInJobForecastLine(var KVSPSAJobForecastLine: Record "KVSPSAJob Forecast Line")
#pragma warning restore AL0432 // TODO: - Rolling Planning
    begin
        CalculateFields(
          KVSPSAJobForecastLine."Job No.", KVSPSAJobForecastLine.GetGeneralProductPostingGroup(), KVSPSAJobForecastLine."Starting Date", KVSPSAJobForecastLine."Total EAC", 0,
          KVSPSAJobForecastLine.HISFCOverheadLevel1LCY, KVSPSAJobForecastLine.HISFCOverheadLevel2LCY, KVSPSAJobForecastLine.HISFCTotalCostWithOhLCY,
          KVSPSAJobForecastLine.HISFCSalesOverheadLCY, KVSPSAJobForecastLine.HISFCAdministrationOhLCY, KVSPSAJobForecastLine.HISFCRiskOverheadLCY, KVSPSAJobForecastLine.HISFCInterestOverheadLCY);
    end;

    local procedure CalculateAdditionsInPSAJobBudgetLine(var KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line")
    var
        ItemLoc: Record Item;
        UnitCostLCYLoc: Decimal;
    begin
        if (KVSPSAJobBudgetLine.Type = KVSPSAJobBudgetLine.Type::Item) and
           (KVSPSAJobBudgetLine."No." <> '')
        then
            ItemLoc.Get(KVSPSAJobBudgetLine."No.");
        UnitCostLCYLoc := CalculateUnitCostFromDirectCostWithAddition(KVSPSAJobBudgetLine."Direct Unit Cost (LCY)", ItemLoc."Indirect Cost %", KVSPSAJobBudgetLine."Job No.", KVSPSAJobBudgetLine.GetGeneralProductPostingGroup(), KVSPSAJobBudgetLine."Starting Date");
        if KVSPSAJobBudgetLine."Unit Cost (LCY)" <> UnitCostLCYLoc then
            KVSPSAJobBudgetLine.Validate("Unit Cost (LCY)", UnitCostLCYLoc);
    end;

    local procedure CalculateAdditionsInPSAJobPSPLine(var KVSPSAJobPSPLine: Record KVSPSAJobPSPLine)
    begin
        CalculateFields(
          KVSPSAJobPSPLine."Job No.", KVSPSAJobPSPLine.GetGeneralProductPostingGroup(), KVSPSAJobPSPLine."Starting Date", KVSPSAJobPSPLine."Total Cost (LCY)", 0,
          KVSPSAJobPSPLine."HISPSP Overhead Level 1 (LCY)", KVSPSAJobPSPLine."HISPSP Overhead Level 2 (LCY)", KVSPSAJobPSPLine."HISPSPTotalCost with Oh (LCY)",
          KVSPSAJobPSPLine."HISPSP Sales Overhead (LCY)", KVSPSAJobPSPLine."HISPSPAdministration Oh. (LCY)", KVSPSAJobPSPLine."HISPSP Risk Overhead (LCY)", KVSPSAJobPSPLine."HISPSP Interest Overhead (LCY)");
    end;

    local procedure CalculateFields(JobNo: Code[20]; GeneralProductPostingGroup: Code[20]; Date: Date; BaseAmount: Decimal; IndirectCostPercentage: Decimal; var OverheadLevel1: Decimal; var OverheadLevel2: Decimal; var TotalCostIncludingOverhead: Decimal; var SalesOverhead: Decimal; var AdministrationOverhead: Decimal; var RiskOverhead: Decimal; var InterestOverhead: Decimal)
    begin
        if GeneralProductPostingGroup = '' then
            exit;
        GetGLSetup();
        GetAdditionSetup();

        if GlobalAdditionSetup.OverheadLevel1NotInUnitCost then begin
            OverheadLevel1 := BaseAmount * ((IndirectCostPercentage + GetAdditionLevel1(JobNo, GeneralProductPostingGroup, Date, true)) / 100);
            OverheadLevel1 := RoundAddition(OverheadLevel1);

            HandleSalesOverhead(JobNo, GeneralProductPostingGroup, Date, BaseAmount + OverheadLevel1, SalesOverhead);
            HandleAdministrationOverhead(JobNo, GeneralProductPostingGroup, Date, BaseAmount + OverheadLevel1, AdministrationOverhead);
            HandleRiskOverhead(JobNo, GeneralProductPostingGroup, Date, BaseAmount + OverheadLevel1, RiskOverhead);
            HandleInterestOverhead(JobNo, GeneralProductPostingGroup, Date, BaseAmount + OverheadLevel1, InterestOverhead);
            OverheadLevel2 := SalesOverhead + AdministrationOverhead + RiskOverhead + InterestOverhead;
            TotalCostIncludingOverhead := OverheadLevel2 + BaseAmount + OverheadLevel1;
        end else begin
            OverheadLevel1 := BaseAmount - (BaseAmount / (1 + (IndirectCostPercentage + GetAdditionLevel1(JobNo, GeneralProductPostingGroup, Date, false)) / 100));
            OverheadLevel1 := RoundAddition(OverheadLevel1);

            HandleSalesOverhead(JobNo, GeneralProductPostingGroup, Date, BaseAmount, SalesOverhead);
            HandleAdministrationOverhead(JobNo, GeneralProductPostingGroup, Date, BaseAmount, AdministrationOverhead);
            HandleRiskOverhead(JobNo, GeneralProductPostingGroup, Date, BaseAmount, RiskOverhead);
            HandleInterestOverhead(JobNo, GeneralProductPostingGroup, Date, BaseAmount, InterestOverhead);
            OverheadLevel2 := SalesOverhead + AdministrationOverhead + RiskOverhead + InterestOverhead;
            TotalCostIncludingOverhead := OverheadLevel2 + BaseAmount;
        end;
    end;

    local procedure FindAdditionRate(JobNo: Code[20]; AdditionCode: Code[10]; GeneralProductPostingGroup: Code[20]; PostingDate: Date): Decimal
    var
        AdditionRate: Record HISAdditionRate;
        AdditionFound: Boolean;
        Quantity: Integer;
    begin
        if AdditionCode = '' then
            exit(0);

        GetRespFromJob(JobNo);

        AdditionRate.Reset();
        AdditionRate.SetRange(AdditionCode, AdditionCode);
        AdditionRate.SetRange(GeneralProductPostingGroup, GeneralProductPostingGroup);
        AdditionRate.SetFilter(StartingDate, '..%1', PostingDate);
        AdditionRate.SetFilter(EndingDate, '%1..|%2', PostingDate, 0D);
        if JobNo <> '' then begin
            AdditionRate.SetRange(JobNo, JobNo);
            AdditionFound := not AdditionRate.IsEmpty;
        end;
        if not AdditionFound then begin
            AdditionRate.SetRange(JobNo, '');
            if GlobalResponsibilityCenterCode <> '' then begin
                AdditionRate.SetRange(ResponsibilityCenter, GlobalResponsibilityCenterCode);
                AdditionFound := not AdditionRate.IsEmpty;
            end;
            if not AdditionFound then
                AdditionRate.SetRange(ResponsibilityCenter, '');
        end;
        Quantity := AdditionRate.Count;
        if Quantity = 0 then
            exit(0);
        if Quantity > 1 then
            Error(MultipleRatesFoundErr, AdditionRate.GetFilters);
        AdditionRate.FindFirst();
        exit(AdditionRate.AdditionPercentage);
    end;

    local procedure GetAdditionSetup()
    begin
        GlobalAdditionSetup.GetRecordOnce();
    end;

    local procedure GetGLSetup()
    begin
        GlobalGeneralLedgerSetup.GetRecordOnce();
    end;

    local procedure GetRespFromJob(JobNo: Code[20])
    var
        Job: Record Job;
    begin
        if JobNo = '' then begin
            GlobalResponsibilityCenterCode := '';
            exit;
        end;

        Job.Get(JobNo);
        GlobalResponsibilityCenterCode := Job."KVSPSAResponsibility Center";
    end;

    local procedure HandleAdministrationOverhead(JobNo: Code[20]; GeneralProductPostingGroup: Code[20]; PostingDate: Date; BaseAmount: Decimal; var TargetAmount: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNo, GlobalAdditionSetup.AdministrOverheadAddition, GeneralProductPostingGroup, PostingDate);
        TargetAmount := RoundAddition(BaseAmount * RateLoc / 100);
    end;

    local procedure HandleInterestOverhead(JobNo: Code[20]; GeneralProductPostingGroup: Code[20]; PostingDate: Date; BaseAmount: Decimal; var TargetAmount: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNo, GlobalAdditionSetup.InterestOverheadAddition, GeneralProductPostingGroup, PostingDate);
        TargetAmount := RoundAddition(BaseAmount * RateLoc / 100);
    end;

    local procedure HandleRiskOverhead(JobNo: Code[20]; GeneralProductPostingGroup: Code[20]; PostingDate: Date; BaseAmount: Decimal; var TargetAmount: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNo, GlobalAdditionSetup.RiskOverheadAddition, GeneralProductPostingGroup, PostingDate);
        TargetAmount := RoundAddition(BaseAmount * RateLoc / 100);
    end;

    local procedure HandleSalesOverhead(JobNo: Code[20]; GeneralProductPostingGroup: Code[20]; PostingDate: Date; BaseAmount: Decimal; var TargetAmount: Decimal)
    var
        RateLoc: Decimal;
    begin
        RateLoc := FindAdditionRate(JobNo, GlobalAdditionSetup.SalesOverheadAddition, GeneralProductPostingGroup, PostingDate);
        TargetAmount := RoundAddition(BaseAmount * RateLoc / 100);
    end;

    local procedure RoundAddition(BaseValue: Decimal): Decimal
    begin
        exit(Round(BaseValue, GlobalGeneralLedgerSetup."Amount Rounding Precision"));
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

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, OnBeforeInsertEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeInsertPSAJobPSPLine(var Rec: Record KVSPSAJobPSPLine)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInPSAJobPSPLine(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::HISJobForecastDetailLine, OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyForecastDetailLine(var Rec: Record HISJobForecastDetailLine; var xRec: Record HISJobForecastDetailLine)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInForecastDetailLine(Rec);
    end;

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

    [EventSubscriber(ObjectType::Table, Database::Item, OnBeforeValidateEvent, "Overhead Rate", false, false)]
    local procedure ForbidOverheadRateInItem(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    begin
        if Rec."Overhead Rate" <> 0 then
            Error(UnsupportedFieldNotSupportedErr, Rec.FieldCaption("Overhead Rate"));
    end;

    #region KVSPSAFCHistData
#pragma warning disable AL0432
    [EventSubscriber(ObjectType::Table, Database::"KVSPSAFC Hist. Data", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteAdditionEntryAfterDeleteFCHistData(var Rec: Record "KVSPSAFC Hist. Data")
#pragma warning restore AL0432
    begin
        if Rec.IsTemporary then
            exit;

        Rec.DeleteAdditionEntry();
    end;
    #endregion
    #region JobBudgetEntry
    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobBudgetEntryAdd, 'M')]
    local procedure CalculateAdditionsInPSAJobBudgetEntry(var KVSPSAJobBudgetEntry: Record "KVSPSA Job Budget Entry")
    var
        JobBudgetEntryAdd: Record HISJobBudgetEntryAdd;
        Item: Record Item;
        KVSPSAJobBudgetLine: Record "KVSPSA Job Budget Line";
    begin
        KVSPSAJobBudgetLine.Get(KVSPSAJobBudgetEntry."Job No.", KVSPSAJobBudgetEntry."Job Budget Name", KVSPSAJobBudgetEntry."Version No.", KVSPSAJobBudgetEntry."PSP Line No.", KVSPSAJobBudgetEntry."Line No.");
        if (KVSPSAJobBudgetLine.Type = Enum::KVSPSAJobBudgetLineType::Item) and
            (KVSPSAJobBudgetLine."No." <> '')
        then
            Item.Get(KVSPSAJobBudgetLine."No.");

        KVSPSAJobBudgetEntry.GetAdditionEntry(JobBudgetEntryAdd);

        CalculateFields(
          KVSPSAJobBudgetEntry."Job No.", KVSPSAJobBudgetLine.GetGeneralProductPostingGroup(), KVSPSAJobBudgetEntry.Date, KVSPSAJobBudgetEntry."Total Cost (LCY)", Item."Indirect Cost %",
          JobBudgetEntryAdd.OverheadLevel1LCY, JobBudgetEntryAdd.OverheadLevel2LCY, JobBudgetEntryAdd.TotalCostWithOverheadLCY,
          JobBudgetEntryAdd.SalesOverheadLCY, JobBudgetEntryAdd.AdministrationOverheadLCY, JobBudgetEntryAdd.RiskOverheadLCY, JobBudgetEntryAdd.InterestOverheadLCY);

        JobBudgetEntryAdd.Modify(false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteAdditionEntryAfterDeleteJobBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry")
    begin
        if Rec.IsTemporary then
            exit;

        Rec.DeleteAdditionEntry();
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", OnAfterInsertEvent, '', false, false)]
    local procedure CalculateAdditionsAfterInsertPSAJobBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);

        CalculateAdditionsInPSAJobBudgetEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", OnAfterModifyEvent, '', false, false)]
    local procedure CalculateAdditionsAfterModifyPSAJobBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry"; var xRec: Record "KVSPSA Job Budget Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);

        CalculateAdditionsInPSAJobBudgetEntry(Rec);
        JobStatusBudgetModifCheck.CheckUserPermissionBeforeModificationBudgetEntry(Rec, xRec);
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
    #endregion

    #region KVSPSAJobAccountEntry
    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobAccountEntryAdd, 'M')]
    local procedure CalculateAdditionsInKVSPSAJobAccountEntry(var KVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry")
    var
        Item: Record Item;
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        if (KVSPSAJobAccountEntry.Type = Enum::KVSPSAJobAccountEntryType::Item) and
           (KVSPSAJobAccountEntry."No." <> '')
        then
            Item.Get(KVSPSAJobAccountEntry."No.");

        KVSPSAJobAccountEntry.GetAdditionEntry(JobAccountEntryAdd);

        CalculateFields(
            KVSPSAJobAccountEntry."Job No.", KVSPSAJobAccountEntry.GetGeneralProductPostingGroup(), KVSPSAJobAccountEntry.Date, KVSPSAJobAccountEntry."Total Cost (LCY)", Item."Indirect Cost %",
            JobAccountEntryAdd.OverheadLevel1LCY, JobAccountEntryAdd.OverheadLevel2LCY, JobAccountEntryAdd.TotalCostWithOverheadLCY,
            JobAccountEntryAdd.SalesOverheadLCY, JobAccountEntryAdd.AdministrationOverheadLCY, JobAccountEntryAdd.RiskOverheadLCY, JobAccountEntryAdd.InterestOverheadLCY);

        JobAccountEntryAdd.Modify(false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Account Entry", OnAfterInsertEvent, '', false, false)]
    local procedure CalculateAdditionsAfterInsertKVSPSAJobAccountEntry(var Rec: Record "KVSPSA Job Account Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInKVSPSAJobAccountEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Account Entry", OnAfterModifyEvent, '', false, false)]
    local procedure CalculateAdditionsAfterModifyKVSPSAJobAccountEntry(var Rec: Record "KVSPSA Job Account Entry"; var xRec: Record "KVSPSA Job Account Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInKVSPSAJobAccountEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Account Entry", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteAdditionEntryAfterDeleteJobAccountEntry(var Rec: Record "KVSPSA Job Account Entry")
    begin
        if Rec.IsTemporary then
            exit;

        Rec.DeleteAdditionEntry();
    end;
    #endregion

    #region JobLedgerEntry
    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobLedgerEntryAdd, 'M')]
    local procedure CalculateAdditionsInJobLedgerEntry(var JobLedgerEntry: Record "Job Ledger Entry")
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
        Item: Record Item;
    begin
        if (JobLedgerEntry.Type = Enum::"Job Journal Line Type"::Item) and
            (JobLedgerEntry."No." <> '')
        then
            Item.Get(JobLedgerEntry."No.");

        JobLedgerEntry.GetAdditionEntry(JobLedgerEntryAdd);

        CalculateFields(
          JobLedgerEntry."Job No.", JobLedgerEntry."Gen. Prod. Posting Group", JobLedgerEntry."Posting Date", JobLedgerEntry."Total Cost (LCY)", Item."Indirect Cost %",
          JobLedgerEntryAdd.OverheadLevel1LCY, JobLedgerEntryAdd.OverheadLevel2LCY, JobLedgerEntryAdd.TotalCostWithOverheadLCY,
          JobLedgerEntryAdd.SalesOverheadLCY, JobLedgerEntryAdd.AdministrationOverheadLCY, JobLedgerEntryAdd.RiskOverheadLCY, JobLedgerEntryAdd.InterestOverheadLCY);

        JobLedgerEntryAdd.Modify(false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", OnAfterInsertEvent, '', false, false)]
    local procedure CalculateAdditionsAfterInsertJobLedgerEntry(var Rec: Record "Job Ledger Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInJobLedgerEntry(Rec);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteAdditionEntryAfterDeleteJobLedgerEntry(var Rec: Record "Job Ledger Entry")
    begin
        if Rec.IsTemporary then
            exit;

        Rec.DeleteAdditionEntry();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", OnAfterModifyEvent, '', false, false)]
    local procedure CalculateAdditionsAfterModifyJobLedgerEntry(var Rec: Record "Job Ledger Entry"; var xRec: Record "Job Ledger Entry")
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        CalculateAdditionsInJobLedgerEntry(Rec);
    end;
    #endregion
}
