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

    trigger OnRun()
    begin
    end;

    var
        AllowUserJobStatusBudgetChange: Boolean;
        AllowUserJobStatusBudgetChangeOn: DateTime;
        SkipJobChecksForAdditionCalculation: Boolean;
        SkipJobChecksForAdditionCalculationDateTime: DateTime;
        SkipDCRecreationPurchLines: Boolean;
        JobNoSeries: Code[20];
        CheckAdvOnRecreateSalesLines: Boolean;

    [Scope('Internal')]
    procedure SetAllowUserJobStatusBudgetChange()
    begin
        AllowUserJobStatusBudgetChange := true;
        AllowUserJobStatusBudgetChangeOn := CurrentDateTime;
    end;

    [Scope('Internal')]
    procedure ResetAllowUserJobStatusBudgetChange()
    begin
        AllowUserJobStatusBudgetChange := false;
        AllowUserJobStatusBudgetChangeOn := 0DT;
    end;

    [Scope('Internal')]
    procedure GetAllowUserJobStatusBudgetChange(): Boolean
    begin
        if AllowUserJobStatusBudgetChangeOn <> 0DT then begin
            if (CurrentDateTime - AllowUserJobStatusBudgetChangeOn) < 2000 then begin
                exit(AllowUserJobStatusBudgetChange);
            end;
        end;
        exit(false);
    end;

    [Scope('Internal')]
    procedure SetSkipJobChecksForAdditionCalculation(SkipJobChecksForAdditionCalculationPar: Boolean)
    begin
        SkipJobChecksForAdditionCalculation := SkipJobChecksForAdditionCalculationPar;
        if SkipJobChecksForAdditionCalculationPar then begin
            SkipJobChecksForAdditionCalculationDateTime := CurrentDateTime;
        end else begin
            SkipJobChecksForAdditionCalculationDateTime := 0DT;
        end;
    end;

    [Scope('Internal')]
    procedure GetSkipJobChecksForAdditionCalculation(): Boolean
    begin
        if SkipJobChecksForAdditionCalculationDateTime = 0DT then begin
            exit(false);
        end;
        if CurrentDateTime - SkipJobChecksForAdditionCalculationDateTime < 2000 then begin // Active for 2 Seconds, if an error stops batch, the user might enter invalid data
            exit(SkipJobChecksForAdditionCalculation);
        end;
        exit(false);
    end;

    [Scope('Internal')]
    procedure SetSkipDCRecreationPurchLines(SetFlagPar: Boolean)
    begin
        SkipDCRecreationPurchLines := SetFlagPar;
    end;

    [Scope('Internal')]
    procedure GetSkipDCRecreationPurchLines(): Boolean
    begin
        exit(SkipDCRecreationPurchLines);
    end;

    [Scope('Internal')]
    procedure SetJobNoSeries(JobNoSeriesToSet: Code[20])
    begin
        JobNoSeries := JobNoSeriesToSet;
    end;

    [Scope('Internal')]
    procedure GetJobNoSeries(): Code[20]
    begin
        exit(JobNoSeries);
    end;

    [Scope('Internal')]
    procedure SetCheckAdvOnRecreateSalesLines(CheckAdvOnRecreateSalesLineToSet: Boolean)
    begin
        // Start kvs001.sk
        CheckAdvOnRecreateSalesLines := CheckAdvOnRecreateSalesLineToSet;
        // Stop kvs001.sk
    end;

    [Scope('Internal')]
    procedure GetCheckAdvOnRecreateSalesLines(): Boolean
    begin
        // Start kvs001.sk
        exit(CheckAdvOnRecreateSalesLines);
        // Stop kvs001.sk
    end;
}

