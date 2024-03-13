pageextension 50245 "HISKVSPSATime Statistics" extends "KVSPSATime Statistics"
{
    // #1..15
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-25  stw     79           Show Planned Value / Month
    //                         1087         Document Customer Changes
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS054  2020-01-30  DAKO    100049955    New Field "Month Balance"
    layout
    {
        addafter(DayBalanceCtrl)
        {
            field(HISMonthBalance; MonthBalance)
            {
                ApplicationArea = All;
                Caption = 'Month Balance';
                DecimalPlaces = 2 : 2;
                Description = 'HIS NEw';
            }
        }
        addafter(PostedMonthCtrl)
        {
            field(HISPlanMonth; PlanMonth)
            {
                ApplicationArea = All;
                Caption = 'Planned Month';
                Description = 'KVS New';
                Editable = false;
            }
            field(HISHolidayBalance; HolidayBalance)
            {
                ApplicationArea = All;
                Caption = 'Vacation Balance';
                Description = 'KVS New';
                Editable = false;
            }
        }
    }

    var
        HolidayBalance: Decimal;
        MonthBalance: Decimal;
        PlanMonth: Decimal;

    //Unsupported feature: Code Modification on "OnAfterGetRecord".

    //trigger OnAfterGetRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    DayBalance := PSATVTimeCalculations.GetDayBalance(ResNo,"Period Start");
    FlexiTimeBalance := PSATVTimeCalculations.GetFlexiTimeBalance(ResNo,"Period Start");
    PostedDay := PSATVTimeCalculations.GetPostedDayQty(ResNo,"Period Start");
    // START PSA002.stw
    PostedWeek := PSATVTimeCalculations.GetPostedWeekQty(ResNo,"Period Start");
    // STOP PSA002.stw
    PostedMonth := PSATVTimeCalculations.GetPostedMonthQty(ResNo,"Period Start");
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..7

    // START KVS001.stw
    PlanMonth := PSATVTimeCalculations.GetPlanMonthFromCapEntry(ResNo,"Period Start");
    HolidayBalance := PSATVTimeCalculations.GetHolidayBalance(ResNo,"Period Start");
    // STOP KVS001.stw
    //dako++
    MonthBalance := PSATVTimeCalculations.GetMonthBalance(ResNo,"Period Start");
    //dako--
    */
    //end;
}
