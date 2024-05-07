codeunit 50047 HISTVTimeCalculations
{
    var
        EmployeeT: Record EmployeeTVX;
        ResNo: Code[20];
        FilterFromToRangeTok: Label '%1..%2', Locked = true;

    internal procedure GetHolidayAdded(ResNoPar: Code[20]; StartingDatePar: Date; EndingDatePar: Date): Decimal;
    begin
        GetEmployeeFromResource(ResNoPar);
        CheckDate(StartingDatePar, true);
        CheckDate(EndingDatePar, false);
        exit(
          GetHolidayEndingBalance(ResNoPar, EndingDatePar) -
          GetHolidayStartingBalance(ResNoPar, StartingDatePar) +
          GetHolidayUsed(ResNoPar, StartingDatePar, EndingDatePar));
    end;

    internal procedure GetHolidayBalance(ResNoPar: Code[20]; DatePar: Date): Decimal;
    var
        StandardServicesTVX: Codeunit StandardServicesTVX;
    begin
        GetEmployeeFromResource(ResNoPar);
        CheckDate(DatePar, false);
        exit(StandardServicesTVX.CalculateRemVac(EmployeeT."No.", DatePar));
    end;

    internal procedure GetHolidayEndingBalance(ResNoPar: Code[20]; EndingDatePar: Date): Decimal;
    var
        StandardServicesTVX: Codeunit StandardServicesTVX;
    begin
        GetEmployeeFromResource(ResNoPar);
        CheckDate(EndingDatePar, false);
        exit(StandardServicesTVX.CalculateRemVacHours(EmployeeT."No.", EndingDatePar));
    end;

    internal procedure GetHolidayStartingBalance(ResNoPar: Code[20]; StartingDatePar: Date): Decimal;
    var
        StandardServicesTVX: Codeunit StandardServicesTVX;
    begin
        GetEmployeeFromResource(ResNoPar);
        CheckDate(StartingDatePar, true);
        exit(StandardServicesTVX.CalculateRemVacHours(EmployeeT."No.", StartingDatePar - 1));
    end;

    internal procedure GetHolidayUsed(ResNoPar: Code[20]; StartingDatePar: Date; EndingDatePar: Date): Decimal;
    var
        TimeEntryTLoc: Record TimeEntryTVX;
    begin
        GetEmployeeFromResource(ResNoPar);
        CheckDate(StartingDatePar, true);
        CheckDate(EndingDatePar, false);
        TimeEntryTLoc.Reset();
        TimeEntryTLoc.SetCurrentKey("Employee No.", "Time Account No.", "Current Date");
        TimeEntryTLoc.SetRange("Employee No.", EmployeeT."No.");
        TimeEntryTLoc.SetRange("Time Account No.", '350');
        TimeEntryTLoc.SetFilter("Current Date", '%1..%2', StartingDatePar, EndingDatePar);
        TimeEntryTLoc.CalcSums("Time Account Value");
        exit(TimeEntryTLoc."Time Account Value");
    end;

    internal procedure GetMonthBalance(ResNoPar: Code[20]; DatePar: Date): Decimal;
    begin
        if ResNoPar = '' then
            exit(0);

        exit(
          GetUnpostedMonthQty(ResNoPar, DatePar) +
          GetPostedMonthQty(ResNoPar, DatePar));
    end;

    internal procedure GetPlanMonthFromCapEntry(ResNoPar: Code[20]; DatePar: Date): Decimal;
    var
        ResCapacityEntry: Record "Res. Capacity Entry";
    begin
        if ResNoPar = '' then
            exit(0);
        if DatePar = 0D then
            exit(0);
        ResCapacityEntry.Reset();
        ResCapacityEntry.SetCurrentKey("Resource No.", Date);
        ResCapacityEntry.SetRange("Resource No.", ResNoPar);
        ResCapacityEntry.SetRange(Date, CalcDate('<-CM>', DatePar), CalcDate('<+CM>', DatePar));
        ResCapacityEntry.CalcSums(Capacity);
        exit(ResCapacityEntry.Capacity);
    end;

    internal procedure GetUnpostedMonthQty(ResNoPar: Code[20]; DatePar: Date) QtyRetVal: Decimal;
    var
        JobTimeJournalLineLoc: Record KVSPSAJobTimeJournalLine;
        ZDELineLoc: Record "KVSPSAZDE-Line";
        TimeSheetDetailLoc: Record "Time Sheet Detail";
        DateFilterLoc: Text;

    begin
        if (ResNoPar = '') or
           (DatePar = 0D) or
           (DatePar < 20050101D)
        then
            exit(0);

        DateFilterLoc :=
          StrSubstNo(
            FilterFromToRangeTok,
            CalcDate('<-CM>', DatePar), CalcDate('<CM>', DatePar));

        ZDELineLoc.Reset();
        ZDELineLoc.SetCurrentKey("ZDE No.", Date);
        ZDELineLoc.SetRange("ZDE No.", ResNoPar);
        ZDELineLoc.SetFilter(Date, DateFilterLoc);
        ZDELineLoc.CalcSums(Quantity);
        QtyRetVal := ZDELineLoc.Quantity;

        TimeSheetDetailLoc.Reset();
        TimeSheetDetailLoc.SetCurrentKey("Resource No.", Date);
        TimeSheetDetailLoc.SetRange("Resource No.", ResNoPar);
        TimeSheetDetailLoc.SetFilter(Date, DateFilterLoc);
        TimeSheetDetailLoc.CalcSums(Quantity);
        QtyRetVal := QtyRetVal + TimeSheetDetailLoc.Quantity;

        JobTimeJournalLineLoc.Reset();
        JobTimeJournalLineLoc.SetCurrentKey("Resource No.", "Posting Date");
        JobTimeJournalLineLoc.SetRange("Resource No.", ResNoPar);
        JobTimeJournalLineLoc.SetFilter("Posting Date", DateFilterLoc);
        JobTimeJournalLineLoc.CalcSums(Quantity);
        QtyRetVal := QtyRetVal + JobTimeJournalLineLoc.Quantity;
    end;

    local procedure CheckDate(DatePar: Date; IsStartDatePar: Boolean);
    var
        C_PSA_EndtDateMissingErr: Label 'Ending Date must be given in Codeunit 50047.';
        C_PSA_StartDateMissingErr: Label 'Starting Date must be given in Codeunit 50047.';
    begin
        if DatePar = 0D then begin
            if IsStartDatePar then
                Error(C_PSA_StartDateMissingErr);
            Error(C_PSA_EndtDateMissingErr);
        end;
    end;

    local procedure GetEmployeeFromResource(ResNoPar: Code[20]): Boolean;
    begin
        if ResNo = ResNoPar then
            exit(true);

        EmployeeT.Reset();
        EmployeeT.SetCurrentKey("Employee No. - Resource");
        EmployeeT.SetRange("Employee No. - Resource", ResNoPar);
        if not EmployeeT.FindFirst() then
            exit(false);

        EmployeeT.TestField("Employee No. - Resource");
        ResNo := ResNoPar;
        exit(true);
    end;

    local procedure GetJobTimeEntryQty(ResNoPar: Code[20]; DateFilterPar: Text): Decimal;
    var
        JobTimeLedgerEntry: Record KVSPSAJobTimeLedgerEntry;
    begin
        JobTimeLedgerEntry.SetCurrentKey("Resource No.", "Posting Date");
        JobTimeLedgerEntry.SetRange("Resource No.", ResNoPar);
        JobTimeLedgerEntry.SetFilter("Posting Date", DateFilterPar);
        JobTimeLedgerEntry.CalcSums("Quantity (Base)");
        exit(JobTimeLedgerEntry."Quantity (Base)");
    end;

    local procedure GetPostedMonthQty(ResNoPar: Code[20]; DatePar: Date): Decimal;
    var
        DateFilterLoc: Text;
    begin
        if (ResNoPar = '') or
           (DatePar = 0D) or
           (DatePar < 20050101D)
        then
            exit(0);

        DateFilterLoc :=
          StrSubstNo(
            FilterFromToRangeTok,
            CalcDate('<-CM>', DatePar), CalcDate('<CM>', DatePar));
        exit(GetJobTimeEntryQty(ResNoPar, DateFilterLoc));
    end;
}