pageextension 50245 HISpageextension50245 extends "Time Statistics"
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
        addafter(DayBalance)
        {
            field(HISMonthBalance; MonthBalance)
            {
                Caption = 'Month Balance';
                DecimalPlaces = 2 : 2;
                Description = 'HIS NEw';
            }
        }
        addafter(PostedMonth)
        {
            field(HISPlanMonth; PlanMonth)
            {
                Caption = 'Planned Month';
                Description = 'KVS New';
                Editable = false;
            }
            field(HISHolidayBalance; HolidayBalance)
            {
                Caption = 'Vacation Balance';
                Description = 'KVS New';
                Editable = false;
            }
        }
    }

    var
        _KVS_: Boolean;
        PlanMonth: Decimal;
        HolidayBalance: Decimal;
        _HIS_: Boolean;
        MonthBalance: Decimal;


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

