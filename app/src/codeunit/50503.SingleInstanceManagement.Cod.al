codeunit 50503 HISSingleInstanceManagement
{
    SingleInstance = true;

    var
        AllowUserJobStatusBudgetChange: Boolean;
        CheckAdvOnRecreateSalesLines: Boolean;
        GlobalSanctionStatusIsPending: Boolean;
        SkipDCRecreationPurchLines: Boolean;
        SkipJobChecksForAdditionCalculation: Boolean;
        GlobalGeneralProductPostingGroup: Code[20];
        JobNoSeries: Code[20];
        AllowUserJobStatusBudgetChangeOn: DateTime;
        SkipJobChecksForAdditionCalculationDateTime: DateTime;
        GlobalDescriptionChoice: Enum HISDescriptionChoice;

    internal procedure GetAllowUserJobStatusBudgetChange(): Boolean
    begin
        if AllowUserJobStatusBudgetChangeOn <> 0DT then
            if (CurrentDateTime - AllowUserJobStatusBudgetChangeOn) < 2000 then
                exit(AllowUserJobStatusBudgetChange);
        exit(false);
    end;

    internal procedure GetCheckAdvOnRecreateSalesLines(): Boolean
    begin
        exit(CheckAdvOnRecreateSalesLines);
    end;

    internal procedure GetDecision(): Enum HISDescriptionChoice
    begin
        exit(GlobalDescriptionChoice);
    end;

    internal procedure GetGeneralProductPostingGroupFromJobJournal(): Code[20]
    begin
        exit(GlobalGeneralProductPostingGroup);
    end;

    internal procedure GetJobNoSeries(): Code[20]
    begin
        exit(JobNoSeries);
    end;

    internal procedure GetSkipDCRecreationPurchLines(): Boolean
    begin
        exit(SkipDCRecreationPurchLines);
    end;

    internal procedure GetSkipJobChecksForAdditionCalculation(): Boolean
    begin
        if SkipJobChecksForAdditionCalculationDateTime = 0DT then
            exit(false);
        if CurrentDateTime - SkipJobChecksForAdditionCalculationDateTime < 2000 then  // Active for 2 Seconds, if an error stops batch, the user might enter invalid data
            exit(SkipJobChecksForAdditionCalculation);
        exit(false);
    end;

    internal procedure ResetAllowUserJobStatusBudgetChange()
    begin
        AllowUserJobStatusBudgetChange := false;
        AllowUserJobStatusBudgetChangeOn := 0DT;
    end;

    internal procedure SetAllowUserJobStatusBudgetChange()
    begin
        AllowUserJobStatusBudgetChange := true;
        AllowUserJobStatusBudgetChangeOn := CurrentDateTime;
    end;

    internal procedure SetCheckAdvOnRecreateSalesLines(CheckAdvOnRecreateSalesLineToSet: Boolean)
    begin
        CheckAdvOnRecreateSalesLines := CheckAdvOnRecreateSalesLineToSet;
    end;

    internal procedure SetDecision(NewDescriptionChoice: Enum HISDescriptionChoice)
    begin
        GlobalDescriptionChoice := NewDescriptionChoice;
    end;

    internal procedure SetGeneralProductPostingGroupFromJobJournal(GeneralProductPostingGroup: Code[20])
    begin
        GlobalGeneralProductPostingGroup := GeneralProductPostingGroup;
    end;

    internal procedure SetJobNoSeries(JobNoSeriesToSet: Code[20])
    begin
        JobNoSeries := JobNoSeriesToSet;
    end;

    internal procedure SetSkipDCRecreationPurchLines(SetFlagPar: Boolean)
    begin
        SkipDCRecreationPurchLines := SetFlagPar;
    end;

    internal procedure SetSkipJobChecksForAdditionCalculation(SkipJobChecksForAdditionCalculationPar: Boolean)
    begin
        SkipJobChecksForAdditionCalculation := SkipJobChecksForAdditionCalculationPar;
        if SkipJobChecksForAdditionCalculationPar then
            SkipJobChecksForAdditionCalculationDateTime := CurrentDateTime
        else
            SkipJobChecksForAdditionCalculationDateTime := 0DT;
    end;

    internal procedure SetSanctionCheckSTatusPending(NewStatusIsPending: Boolean)
    begin
        GlobalSanctionStatusIsPending := NewStatusIsPending;
    end;

    internal procedure GetSanctionCheckSTatusPending(): Boolean;
    begin
        exit(GlobalSanctionStatusIsPending);
    end;
}
