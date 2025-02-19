pageextension 50245 HISKVSPSATimeStatistics extends "KVSPSATime Statistics"
{
    layout
    {
        addafter(DayBalanceCtrl)
        {
            field(HISMonthBalance; MonthBalance)
            {
                ApplicationArea = All;
                Caption = 'Month Balance';
                DecimalPlaces = 2 : 2;
            }
        }
        addafter(PostedMonthCtrl)
        {
            field(HISPlanMonth; PlanMonth)
            {
                ApplicationArea = All;
                Caption = 'Planned Month';
                Editable = false;
            }
            field(HISHolidayBalance; HolidayBalance)
            {
                ApplicationArea = All;
                Caption = 'Vacation Balance';
                Editable = false;
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        HISTVTimeCalculations: Codeunit HISTVTimeCalculations;
    begin
        PlanMonth := HISTVTimeCalculations.GetPlanMonthFromCapEntry(GlobalResNo, Rec."Period Start");
        HolidayBalance := HISTVTimeCalculations.GetHolidayBalance(GlobalResNo, Rec."Period Start");
        MonthBalance := HISTVTimeCalculations.GetMonthBalance(GlobalResNo, Rec."Period Start");
    end;

    var
        HolidayBalance: Decimal;
        MonthBalance: Decimal;
        PlanMonth: Decimal;
}
