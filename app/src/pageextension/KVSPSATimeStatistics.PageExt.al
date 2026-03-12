// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-03-10  AnMa    200181768   Gleizeitsaldo immer anzeigen

pageextension 50245 HISKVSPSATimeStatistics extends "KVSPSATime Statistics"
{
    layout
    {
        // Start HIS Ticket#200181768
        modify(KVSPSAFlextimeBalance)
        {
            Visible = true;
        }
        // Stop HIS Ticket#200181768
        addafter(DayBalance)
        {
            field(HISMonthBalance; MonthBalance)
            {
                ApplicationArea = All;
                Caption = 'Month Balance';
                DecimalPlaces = 2 : 2;
            }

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
