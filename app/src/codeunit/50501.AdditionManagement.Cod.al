codeunit 50501 HISAdditionManagement
{
    Permissions = tabledata HISJobLedgerEntryAdd = rim,
tabledata "KVSPSA Job Budget Entry" = rm;

    var
        GlobalGeneralLedgerSetup: Record "General Ledger Setup";
        GlobalAdditionSetup: Record HISAdditionSetup;
        JobStatusBudgetModifCheck: Codeunit HISJobStatusBudgetModifCheck;
        GlobalResponsibilityCenterCode: Code[10];
        CompanyNotHandledErr: Label 'Writing into other companies is not implemented. Please check, if necessary.';
        MultipleRatesFoundErr: Label 'Multiple addition rates have been found with Filter: %1.';
        UnsupportedFieldNotSupportedErr: Label '%1 %2 must not be used, this is not usable with the addition calculations.';

    var
        GlobalResponsibilityCenterJobNo: Code[20]; // neu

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
                if not JobAdditionRate.Get(Job."KVSPSAResponsibility Center", JobNo, AdditionRate.WorkPackageCode, AdditionRate.AdditionCode, AdditionRate.GeneralProductPostingGroup, AdditionRate.StartingDate) then begin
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
                    if not JobAdditionRate.Get(Job."KVSPSAResponsibility Center", JobNo, AdditionRate.WorkPackageCode, AdditionRate.AdditionCode, AdditionRate.GeneralProductPostingGroup, AdditionRate.StartingDate) then begin
                        JobAdditionRate := AdditionRate;
                        JobAdditionRate.ResponsibilityCenter := Job."KVSPSAResponsibility Center";
                        JobAdditionRate.JobNo := JobNo;
                        JobAdditionRate.DefaultAdditionPercentage := JobAdditionRate.AdditionPercentage;
                        JobAdditionRate.Insert(true);
                    end;
                until AdditionRate.Next() = 0;
        end;
    end;

    local procedure CalculateAdditionsInPSAJobPSPLine(var KVSPSAJobPSPLine: Record KVSPSAJobPSPLine)
    begin
        CalculateFields(
          KVSPSAJobPSPLine."Job No.", KVSPSAJobPSPLine."No.", KVSPSAJobPSPLine.GetGeneralProductPostingGroup(), KVSPSAJobPSPLine."Starting Date", KVSPSAJobPSPLine."Total Cost (LCY)", 0,
          KVSPSAJobPSPLine.HISPSPOverheadLevel1LCY, KVSPSAJobPSPLine.HISPSPOverheadLevel2LCY, KVSPSAJobPSPLine.HISPSPTotalCostWithOhL1LCY, KVSPSAJobPSPLine.HISPSPTotalCostWithOhL2LCY,
          KVSPSAJobPSPLine.HISPSPSalesOverheadLCY, KVSPSAJobPSPLine.HISPSPAdministrationOhLCY, KVSPSAJobPSPLine.HISPSPRiskOverheadLCY, KVSPSAJobPSPLine.HISPSPInterestOverheadLCY);
    end;

    local procedure CalculateFields(JobNo: Code[20]; WorkPackageCode: Code[20]; GeneralProductPostingGroup: Code[20]; Date: Date; BaseAmount: Decimal; IndirectCostPercentage: Decimal; var OverheadLevel1: Decimal; var OverheadLevel2: Decimal; var TotalCostIncludingOverhead1: Decimal; var TotalCostIncludingOverhead2: Decimal; var SalesOverhead: Decimal; var AdministrationOverhead: Decimal; var RiskOverhead: Decimal; var InterestOverhead: Decimal)
    begin
        if GeneralProductPostingGroup = '' then
            exit;
        GetGLSetup();
        GetAdditionSetup();

        OverheadLevel1 := BaseAmount * ((IndirectCostPercentage + GetAdditionLevel1(JobNo, WorkPackageCode, GeneralProductPostingGroup, Date)) / 100);
        OverheadLevel1 := RoundAddition(OverheadLevel1);

        HandleSalesOverhead(JobNo, WorkPackageCode, GeneralProductPostingGroup, Date, BaseAmount + OverheadLevel1, SalesOverhead);
        HandleAdministrationOverhead(JobNo, WorkPackageCode, GeneralProductPostingGroup, Date, BaseAmount + OverheadLevel1, AdministrationOverhead);
        HandleRiskOverhead(JobNo, WorkPackageCode, GeneralProductPostingGroup, Date, BaseAmount + OverheadLevel1, RiskOverhead);
        HandleInterestOverhead(JobNo, WorkPackageCode, GeneralProductPostingGroup, Date, BaseAmount + OverheadLevel1, InterestOverhead);
        TotalCostIncludingOverhead1 := BaseAmount + OverheadLevel1;
        OverheadLevel2 := SalesOverhead + AdministrationOverhead + RiskOverhead + InterestOverhead;
        TotalCostIncludingOverhead2 := OverheadLevel2 + BaseAmount + OverheadLevel1;
    end;

    local procedure GetGLSetup()
    begin
        GlobalGeneralLedgerSetup.GetRecordOnce();
    end;

    local procedure GetRespFromJob(JobNo: Code[20])
    var
        Job: Record Job;

    begin
        // Fix Problem 3a — FindAdditionRate teuer im Hot Path
        if JobNo = GlobalResponsibilityCenterJobNo then
            exit;
        GlobalResponsibilityCenterJobNo := JobNo;
        // End Fix Problem 3a
        if JobNo = '' then begin
            GlobalResponsibilityCenterCode := '';
            exit;
        end;

        Job.Get(JobNo);
        GlobalResponsibilityCenterCode := Job."KVSPSAResponsibility Center";
    end;

    local procedure HandleAdministrationOverhead(JobNo: Code[20]; WorkPackageCode: Code[20]; GeneralProductPostingGroup: Code[20]; PostingDate: Date; BaseAmount: Decimal; var TargetAmount: Decimal)
    var
        AdditionRate: Decimal;
    begin
        AdditionRate := FindAdditionRate(JobNo, GlobalAdditionSetup.AdministrOverheadAddition, WorkPackageCode, GeneralProductPostingGroup, PostingDate);
        TargetAmount := RoundAddition(BaseAmount * AdditionRate / 100);
    end;

    local procedure HandleInterestOverhead(JobNo: Code[20]; WorkPackageCode: Code[20]; GeneralProductPostingGroup: Code[20]; PostingDate: Date; BaseAmount: Decimal; var TargetAmount: Decimal)
    var
        AdditionRate: Decimal;
    begin
        AdditionRate := FindAdditionRate(JobNo, GlobalAdditionSetup.InterestOverheadAddition, WorkPackageCode, GeneralProductPostingGroup, PostingDate);
        TargetAmount := RoundAddition(BaseAmount * AdditionRate / 100);
    end;

    local procedure HandleRiskOverhead(JobNo: Code[20]; WorkPackageCode: Code[20]; GeneralProductPostingGroup: Code[20]; PostingDate: Date; BaseAmount: Decimal; var TargetAmount: Decimal)
    var
        AdditionRate: Decimal;
    begin
        AdditionRate := FindAdditionRate(JobNo, GlobalAdditionSetup.RiskOverheadAddition, WorkPackageCode, GeneralProductPostingGroup, PostingDate);
        TargetAmount := RoundAddition(BaseAmount * AdditionRate / 100);
    end;

    local procedure HandleSalesOverhead(JobNo: Code[20]; WorkPackageCode: Code[20]; GeneralProductPostingGroup: Code[20]; PostingDate: Date; BaseAmount: Decimal; var TargetAmount: Decimal)
    var
        AdditionRate: Decimal;
    begin
        AdditionRate := FindAdditionRate(JobNo, GlobalAdditionSetup.SalesOverheadAddition, WorkPackageCode, GeneralProductPostingGroup, PostingDate);
        TargetAmount := RoundAddition(BaseAmount * AdditionRate / 100);
    end;

    local procedure RoundAddition(BaseValue: Decimal): Decimal
    begin
        exit(Round(BaseValue, GlobalGeneralLedgerSetup."Amount Rounding Precision"));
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

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, OnAfterInsertEvent, '', false, false)]
    local procedure UpdateJobDB1DB2AfterInsertPSAJobPSPLine(var Rec: Record KVSPSAJobPSPLine)
    begin
        if Rec.IsTemporary then
            exit;
        UpdateJobContribMargin(Rec."Job No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, OnBeforeModifyEvent, '', false, false)]
    local procedure CalculateAdditionsBeforeModifyPSAJobPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine)
    begin
        if Rec.IsTemporary then
            exit;

        if Rec.CurrentCompany <> CompanyName then
            Error(CompanyNotHandledErr);
        // Fix Problem 2 — Kein Guard bei OnBeforeModify
        if (Rec."Job No." <> xRec."Job No.") or
            (Rec."No." <> xRec."No.") or
            (Rec."Starting Date" <> xRec."Starting Date") or
            (Rec."Total Cost (LCY)" <> xRec."Total Cost (LCY)") or
            (Rec.GetGeneralProductPostingGroup() <> xRec.GetGeneralProductPostingGroup())
        then
            // End Fix Problem 2
            CalculateAdditionsInPSAJobPSPLine(Rec);
        JobStatusBudgetModifCheck.CheckUserPermissionBeforeModificationPSPLine(Rec, xRec);
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, OnAfterModifyEvent, '', false, false)]
    local procedure UpdateJobDB1DB2AfterModifyPSAJobPSPLine(var Rec: Record KVSPSAJobPSPLine; var xRec: Record KVSPSAJobPSPLine)
    begin
        if Rec.IsTemporary then
            exit;
        UpdateJobContribMargin(Rec."Job No.");
        if xRec."Job No." <> Rec."Job No." then
            UpdateJobContribMargin(xRec."Job No.");
    end;

    [EventSubscriber(ObjectType::Table, Database::KVSPSAJobPSPLine, OnAfterDeleteEvent, '', false, false)]
    local procedure UpdateJobDB1DB2AfterDeletePSAJobPSPLine(var Rec: Record KVSPSAJobPSPLine)
    begin
        if Rec.IsTemporary then
            exit;
        UpdateJobContribMargin(Rec."Job No.");
    end;

    internal procedure UpdateJobContribMargin(JobNo: Code[20])
    var
        Job: Record Job;
        PSPLine: Record KVSPSAJobPSPLine;
        TotalPriceLCY: Decimal;
        TotalCostOhL1LCY: Decimal;
        TotalCostOhL2LCY: Decimal;
        IsHandled: Boolean;
    begin
        if JobNo = '' then
            exit;
        // HOER84-27: the WBS copy suspends the update per line and recalculates once at the end (HISCopyPSPManualSubscribers)
        HISOnBeforeUpdateJobContribMargin(JobNo, IsHandled);
        if IsHandled then
            exit;
        // HOER84-27: Job.Modify fires the global database triggers (change log, Aptean workflow) for every PSP line modification,
        // so the job is only read partially and only modified when DB1/DB2 actually change
        Job.SetLoadFields(HISDB1, HISDB2);
        if not Job.Get(JobNo) then
            exit;

        PSPLine.SetRange("Job No.", JobNo);
        PSPLine.SetRange(Active, true);
        PSPLine.SetRange(Type, PSPLine.Type::"Work Package");
        PSPLine.SetLoadFields("Total Price (LCY)", HISPSPTotalCostWithOhL1LCY, HISPSPTotalCostWithOhL2LCY);
        if PSPLine.FindSet(false) then
            repeat
                TotalPriceLCY += PSPLine."Total Price (LCY)";
                TotalCostOhL1LCY += PSPLine.HISPSPTotalCostWithOhL1LCY;
                TotalCostOhL2LCY += PSPLine.HISPSPTotalCostWithOhL2LCY;
            until PSPLine.Next() = 0;

        if (Job.HISDB1 = TotalPriceLCY - TotalCostOhL1LCY) and (Job.HISDB2 = TotalPriceLCY - TotalCostOhL2LCY) then
            exit;

        Job.HISDB1 := TotalPriceLCY - TotalCostOhL1LCY;
        Job.HISDB2 := TotalPriceLCY - TotalCostOhL2LCY;
        Job.Modify(false);
    end;

    [IntegrationEvent(false, false)]
    local procedure HISOnBeforeUpdateJobContribMargin(JobNo: Code[20]; var IsHandled: Boolean)
    begin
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
            Error(UnsupportedFieldNotSupportedErr, Rec.FieldCaption("Overhead Rate"), '');
    end;
    #region FindingAdditions

    internal procedure GetAdditionLevel1(JobNo: Code[20]; WorkPackageCode: Code[20]; GeneralProductPostingGroup: Code[20]; Date: Date) AdditionInPercentage: Decimal
    begin
        exit(GetAdditionLevel(JobNo, Enum::HISAdditionLevel::LevelOne, WorkPackageCode, GeneralProductPostingGroup, Date));
    end;

    internal procedure GetAdditionLevel2(JobNo: Code[20]; WorkPackageCode: Code[20]; GeneralProductPostingGroup: Code[20]; Date: Date) AddRetValue: Decimal
    begin
        exit(GetAdditionLevel(JobNo, Enum::HISAdditionLevel::LevelTwo, WorkPackageCode, GeneralProductPostingGroup, Date));
    end;

    local procedure FindAdditionRate(JobNo: Code[20]; AdditionCode: Code[10]; WorkPackageCode: Code[20]; GeneralProductPostingGroup: Code[20]; PostingDate: Date): Decimal
    var
        AdditionRate: Record HISAdditionRate;
        AdditionFound: Boolean;
    begin
        if AdditionCode = '' then
            exit(0);

        GetRespFromJob(JobNo);

        // TODO
        AdditionRate.Reset();
        AdditionRate.SetRange(AdditionCode, AdditionCode);
        AdditionRate.SetRange(GeneralProductPostingGroup, GeneralProductPostingGroup);
        AdditionRate.SetFilter(StartingDate, '..%1', PostingDate);
        AdditionRate.SetFilter(EndingDate, '%1..|%2', PostingDate, 0D);
        if WorkPackageCode <> '' then begin
            AdditionRate.SetRange(WorkPackageCode, WorkPackageCode);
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
        end;
        if not AdditionFound then begin
            AdditionRate.SetRange(WorkPackageCode, '');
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
        end;
        if not AdditionRate.FindFirst() then
            exit(0);
        if AdditionRate.Next() <> 0 then
            Error(MultipleRatesFoundErr, AdditionRate.GetFilters);
        exit(AdditionRate.AdditionPercentage);
    end;

    local procedure GetAdditionLevel(JobNo: Code[20]; Level: Enum HISAdditionLevel; WorkPackageCode: Code[20]; GeneralProductPostingGroup: Code[20]; Date: Date) AddRetValue: Decimal
    var
        Addition: Record HISAddition;
    begin
        Addition.Reset();
        Addition.SetRange(Level, Level);
        if not Addition.FindSet(false) then
            exit(0);

        repeat
            AddRetValue := AddRetValue + FindAdditionRate(JobNo, Addition.Code, WorkPackageCode, GeneralProductPostingGroup, Date);
        until Addition.Next() = 0;
        exit(AddRetValue);
    end;

    local procedure GetAdditionSetup()
    begin
        GlobalAdditionSetup.GetRecordOnce();
        GlobalAdditionSetup.TestField(OverheadLevel1NotInUnitCost, true);
    end;
    #endregion FindingAdditions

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
          KVSPSAJobBudgetEntry."Job No.", KVSPSAJobBudgetLine."Work Package Code", KVSPSAJobBudgetLine.GetGeneralProductPostingGroup(), KVSPSAJobBudgetEntry.Date, KVSPSAJobBudgetEntry."Total Cost (LCY)", Item."Indirect Cost %",
          JobBudgetEntryAdd.OverheadLevel1LCY, JobBudgetEntryAdd.OverheadLevel2LCY, JobBudgetEntryAdd.TotalCostWithOhL1LCY, JobBudgetEntryAdd.TotalCostWithOhL2LCY,
          JobBudgetEntryAdd.SalesOverheadLCY, JobBudgetEntryAdd.AdministrationOverheadLCY, JobBudgetEntryAdd.RiskOverheadLCY, JobBudgetEntryAdd.InterestOverheadLCY);

        JobBudgetEntryAdd.Modify(false);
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
        // No., Starting Date, Ending Date, Price, Unit of Masure, Unit Cost
        if not CheckChangesInBudgetLineforAdditionCalculation(Rec, xRec) then
            exit;
        PSAJobBudgetEntryLoc.Reset();
        PSAJobBudgetEntryLoc.SetRange("Job No.", Rec."Job No.");
        PSAJobBudgetEntryLoc.SetRange("Job Budget Name", Rec."Job Budget Name");
        PSAJobBudgetEntryLoc.SetRange("Version No.", Rec."Version No.");
        PSAJobBudgetEntryLoc.SetRange("PSP Line No.", Rec."PSP Line No.");
        PSAJobBudgetEntryLoc.SetRange("Line No.", Rec."Line No.");
        if PSAJobBudgetEntryLoc.FindSet(false) then
            repeat
                CalculateAdditionsInPSAJobBudgetEntry(PSAJobBudgetEntryLoc);
            //PSAJobBudgetEntryLoc.Modify(false);  // Fix problem 1 Doppelte Berechnung
            until PSAJobBudgetEntryLoc.Next() = 0;
    end;

    [EventSubscriber(ObjectType::Table, Database::"KVSPSA Job Budget Entry", OnAfterDeleteEvent, '', false, false)]
    local procedure DeleteAdditionEntryAfterDeleteJobBudgetEntry(var Rec: Record "KVSPSA Job Budget Entry")
    begin
        if Rec.IsTemporary then
            exit;

        Rec.DeleteAdditionEntry();
    end;

    local procedure CheckChangesInBudgetLineforAdditionCalculation(Rec: Record "KVSPSA Job Budget Line"; xRec: Record "KVSPSA Job Budget Line"): Boolean
    begin
        if (Rec.Type = xRec.Type) and
            (Rec."No." = xRec."No.") and
            (Rec."Starting Date" = xRec."Starting Date") and
            (Rec."Ending Date" = xRec."Ending Date") and
            (Rec.Quantity = xRec.Quantity) and
            (Rec."Unit Cost (LCY)" = xRec."Unit Cost (LCY)")
        then
            exit(false)
        else
            exit(true);

    end;
    #endregion

    #region KVSPSAJobAccountEntry
    [InherentPermissions(PermissionObjectType::TableData, Database::HISJobAccountEntryAdd, 'M')]
    local procedure CalculateAdditionsInKVSPSAJobAccountEntry(var KVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry")
    var
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
        Item: Record Item;
    begin
        if (KVSPSAJobAccountEntry.Type = Enum::KVSPSAJobAccountEntryType::Item) and
           (KVSPSAJobAccountEntry."No." <> '')
        then
            Item.Get(KVSPSAJobAccountEntry."No.");

        KVSPSAJobAccountEntry.GetAdditionEntry(JobAccountEntryAdd);

        CalculateFields(
            KVSPSAJobAccountEntry."Job No.", KVSPSAJobAccountEntry."Work Package Code", KVSPSAJobAccountEntry.GetGeneralProductPostingGroup(), KVSPSAJobAccountEntry.Date, KVSPSAJobAccountEntry."Total Cost (LCY)", Item."Indirect Cost %",
            JobAccountEntryAdd.OverheadLevel1LCY, JobAccountEntryAdd.OverheadLevel2LCY, JobAccountEntryAdd.TotalCostWithOhL1LCY, JobAccountEntryAdd.TotalCostWithOhL2LCY,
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
          JobLedgerEntry."Job No.", JobLedgerEntry."KVSPSAWork Package Code", JobLedgerEntry."Gen. Prod. Posting Group", JobLedgerEntry."Posting Date", JobLedgerEntry."Total Cost (LCY)", Item."Indirect Cost %",
          JobLedgerEntryAdd.OverheadLevel1LCY, JobLedgerEntryAdd.OverheadLevel2LCY, JobLedgerEntryAdd.TotalCostWithOhL1LCY, JobLedgerEntryAdd.TotalCostWithOhL2LCY,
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

    [EventSubscriber(ObjectType::Table, Database::"Job Ledger Entry", OnAfterModifyEvent, '', false, false)]
    local procedure CalculateAdditionsAfterModifyJobLedgerEntry(var Rec: Record "Job Ledger Entry"; var xRec: Record "Job Ledger Entry")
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
    #endregion
}
