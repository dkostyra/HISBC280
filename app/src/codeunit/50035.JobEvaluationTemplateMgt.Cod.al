codeunit 50035 HISJobEvaluationTemplateMgt
{
    var
        FilterMustBeTransferredToAdditionEntryMsg: Label 'There is a filter on %1 with filter group %3, which has not been transferred to the addition entry: %2. (See Codeunit 50035)';

    local procedure CalcCommitment(var KVSPSAJobAccount: Record "KVSPSAJob Account"; var KVSPSAJobEvaluationTemplateLi: Record KVSPSAJobEvaluationTemplateLi) ColValue: Decimal;
    begin
        ColValue := 0;

        KVSPSAJobEvaluationTemplateLi.CopyFilter("Date Filter", KVSPSAJobAccount."Date Filter");
        KVSPSAJobAccount.SetFilter("Job Filter", KVSPSAJobEvaluationTemplateLi."Job No.");
        KVSPSAJobAccount.SetAutoCalcFields("Commitment (LCY)");
        if KVSPSAJobAccount.FindSet(false) then
            repeat
                ColValue := ColValue + KVSPSAJobAccount."Commitment (LCY)";
            until KVSPSAJobAccount.Next() = 0;

        exit(ColValue);
    end;

    local procedure CalcForecast(var KVSPSAJobEvaluationTemplateLi: Record KVSPSAJobEvaluationTemplateLi) ColValue: Decimal;
    var
        KVSPSAJobPSPLine: Record KVSPSAJobPSPLine;
        FCAmount: Decimal;
    begin
        ColValue := 0;
        FCAmount := 0;

        KVSPSAJobPSPLine.Reset();
        KVSPSAJobPSPLine.SetRange("Job No.", KVSPSAJobEvaluationTemplateLi."Job No.");
        KVSPSAJobPSPLine.SetRange(Active, true);
        KVSPSAJobPSPLine.SetRange(Type, KVSPSAJobPSPLine.Type::"Work Package");
        KVSPSAJobPSPLine.CalcSums(HISTotalCostLCYFC, HISTotalPriceLCYFC);
        if not KVSPSAJobEvaluationTemplateLi.Costline then
            FCAmount := KVSPSAJobPSPLine.HISTotalPriceLCYFC
        else
            FCAmount := KVSPSAJobPSPLine.HISTotalCostLCYFC;

        ColValue := FCAmount;
    end;

    local procedure CalcNotInvRes(var KVSPSAJobAccount: Record "KVSPSAJob Account"; var KVSPSAJobEvaluationTemplateLi: Record KVSPSAJobEvaluationTemplateLi; StartDate: Date; EndDate: Date) ColValue: Decimal;
    var
        JobLedgerEntry: Record "Job Ledger Entry";
        Resource: Record Resource;
        i: Integer;
        NewFilterToken: Text;
        JobAccountFilter, ResFilter : TextBuilder;
    begin
        ColValue := 0;

        i := 1;
        Resource.Reset();
        Resource.SetRange(KVSPSAExternal, true);
        Resource.SetRange("KVSPSAUse Purch. Inv. Ledger", true);
        if Resource.FindSet() then
            repeat
                if i = 1 then
                    ResFilter.Append(Resource."No.")
                else
                    ResFilter.Append('|' + Resource."No.");
                i := i + 1;
            until Resource.Next() = 0;

        i := 1;
        NewFilterToken := '';
        if KVSPSAJobAccount.FindSet() then
            repeat
                if KVSPSAJobAccount.Totaling = '' then
                    NewFilterToken := KVSPSAJobAccount."No."
                else
                    NewFilterToken := KVSPSAJobAccount.Totaling;

                if i = 1 then
                    JobAccountFilter.Append(NewFilterToken)
                else
                    JobAccountFilter.Append('|' + NewFilterToken);
                i := i + 1;
            until KVSPSAJobAccount.Next() = 0;

        JobLedgerEntry.SetCurrentKey("Job No.", "Entry Type", "KVSPSAJob Account No.", Type, "Posting Date");
        JobLedgerEntry.FilterGroup(2);
        JobLedgerEntry.SetFilter("Job No.", KVSPSAJobEvaluationTemplateLi."Job No.");
        JobLedgerEntry.FilterGroup(0);
        JobLedgerEntry.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Usage);
        JobLedgerEntry.SetFilter("KVSPSAJob Account No.", JobAccountFilter.ToText());
        JobLedgerEntry.SetRange(JobLedgerEntry."Posting Date", StartDate, EndDate);
        JobLedgerEntry.SetRange(Type, Enum::"Job Journal Line Type"::Resource);
        JobLedgerEntry.SetFilter("No.", ResFilter.ToText());
        JobLedgerEntry.SetRange(KVSPSAPostPurchInvLedgEntry, 0);
        JobLedgerEntry.SetRange("KVSPSAAdd. Purch. Entry Link", 0);
        JobLedgerEntry.SetRange(KVSPSAAddPurchValueEntryLink, 0);

        if JobLedgerEntry.FindSet(false) then
            repeat
                ColValue := ColValue + (JobLedgerEntry.Quantity * JobLedgerEntry."Direct Unit Cost (LCY)");
            until JobLedgerEntry.Next() = 0;

        exit(ColValue);
    end;

    local procedure CalcRecNotInv(var KVSPSAJobAccount: Record "KVSPSAJob Account"; var KVSPSAJobEvaluationTemplateLi: Record KVSPSAJobEvaluationTemplateLi) ColValue: Decimal;
    begin
        ColValue := 0;

        KVSPSAJobEvaluationTemplateLi.CopyFilter("Date Filter", KVSPSAJobAccount."Date Filter");
        KVSPSAJobAccount.SetFilter("Job Filter", KVSPSAJobEvaluationTemplateLi."Job No.");
        KVSPSAJobAccount.SetAutoCalcFields("HISAmt. Rcd. Not Inv. (LCY)");
        if KVSPSAJobAccount.FindSet(false) then
            repeat
                ColValue := ColValue + KVSPSAJobAccount."HISAmt. Rcd. Not Inv. (LCY)";
            until KVSPSAJobAccount.Next() = 0;
        exit(ColValue);
    end;

    local procedure CheckFilters(var CopyForCheckingFiltersJobLedgerEntry: Record "Job Ledger Entry"; FilterGroupNumber: Integer)
    begin
        CopyForCheckingFiltersJobLedgerEntry.FilterGroup := FilterGroupNumber;
        if CopyForCheckingFiltersJobLedgerEntry.GetFilters <> '' then
            Message(FilterMustBeTransferredToAdditionEntryMsg, CopyForCheckingFiltersJobLedgerEntry.TableCaption, CopyForCheckingFiltersJobLedgerEntry.GetFilters, FilterGroupNumber);
        CopyForCheckingFiltersJobLedgerEntry.FilterGroup := 0;
    end;

    local procedure CopyFiltersFromJobAccountEntryToJobAccountEntryAdd(var KVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry"; var JobAccountEntryAdd: Record HISJobAccountEntryAdd)
    var
        CopyForCheckingFiltersKVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry";
    begin
        KVSPSAJobAccountEntry.CopyFilter(Active, JobAccountEntryAdd.Active);
        KVSPSAJobAccountEntry.CopyFilter("Job Account No.", JobAccountEntryAdd.JobAccountNo);
        KVSPSAJobAccountEntry.CopyFilter("Sales Job Account No.", JobAccountEntryAdd.SalesJobAccountNo);
        KVSPSAJobAccountEntry.CopyFilter(Date, JobAccountEntryAdd.Date);
        KVSPSAJobAccountEntry.CopyFilter("Job No.", JobAccountEntryAdd.JobNo);
        KVSPSAJobAccountEntry.FilterGroup := 2;
        JobAccountEntryAdd.FilterGroup := 2;
        KVSPSAJobAccountEntry.CopyFilter("Job No.", JobAccountEntryAdd.JobNo);
        KVSPSAJobAccountEntry.FilterGroup := 0;
        JobAccountEntryAdd.FilterGroup := 0;

        CopyForCheckingFiltersKVSPSAJobAccountEntry.Copy(KVSPSAJobAccountEntry);
        CopyForCheckingFiltersKVSPSAJobAccountEntry.SetRange(Active);
        CopyForCheckingFiltersKVSPSAJobAccountEntry.SetRange("Job Account No.");
        CopyForCheckingFiltersKVSPSAJobAccountEntry.SetRange("Sales Job Account No.");
        CopyForCheckingFiltersKVSPSAJobAccountEntry.SetRange("Date");
        CopyForCheckingFiltersKVSPSAJobAccountEntry.SetRange("Job No.");
        if CopyForCheckingFiltersKVSPSAJobAccountEntry.GetFilters <> '' then
            Message(FilterMustBeTransferredToAdditionEntryMsg, CopyForCheckingFiltersKVSPSAJobAccountEntry.TableCaption, CopyForCheckingFiltersKVSPSAJobAccountEntry.GetFilters, 0);
    end;

    local procedure CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(var JobLedgerEntry: Record "Job Ledger Entry"; var JobLedgerEntryAdd: Record HISJobLedgerEntryAdd)
    var
        CopyForCheckingFiltersJobLedgerEntry: Record "Job Ledger Entry";
    begin
        JobLedgerEntry.CopyFilter("Job No.", JobLedgerEntryAdd.JobNo);
        JobLedgerEntry.FilterGroup := 2;
        JobLedgerEntryAdd.FilterGroup := 2;
        JobLedgerEntry.CopyFilter("Job No.", JobLedgerEntryAdd.JobNo);
        JobLedgerEntryAdd.FilterGroup := 0;
        JobLedgerEntry.FilterGroup := 0;
        JobLedgerEntry.CopyFilter("Entry Type", JobLedgerEntryAdd.EntryType);
        JobLedgerEntry.CopyFilter("Posting Date", JobLedgerEntryAdd.PostingDate);
        JobLedgerEntry.CopyFilter("KVSPSAJob Account No.", JobLedgerEntryAdd.JobAccountNo);
        JobLedgerEntry.CopyFilter("KVSADVDeposit Code", JobLedgerEntryAdd.ADVDepositCode);

        CopyForCheckingFiltersJobLedgerEntry.Copy(JobLedgerEntry);
        CopyForCheckingFiltersJobLedgerEntry.SetRange("Job No.");
        CopyForCheckingFiltersJobLedgerEntry.FilterGroup := 2;
        CopyForCheckingFiltersJobLedgerEntry.SetRange("Job No.");
        CopyForCheckingFiltersJobLedgerEntry.FilterGroup := 0;
        CopyForCheckingFiltersJobLedgerEntry.SetRange("Entry Type");
        CopyForCheckingFiltersJobLedgerEntry.SetRange("Posting Date");
        CopyForCheckingFiltersJobLedgerEntry.SetRange("KVSPSAJob Account No.");
        CopyForCheckingFiltersJobLedgerEntry.SetRange("KVSADVDeposit Code");

        CheckFilters(CopyForCheckingFiltersJobLedgerEntry, 0);
        CheckFilters(CopyForCheckingFiltersJobLedgerEntry, 2);
    end;

    local procedure GetTotalCostWithAdditionTypeJobAccountEntry(var KVSPSAJobEvaluationTemplateLi: Record KVSPSAJobEvaluationTemplateLi; var KVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry"): Decimal;
    var
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        CopyFiltersFromJobAccountEntryToJobAccountEntryAdd(KVSPSAJobAccountEntry, JobAccountEntryAdd);
        case KVSPSAJobEvaluationTemplateLi."HISAddition Type" of
            Enum::HISAdditionType::Normal:
                begin
                    KVSPSAJobAccountEntry.CalcSums("Total Cost (LCY)");
                    exit(KVSPSAJobAccountEntry."Total Cost (LCY)");
                end;
            Enum::HISAdditionType::OnlyLevel1:
                begin
                    JobAccountEntryAdd.CalcSums(OverheadLevel1LCY);
                    exit(JobAccountEntryAdd.OverheadLevel1LCY);
                end;
            Enum::HISAdditionType::Administration:
                begin
                    JobAccountEntryAdd.CalcSums(AdministrationOverheadLCY);
                    exit(JobAccountEntryAdd.AdministrationOverheadLCY);
                end;
            Enum::HISAdditionType::Sales:
                begin
                    JobAccountEntryAdd.CalcSums(SalesOverheadLCY);
                    exit(JobAccountEntryAdd.SalesOverheadLCY);
                end;
            Enum::HISAdditionType::Risk:
                begin
                    JobAccountEntryAdd.CalcSums(RiskOverheadLCY);
                    exit(JobAccountEntryAdd.RiskOverheadLCY);
                end;
            Enum::HISAdditionType::Interest:
                begin
                    JobAccountEntryAdd.CalcSums(InterestOverheadLCY);
                    exit(JobAccountEntryAdd.InterestOverheadLCY);
                end;
            Enum::HISAdditionType::OnlyLevel2:
                begin
                    JobAccountEntryAdd.CalcSums(OverheadLevel2LCY);
                    exit(JobAccountEntryAdd.OverheadLevel2LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel1:
                begin
                    JobAccountEntryAdd.CalcSums(TotalCostWithOhL1LCY);
                    exit(JobAccountEntryAdd.TotalCostWithOhL1LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel2:
                begin
                    JobAccountEntryAdd.CalcSums(TotalCostWithOhL2LCY);
                    exit(JobAccountEntryAdd.TotalCostWithOhL2LCY);
                end;
            else
                KVSPSAJobEvaluationTemplateLi.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalCostWithAdditionTypeJobLedgerEntry(var KVSPSAJobEvaluationTemplateLine: Record KVSPSAJobEvaluationTemplateLi; var JobLedgerEntry: Record "Job Ledger Entry"): Decimal;
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLedgerEntry.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Usage);

        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd);

        case KVSPSAJobEvaluationTemplateLine."HISAddition Type" of
            Enum::HISAdditionType::Normal:
                begin
                    JobLedgerEntry.CalcSums("Total Cost (LCY)");
                    exit(JobLedgerEntry."Total Cost (LCY)");
                end;
            Enum::HISAdditionType::OnlyLevel1:
                begin
                    JobLedgerEntryAdd.CalcSums(OverheadLevel1LCY);
                    exit(JobLedgerEntryAdd.OverheadLevel1LCY);
                end;
            Enum::HISAdditionType::Administration:
                begin
                    JobLedgerEntryAdd.CalcSums(AdministrationOverheadLCY);
                    exit(JobLedgerEntryAdd.AdministrationOverheadLCY);
                end;
            Enum::HISAdditionType::Sales:
                begin
                    JobLedgerEntryAdd.CalcSums(SalesOverheadLCY);
                    exit(JobLedgerEntryAdd.SalesOverheadLCY);
                end;
            Enum::HISAdditionType::Risk:
                begin
                    JobLedgerEntryAdd.CalcSums(RiskOverheadLCY);
                    exit(JobLedgerEntryAdd.RiskOverheadLCY);
                end;
            Enum::HISAdditionType::Interest:
                begin
                    JobLedgerEntryAdd.CalcSums(InterestOverheadLCY);
                    exit(JobLedgerEntryAdd.InterestOverheadLCY);
                end;
            Enum::HISAdditionType::OnlyLevel2:
                begin
                    JobLedgerEntryAdd.CalcSums(OverheadLevel2LCY);
                    exit(JobLedgerEntryAdd.OverheadLevel2LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel1:
                begin
                    JobLedgerEntryAdd.CalcSums(TotalCostWithOhL1LCY);
                    exit(JobLedgerEntryAdd.TotalCostWithOhL1LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel2:
                begin
                    JobLedgerEntryAdd.CalcSums(TotalCostWithOhL2LCY);
                    exit(JobLedgerEntryAdd.TotalCostWithOhL2LCY);
                end;
            else
                KVSPSAJobEvaluationTemplateLine.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalPriceWithAdditionTypeJobAccountEntry(var KVSPSAJobEvaluationTemplateLi: Record KVSPSAJobEvaluationTemplateLi; var KVSPSAJobAccountEntry: Record "KVSPSA Job Account Entry"): Decimal;
    var
        JobAccountEntryAdd: Record HISJobAccountEntryAdd;
    begin
        CopyFiltersFromJobAccountEntryToJobAccountEntryAdd(KVSPSAJobAccountEntry, JobAccountEntryAdd);
        case KVSPSAJobEvaluationTemplateLi."HISAddition Type" of
            Enum::HISAdditionType::Normal:
                begin
                    KVSPSAJobAccountEntry.CalcSums("Total Price (LCY)");
                    exit(KVSPSAJobAccountEntry."Total Price (LCY)");
                end;
            Enum::HISAdditionType::OnlyLevel1:
                begin
                    JobAccountEntryAdd.CalcSums(OverheadLevel1LCY);
                    exit(JobAccountEntryAdd.OverheadLevel1LCY);
                end;
            Enum::HISAdditionType::Administration:
                begin
                    JobAccountEntryAdd.CalcSums(AdministrationOverheadLCY);
                    exit(JobAccountEntryAdd.AdministrationOverheadLCY);
                end;
            Enum::HISAdditionType::Sales:
                begin
                    JobAccountEntryAdd.CalcSums(SalesOverheadLCY);
                    exit(JobAccountEntryAdd.SalesOverheadLCY);
                end;
            Enum::HISAdditionType::Risk:
                begin
                    JobAccountEntryAdd.CalcSums(RiskOverheadLCY);
                    exit(JobAccountEntryAdd.RiskOverheadLCY);
                end;
            Enum::HISAdditionType::Interest:
                begin
                    JobAccountEntryAdd.CalcSums(InterestOverheadLCY);
                    exit(JobAccountEntryAdd.InterestOverheadLCY);
                end;
            Enum::HISAdditionType::OnlyLevel2:
                begin
                    JobAccountEntryAdd.CalcSums(OverheadLevel2LCY);
                    exit(JobAccountEntryAdd.OverheadLevel2LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel1:
                begin
                    JobAccountEntryAdd.CalcSums(TotalCostWithOhL1LCY);
                    exit(JobAccountEntryAdd.TotalCostWithOhL1LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel2:
                begin
                    JobAccountEntryAdd.CalcSums(TotalCostWithOhL2LCY);
                    exit(JobAccountEntryAdd.TotalCostWithOhL2LCY);
                end;
            else
                KVSPSAJobEvaluationTemplateLi.FieldError("HISAddition Type");
        end;
    end;

    local procedure GetTotalPriceWithAdditionTypeJobLedgerEntry(var KVSPSAJobEvaluationTemplateLi: Record KVSPSAJobEvaluationTemplateLi; var JobLedgerEntry: Record "Job Ledger Entry"): Decimal;
    var
        JobLedgerEntryAdd: Record HISJobLedgerEntryAdd;
    begin
        JobLedgerEntry.SetRange("Entry Type", Enum::"Job Journal Line Entry Type"::Sale);

        CopyFiltersFromJobLedgerEntryToJobLEdgerEntryAdd(JobLedgerEntry, JobLedgerEntryAdd);

        case KVSPSAJobEvaluationTemplateLi."HISAddition Type" of
            Enum::HISAdditionType::Normal:
                begin
                    JobLedgerEntry.CalcSums("Line Amount (LCY)");
                    exit(JobLedgerEntry."Line Amount (LCY)");
                end;
            Enum::HISAdditionType::OnlyLevel1:
                begin
                    JobLedgerEntryAdd.CalcSums(OverheadLevel1LCY);
                    exit(JobLedgerEntryAdd.OverheadLevel1LCY);
                end;
            Enum::HISAdditionType::Administration:
                begin
                    JobLedgerEntryAdd.CalcSums(AdministrationOverheadLCY);
                    exit(JobLedgerEntryAdd.AdministrationOverheadLCY);
                end;
            Enum::HISAdditionType::Sales:
                begin
                    JobLedgerEntryAdd.CalcSums(SalesOverheadLCY);
                    exit(JobLedgerEntryAdd.SalesOverheadLCY);
                end;
            Enum::HISAdditionType::Risk:
                begin
                    JobLedgerEntryAdd.CalcSums(RiskOverheadLCY);
                    exit(JobLedgerEntryAdd.RiskOverheadLCY);
                end;
            Enum::HISAdditionType::Interest:
                begin
                    JobLedgerEntryAdd.CalcSums(InterestOverheadLCY);
                    exit(JobLedgerEntryAdd.InterestOverheadLCY);
                end;
            Enum::HISAdditionType::OnlyLevel2:
                begin
                    JobLedgerEntryAdd.CalcSums(OverheadLevel2LCY);
                    exit(JobLedgerEntryAdd.OverheadLevel2LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel1:
                begin
                    JobLedgerEntryAdd.CalcSums(TotalCostWithOhL1LCY);
                    exit(JobLedgerEntryAdd.TotalCostWithOhL1LCY);
                end;
            Enum::HISAdditionType::TotalWithLevel2:
                begin
                    JobLedgerEntryAdd.CalcSums(TotalCostWithOhL2LCY);
                    exit(JobLedgerEntryAdd.TotalCostWithOhL2LCY);
                end;
            else
                KVSPSAJobEvaluationTemplateLi.FieldError("HISAddition Type");
        end;
    end;

    local procedure SetJobAccRowFilters(var KVSPSAJobAccount: Record "KVSPSAJob Account"; var KVSPSAJobEvaluationTemplateLi: Record KVSPSAJobEvaluationTemplateLi)
    var
        TotalingKVSPSAJobAccount: Record "KVSPSAJob Account";
    begin
        case KVSPSAJobEvaluationTemplateLi.TotalingType of
            Enum::KVSPSAJobEvalTotalingType::Account:
                begin
                    KVSPSAJobAccount.SetFilter("No.", KVSPSAJobEvaluationTemplateLi.Totaling);
                    KVSPSAJobAccount.SetRange("Account Type", Enum::"G/L Account Type"::Posting);
                end;
            Enum::KVSPSAJobEvalTotalingType::TotalAccounts:
                begin
                    TotalingKVSPSAJobAccount.Get(CopyStr(KVSPSAJobEvaluationTemplateLi.Totaling, 1, MaxStrLen(TotalingKVSPSAJobAccount."No.")));
                    KVSPSAJobAccount.SetFilter("No.", TotalingKVSPSAJobAccount.Totaling);
                    KVSPSAJobAccount.SetRange("Account Type", Enum::"G/L Account Type"::Posting);
                end;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobEvaluationTemplateMgt, KVSPSAOnAfterCalculatedColValueBeforeTraceCalculationInCalcJob, '', false, false)]
    local procedure CalcWithAdditionOnCalcJob(var JobEvaluationTemplateLine: Record KVSPSAJobEvaluationTemplateLi; var JobLedgerEntry: Record "Job Ledger Entry"; EvaluationBook: Record "KVSPSAEvaluation Book"; var AmountFieldNo: Integer; var ColValue: Decimal)
    begin
        if JobEvaluationTemplateLine.Costline then begin
            case EvaluationBook."Activation Method" of
                Enum::KVSPSAActivationMethodField::Costs:
                    ColValue := GetTotalCostWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
                Enum::KVSPSAActivationMethodField::Prices, Enum::KVSPSAActivationMethodField::"HGB-Costs":
                    exit;
                else
                    ColValue := GetTotalCostWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
            end;
            if JobEvaluationTemplateLine."Use Unit Costs" then
                ColValue := GetTotalCostWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
        end;
        if not JobEvaluationTemplateLine.Costline then
            ColValue := -GetTotalPriceWithAdditionTypeJobLedgerEntry(JobEvaluationTemplateLine, JobLedgerEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobEvaluationTemplateMgt, KVSPSAOnAfterCalculatedColValueBeforeTraceCalculationInCalcJobAcc, '', false, false)]
    local procedure CalcWithAdditionOnCalcJobAcc(var JobEvaluationTemplateLine: Record KVSPSAJobEvaluationTemplateLi; var JobAccountEntry: Record "KVSPSA Job Account Entry"; EvaluationBook: Record "KVSPSAEvaluation Book"; var AmountFieldNo: Integer; var ColValue: Decimal)
    begin
        if JobEvaluationTemplateLine."Use Unit Costs" then
            ColValue := GetTotalCostWithAdditionTypeJobAccountEntry(JobEvaluationTemplateLine, JobAccountEntry)
        else
            ColValue := GetTotalPriceWithAdditionTypeJobAccountEntry(JobEvaluationTemplateLine, JobAccountEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::KVSPSAJobEvaluationTemplateMgt, KVSPSAOnElseCalcCellValueSourceType, '', false, false)]
    local procedure HandleNewHISSourceTablesKVSPSAOnElseCalcCellValueSourceType(var JobEvaluationTemplateLine: Record KVSPSAJobEvaluationTemplateLi; var JobAccount: Record "KVSPSAJob Account"; StartDate: Date; EndDate: Date; var Result: Decimal)
    begin
        SetJobAccRowFilters(JobAccount, JobEvaluationTemplateLine);
        case JobEvaluationTemplateLine.SourceTable of
            Enum::KVSPSAEvalTemplSourceTableType::HISCommitment:
                Result := Result + CalcCommitment(JobAccount, JobEvaluationTemplateLine);
            Enum::KVSPSAEvalTemplSourceTableType::HISReceivedNotInvoiced:
                Result := Result + CalcRecNotInv(JobAccount, JobEvaluationTemplateLine);
            Enum::KVSPSAEvalTemplSourceTableType::HISNotInvoicedResource:
                Result := Result + CalcNotInvRes(JobAccount, JobEvaluationTemplateLine, StartDate, EndDate);
            Enum::KVSPSAEvalTemplSourceTableType::HISForecast:
                Result := Result + CalcForecast(JobEvaluationTemplateLine);
        end;
    end;

    [EventSubscriber(ObjectType::Report, Report::KVSPSACreateJobEvaluatTemplate, KVSPSAOnBeforeInsertJobEvaluationTemplateLine, '', false, false)]
    local procedure TransferAdditionTypeOnBeforeInsertJobEvaluationTemplateLine(EvaluationTemplate: Record "KVSPSAEvaluation Template"; var JobEvaluationTemplateLine: Record KVSPSAJobEvaluationTemplateLi)
    begin
        JobEvaluationTemplateLine."HISAddition Type" := EvaluationTemplate."HISAddition Type";
    end;
}