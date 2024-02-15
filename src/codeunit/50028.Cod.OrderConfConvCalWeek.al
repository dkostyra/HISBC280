codeunit 50028 "Order Conf. - Conv. Cal.Week"
{
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 000 2022-02-25  PSC   HOER46-5    Object created

    TableNo = "CDC Document Value";

    trigger OnRun()
    var
        "Field": Record "CDC Template Field";
    begin
        if not Rec."Is Value" then
            exit;
        if Rec."Value (Text)" = '' then
            exit;
        if not Field.Get(Rec."Template No.", Rec.Type, Rec.Code) then
            exit;
        if (Field."Data Type" <> Field."Data Type"::Date) or (Field."HISCalendar Week Conversion" = Field."HISCalendar Week Conversion"::" ") then
            exit;

        ConvertCalenderWeek(Rec, Field);

        Rec."Is Valid" := Rec."Value (Date)" <> 0D;
    end;

    internal procedure ConvertCalenderWeek(var DocumentValueVar: Record "CDC Document Value"; FieldPar: Record "CDC Template Field")
    var
        TempNumberBuffer: Record "Line Number Buffer" temporary;
        SearchTextLoc: Text;
        CounterLoc: Integer;
        CurrNoStringLoc: Text;
        CurrNoIntegerLoc: Integer;
        YearTwoDigitsLoc: Integer;
        YearFourDigitsLoc: Integer;
        AssumedCalendarWeekLoc: Integer;
        AssumedYearLoc: Integer;
        CalculatedDateLoc: Date;
    begin
        // First: Clean up search text
        SearchTextLoc := DocumentValueVar."Value (Text)";
        SearchTextLoc := DelChr(SearchTextLoc); // Remove white spaces
        SearchTextLoc += 'A'; // Add sentinel to make the following part easier

        // Second: Try get all numbers contained within the text.
        for CounterLoc := 1 to StrLen(SearchTextLoc) do begin
            if SearchTextLoc[CounterLoc] in ['0', '1' .. '9'] then begin
                CurrNoStringLoc += Format(SearchTextLoc[CounterLoc]);
            end else begin
                if CurrNoStringLoc <> '' then begin
                    if Evaluate(CurrNoIntegerLoc, CurrNoStringLoc) then begin
                        TempNumberBuffer."Old Line Number" += 1;
                        TempNumberBuffer."New Line Number" := CurrNoIntegerLoc;
                        if TempNumberBuffer.Insert(false) then;
                    end;
                end;
                CurrNoStringLoc := '';
            end;
        end;

        // Third: Assign numbers found to week
        TempNumberBuffer.SetAscending("Old Line Number", FieldPar."HISCalendar Week Specification" = FieldPar."HISCalendar Week Specification"::"First CW then Year");

        if not TempNumberBuffer.FINDSET(FALSE) then
            exit;

        repeat
            // if values are between 1 and 53 they are valid calendar weeks
            if TempNumberBuffer."New Line Number" in [1 .. 53] then begin
                AssumedCalendarWeekLoc := TempNumberBuffer."New Line Number";
                TempNumberBuffer.Delete(false);
            end;
        until (TempNumberBuffer.Next = 0) or (AssumedCalendarWeekLoc <> 0);

        if AssumedCalendarWeekLoc = 0 then
            exit;

        // Third: Assign numbers found to year
        YearFourDigitsLoc := Date2DMY(WorkDate, 3);
        YearTwoDigitsLoc := YearFourDigitsLoc mod 100;

        TempNumberBuffer.SetAscending("Old Line Number", FieldPar."HISCalendar Week Specification" = FieldPar."HISCalendar Week Specification"::"First Year then CW");
        if TempNumberBuffer.FINDSET(FALSE) then begin
            repeat
                // if values are between last and next year, they are valid years
                case TempNumberBuffer."New Line Number" of
                    YearFourDigitsLoc - 1 .. YearFourDigitsLoc + 1:
                        begin
                            AssumedYearLoc := TempNumberBuffer."New Line Number";
                        end;
                    YearTwoDigitsLoc - 1 .. YearTwoDigitsLoc + 1:
                        begin
                            AssumedYearLoc := TempNumberBuffer."New Line Number" + ((YearFourDigitsLoc div 100) * 100);
                        end;
                end;
            until (TempNumberBuffer.Next = 0) or (AssumedYearLoc <> 0);
        end;

        // Fourth: Fill year if not already assigned
        if AssumedYearLoc = 0 then begin
            CalculatedDateLoc := CalcDateByWeekAndYear(FieldPar, AssumedCalendarWeekLoc, YearFourDigitsLoc, true);
            if CalculatedDateLoc < WorkDate then begin // If the calendar week within the current year has already passed, we assume the year to be the next one
                AssumedYearLoc := YearFourDigitsLoc + 1;
            end else begin
                AssumedYearLoc := YearFourDigitsLoc;
            end;
        end;

        // Fifth: Calc Date
        DocumentValueVar."Value (Date)" := CalcDateByWeekAndYear(FieldPar, AssumedCalendarWeekLoc, AssumedYearLoc, false);
    end;

    local procedure CalcDateByWeekAndYear(FieldPar: Record "CDC Template Field"; WeekPar: Integer; YearPar: Integer; EnforceGetLastDayOfWeekPar: Boolean): Date
    var
        DateLoc: Record Date;
    begin
        if (WeekPar = 0) or (YearPar = 0) then
            exit(0D);

        // Get Week
        DateLoc.SetRange("Period Type", DateLoc."Period Type"::Week);
        DateLoc.SetRange("Period No.", WeekPar);
        DateLoc.SetFilter("Period Start", '<=%1', DMY2Date(31, 12, YearPar));
        DateLoc.FindLast;

        if EnforceGetLastDayOfWeekPar then
            exit(NormalDate(DateLoc."Period End"));

        case FieldPar."HISCalendar Week Conversion" of
            FieldPar."HISCalendar Week Conversion"::"First Weekday":
                exit(DateLoc."Period Start");
            FieldPar."HISCalendar Week Conversion"::"Last Weekday":
                exit(NormalDate(DateLoc."Period End"));
            FieldPar."HISCalendar Week Conversion"::"First Workday":
                exit(GetFirstWorkingDay(DateLoc."Period Start", true));
            FieldPar."HISCalendar Week Conversion"::"Last Workday":
                exit(GetFirstWorkingDay(NormalDate(DateLoc."Period End"), false));
        end;
    end;

    local procedure GetFirstWorkingDay(StartDatePar: Date; DirectionForwardPar: Boolean): Date
    var
        CompanyInfoLoc: Record "Company Information";
        CalChangeLoc: Record "Customized Calendar Change";
        CalendarManagementLoc: Codeunit "Calendar Management";
        CalendarCustomizedLoc: Boolean;
        CalendarCodeLoc: Code[20];
        DescriptionLoc: Text[50];
    begin
        // ToDo : Missing Function in CalendarManagement
        // if StartDatePar = 0D then
        //     exit(0D);

        // CompanyInfoLoc.Get;
        // CalendarCustomizedLoc := CalendarManagementLoc.CustomizedChangesExist(CalChangeLoc."Source Type"::Company, '', '', CompanyInfoLoc."Base Calendar Code");

        // while (true) do begin
        //     if CalendarCustomizedLoc then begin
        //         if not CalendarManagementLoc.CheckCustomizedDateStatus(CalChangeLoc."Source Type"::Company, '', '', CompanyInfoLoc."Base Calendar Code", StartDatePar, DescriptionLoc) then
        //             exit(StartDatePar);
        //     end else begin
        //         if not CalendarManagementLoc.CheckDateStatus(CompanyInfoLoc."Base Calendar Code", StartDatePar, DescriptionLoc) then
        //             exit(StartDatePar);
        //     end;

        //     if DirectionForwardPar then begin
        //         StartDatePar := CalcDate('<+1D>', StartDatePar);
        //     end else begin
        //         StartDatePar := CalcDate('<-1D>', StartDatePar);
        //     end;
        // end;
    end;
}

