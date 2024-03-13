codeunit 50503 "HISSingle Instance Mgt"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-12-10  stw     93           created
    //                         1306         Add SetSkipJobChecksForAdditionCalculation, GetSkipJobChecksForAdditionCalculation
    //                         1523         Add SetSkipDCRecreationPurchLines, GetSkipDCRecreationPurchLines
    // 001 2023-04-27  sk      HOER46-76    new functions: SetCheckAdvOnRecreateSalesLines, GetCheckAdvOnRecreateSalesLines

    SingleInstance = true;

    var
        AllowUserJobStatusBudgetChange: Boolean;
        CheckAdvOnRecreateSalesLines: Boolean;
        SkipDCRecreationPurchLines: Boolean;
        SkipJobChecksForAdditionCalculation: Boolean;
        JobNoSeries: Code[20];
        AllowUserJobStatusBudgetChangeOn: DateTime;
        SkipJobChecksForAdditionCalculationDateTime: DateTime;

    internal procedure SetAllowUserJobStatusBudgetChange()
    begin
        AllowUserJobStatusBudgetChange := true;
        AllowUserJobStatusBudgetChangeOn := CurrentDateTime;
    end;

    internal procedure ResetAllowUserJobStatusBudgetChange()
    begin
        AllowUserJobStatusBudgetChange := false;
        AllowUserJobStatusBudgetChangeOn := 0DT;
    end;

    internal procedure GetAllowUserJobStatusBudgetChange(): Boolean
    begin
        if AllowUserJobStatusBudgetChangeOn <> 0DT then
            if (CurrentDateTime - AllowUserJobStatusBudgetChangeOn) < 2000 then
                exit(AllowUserJobStatusBudgetChange);
        exit(false);
    end;

    internal procedure SetSkipJobChecksForAdditionCalculation(SkipJobChecksForAdditionCalculationPar: Boolean)
    begin
        SkipJobChecksForAdditionCalculation := SkipJobChecksForAdditionCalculationPar;
        if SkipJobChecksForAdditionCalculationPar then
            SkipJobChecksForAdditionCalculationDateTime := CurrentDateTime
        else
            SkipJobChecksForAdditionCalculationDateTime := 0DT;
    end;

    internal procedure GetSkipJobChecksForAdditionCalculation(): Boolean
    begin
        if SkipJobChecksForAdditionCalculationDateTime = 0DT then
            exit(false);
        if CurrentDateTime - SkipJobChecksForAdditionCalculationDateTime < 2000 then  // Active for 2 Seconds, if an error stops batch, the user might enter invalid data
            exit(SkipJobChecksForAdditionCalculation);
        exit(false);
    end;

    internal procedure SetSkipDCRecreationPurchLines(SetFlagPar: Boolean)
    begin
        SkipDCRecreationPurchLines := SetFlagPar;
    end;

    internal procedure GetSkipDCRecreationPurchLines(): Boolean
    begin
        exit(SkipDCRecreationPurchLines);
    end;

    internal procedure SetJobNoSeries(JobNoSeriesToSet: Code[20])
    begin
        JobNoSeries := JobNoSeriesToSet;
    end;

    internal procedure GetJobNoSeries(): Code[20]
    begin
        exit(JobNoSeries);
    end;

    internal procedure SetCheckAdvOnRecreateSalesLines(CheckAdvOnRecreateSalesLineToSet: Boolean)
    begin
        // Start kvs001.sk
        CheckAdvOnRecreateSalesLines := CheckAdvOnRecreateSalesLineToSet;
        // Stop kvs001.sk
    end;

    internal procedure GetCheckAdvOnRecreateSalesLines(): Boolean
    begin
        // Start kvs001.sk
        exit(CheckAdvOnRecreateSalesLines);
        // Stop kvs001.sk
    end;
}
