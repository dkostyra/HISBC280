pageextension 50414 HISpageextension50414 extends "Calendar/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Calendar/T"(Page 5056370)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Calendar/T"(Page 5056370)".

    layout
    {
        modify(GbRegion)
        {
            ApplicationArea = All;
        }
        modify(GoRegion)
        {
            ApplicationArea = All;
        }
        modify(GdFrDate)
        {
            ApplicationArea = All;
        }
        modify(GdToDate)
        {
            ApplicationArea = All;
        }
        modify(GcPreHoliday)
        {
            ApplicationArea = All;
        }
        modify(GcDoubleHoliday)
        {
            ApplicationArea = All;
        }
        modify(GcAftHoliday)
        {
            ApplicationArea = All;
        }
        modify("State No.")
        {
            ApplicationArea = All;
        }
        modify("Current Date")
        {
            ApplicationArea = All;
        }
        modify(Weekday)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "Weekday(Control 78)".

            ApplicationArea = All;
        }
        modify(Holidayname)
        {
            ApplicationArea = All;
        }
        modify(Holidaytype)
        {
            ApplicationArea = All;
        }
        modify(Source)
        {
            ApplicationArea = All;
        }
        modify("TA No. Public Holiday")
        {
            ApplicationArea = All;
        }
        modify("TA Descr. Public Holiday")
        {
            ApplicationArea = All;
        }
        modify("TA Char. Public Holiday")
        {
            ApplicationArea = All;
        }
        modify("TA No. Public Holiday Indiv.")
        {
            ApplicationArea = All;
        }
        modify("TA Descr. Pub. Holiday Indiv.")
        {
            ApplicationArea = All;
        }
        modify("TA Char. Public Holiday Indiv.")
        {
            ApplicationArea = All;
        }
        modify("TA No. Pub. Holiday Dummy")
        {
            ApplicationArea = All;
        }
        modify("TA Descr. Pub. Holiday Dummy")
        {
            ApplicationArea = All;
        }
        modify("TA Char. Pub. Holiday Dummy")
        {
            ApplicationArea = All;
        }
        modify("TA No. Special Day 1")
        {
            ApplicationArea = All;
        }
        modify("Description 1")
        {
            ApplicationArea = All;
        }
        modify("TA Char. Special Day 1")
        {
            ApplicationArea = All;
        }
        modify("TA No. Special Day 2")
        {
            ApplicationArea = All;
        }
        modify("Description 2")
        {
            ApplicationArea = All;
        }
        modify("TA Char. Special Day 2")
        {
            ApplicationArea = All;
        }
        modify("TA No. Special Day 3")
        {
            ApplicationArea = All;
        }
        modify("Description 3")
        {
            ApplicationArea = All;
        }
        modify("TA Char. Special Day 3")
        {
            ApplicationArea = All;
        }
        modify("TA No. Vac. Day")
        {
            ApplicationArea = All;
        }
        modify("TA Descr. Vac. Day")
        {
            ApplicationArea = All;
        }
        modify("TA Char. Vac. Day")
        {
            ApplicationArea = All;
        }
        modify(GbManRegion)
        {
            ApplicationArea = All;
        }
        modify(GoManRegion)
        {
            ApplicationArea = All;
        }
        modify(GcManHoliday)
        {
            ApplicationArea = All;
        }
        modify(GdManDate)
        {
            ApplicationArea = All;
        }
        modify(GiRefYear)
        {
            ApplicationArea = All;
        }
        modify(GoRegionCopyFr)
        {
            ApplicationArea = All;
        }
        modify(GoRegionCopyTo)
        {
            ApplicationArea = All;
        }
        modify(GbCreateRegion)
        {
            ApplicationArea = All;
        }
        modify(GoCreateRegion)
        {
            ApplicationArea = All;
        }
        modify(GiCreateFromYear)
        {
            ApplicationArea = All;
        }
        modify(GiCreateToYear)
        {
            ApplicationArea = All;
        }
        addafter(GiCreateToYear)
        {
            field(HISGbDeleteRegion; GbDeleteRegion)
            {
                ApplicationArea = All;
                Caption = 'Delete in advance';
            }
        }
    }
    actions
    {
        modify("<Action66>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action56>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action51>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action77>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action74>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action86>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action87>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action88>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Deleting complete calendar")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""<Action51>"(Action 51).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GiMode := 1;
        GiYearCount := GiCreateFromYear;
        repeat
          if GbCreateRegion then begin
            GiRegionCount := 1;
            repeat
              RegionCreate(GiRegionCount,GiYearCount);
              GiRegionCount := GiRegionCount + 1;
            until GiRegionCount = 51;
          end else begin
            RegionCreate(GoCreateRegion,GiYearCount);
          end;
          GiYearCount := GiYearCount + 1;
        until GiYearCount = GiCreateToYear;

        Reset;
        SetRange("Current Date",GdFrDate,GdToDate);
        SetRange("State No.",GoRegion);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
              if GbDeleteRegion then begin
                Rec.Reset;
                Rec.SetRange(Rec."State No.",GiRegionCount);
                Rec.SetRange(Rec."Current Date",DMY2Date(1,1,GiYearCount),DMY2Date(31,12,GiYearCount));
                if Rec.Find('-') then begin
                  repeat
                    Rec.Delete;
                  until Rec.Next = 0;
                end;
              end;
        #7..10
            if GbDeleteRegion then begin
              Rec.Reset;
              Rec.SetRange(Rec."State No.",GoCreateRegion);
              Rec.SetRange(Rec."Current Date",DMY2Date(1,1,GiYearCount),DMY2Date(31,12,GiYearCount));
              if Rec.Find('-') then begin
                repeat
                  Rec.Delete;
                until Rec.Next = 0;
              end;
            end;

        #11..18
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action87>"(Action 1000000004).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GiRefYear = 0 then begin
          Error(TgError004);
        end;
        #4..6
        end;
        GvCalendar.Reset;
        if GvCalendar.Find('-') then begin
          repeat
            GvCalendar.DeleteAll;
          until GvCalendar.Next = 0;
        end;

        GiMode := 2;
        #16..51
        Reset;
        SetRange("Current Date",GdFrDate,GdToDate);
        SetRange("State No.",GoRegion);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..9
          GvCalendar.DeleteAll;
        #13..54
        */
        //end;
    }

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        TgText019: Label 'International Women''s Day';
        TgText020: Label 'International Children''s Day';
        TgText021: Label 'Liberation Day';

    var
        GbDeleteRegion: Boolean;
        TgError999: Label 'Modifying not allowed for this user';


        //Unsupported feature: Code Insertion on "OnDeleteRecord".

        //trigger OnDeleteRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        if GoPermissionType = GoPermissionType::read then begin
          Error(TgError999);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuStdServices.TvUserAccessCheck('F5056370');

        GrSetup.Get('1');
        GdFrDate := GrSetup."GE/Begin of Current Year";
        #5..16
        end else begin
          Message(TgError003,GrTimeAcc."Class (Account Default)"::"Public Holiday");
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GuStdServices.TvUserPermissionCheckPage(CurrPage.ObjectId(false),GoPermissionType);
        if GoPermissionType = GoPermissionType::read then begin
          CurrPage.Editable(false);
          GbPermissionEnabled := false;
        end else begin
          GbPermissionEnabled := true;
        end;
        #2..19
        */
        //end;


        //Unsupported feature: Code Modification on "RegionCreate(PROCEDURE 1)".

        //procedure RegionCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        RegionSelect(PiRegion,PiYear);

        LdEasterSunday := GetEasterSunday(PiYear);
        #4..6
        RegionPrepare1(PiRegion,PiYear,0,0,LdEasterSunday + 39,TgText007,GomHolidaytype::moving);
        RegionPrepare1(PiRegion,PiYear,0,0,LdEasterSunday + 49,TgText008,GomHolidaytype::moving);
        RegionPrepare2(PiRegion,PiYear,0,0,LdEasterSunday + 50,TgText009,GomHolidaytype::moving);
        if (PiRegion = 1) or (PiRegion = 2) or (PiRegion = 4) or (PiRegion = 5) or (PiRegion = 6) or (PiRegion = 7) then begin
          RegionPrepare1(PiRegion,PiYear,0,0,LdEasterSunday + 60,TgText010,GomHolidaytype::moving);
        end;

        if (PiRegion = 13) then begin
          RegionPrepare1(PiRegion,PiYear,0,0,GetPenanceDay(PiYear),TgText015,GomHolidaytype::moving);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..9
        if (PiRegion = 1) or (PiRegion = 2) or (PiRegion = 4) or (PiRegion = 5) or (PiRegion = 6) or (PiRegion = 7) or (PiRegion = 22) then begin
        #11..16
        */
        //end;


        //Unsupported feature: Code Modification on "RegionSelect(PROCEDURE 23)".

        //procedure RegionSelect();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if PiRegion < 21 then begin
          RegionPrepare1(PiRegion,PiYear,1,1,0D,TgText001,GomHolidaytype::fix);
          RegionPrepare1(PiRegion,PiYear,1,5,0D,TgText006,GomHolidaytype::fix);
        #4..26
          if (PiRegion = 12) or (PiRegion = 13) or (PiRegion = 14) or (PiRegion = 15) or
             (PiRegion = 16) then begin
            RegionPrepare1(PiRegion,PiYear,31,10,0D,TgText013,GomHolidaytype::fix);
          end;
        end;
        if PiRegion = 14 then begin
          RegionPrepare1(PiRegion,PiYear,6,1,0D,TgText002,GomHolidaytype::fix);
        end;
        if PiRegion = 21 then begin
          RegionPrepare1(PiRegion,PiYear,1,1,0D,TgText001,GomHolidaytype::fix);
          RegionPrepare1(PiRegion,PiYear,1,8,0D,TgText018,GomHolidaytype::fix);
        #38..71
          RegionPrepare1(PiRegion,PiYear,25,12,0D,TgText016,GomHolidaytype::fix);
          RegionPrepare2(PiRegion,PiYear,26,12,0D,TgText017,GomHolidaytype::fix);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..29
          end else begin
            if ((PiRegion = 3) or (PiRegion = 8) or (PiRegion = 9) or (PiRegion = 10)) and
               (PiYear >= 2018) then begin
              RegionPrepare1(PiRegion,PiYear,31,10,0D,TgText013,GomHolidaytype::fix);
            end;
          end;
        end;
        if PiRegion = 11 then begin
          if PiYear >= 2019 then begin
            RegionPrepare1(PiRegion,PiYear,8,3,0D,TgText019,GomHolidaytype::fix);
          end;
          if PiYear = 2020 then begin
            RegionPrepare1(PiRegion,PiYear,8,5,0D,TgText021,GomHolidaytype::fix);
        #30..34
        if PiRegion = 16 then begin
          if PiYear >= 2019 then begin
            RegionPrepare1(PiRegion,PiYear,20,9,0D,TgText020,GomHolidaytype::fix);
          end;
        end;
        #35..74
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LiA) (VariableCollection) on "GetEasterSunday(PROCEDURE 1000000007)".


        //Unsupported feature: Variable Insertion (Variable: LiB) (VariableCollection) on "GetEasterSunday(PROCEDURE 1000000007)".


        //Unsupported feature: Variable Insertion (Variable: LiD) (VariableCollection) on "GetEasterSunday(PROCEDURE 1000000007)".


        //Unsupported feature: Variable Insertion (Variable: LiE) (VariableCollection) on "GetEasterSunday(PROCEDURE 1000000007)".


        //Unsupported feature: Variable Insertion (Variable: LiF) (VariableCollection) on "GetEasterSunday(PROCEDURE 1000000007)".



        //Unsupported feature: Code Modification on "GetEasterSunday(PROCEDURE 1000000007)".

        //procedure GetEasterSunday();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LiG := PiYear mod 19;
        LiC := Round(PiYear / 100,1,'<');
        LiH := Round(((LiC - (LiC / 4)) - (((8 * LiC) + 13) / 25) + (19 * LiG) + 15) mod 30,1,'<');
        LiI := Round(LiH - (LiH / 28) * (1- (29 / (LiH + 1)) * ((21 - LiG) / 11)),1,'<');
        LiJ := Round((PiYear + (PiYear / 4) + LiI + 2 - LiC + (LiC / 4)) mod 7,1,'<');

        LiL := LiI - LiJ;
        LiMonth := 3 + Round(((LiL + 40) / 44),1,'<');
        LiDay := LiL + 28 - 31 * Round((LiMonth / 4),1,'<');

        exit(DMY2Date(LiDay,LiMonth,PiYear));
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        LiA := PiYear mod 4;
        LiB := PiYear mod 7;
        LiC := PiYear mod 19;
        LiD := (19 * LiC + 24) mod 30;
        LiE := (2 * LiA + 4 * LiB + 6 * LiD + 5) mod 7;
        LiF := Round((LiC + 11 * LiD + 22 * LiE) / 451,1,'<');

        LiMonth := 3;
        LiDay := 22 + LiD + LiE - (7 * LiF);
        if LiDay > 31 then begin
          LiMonth := 4;
          LiDay := 22 + LiD + LiE - (7 * LiF) - 31;
        end;

        exit(DMY2Date(LiDay,LiMonth,PiYear));
        */
        //end;

        //Unsupported feature: Deletion (VariableCollection) on "GetEasterSunday(PROCEDURE 1000000007).LiG(Variable 1000000000)".


        //Unsupported feature: Deletion (VariableCollection) on "GetEasterSunday(PROCEDURE 1000000007).LiH(Variable 1000000002)".


        //Unsupported feature: Deletion (VariableCollection) on "GetEasterSunday(PROCEDURE 1000000007).LiJ(Variable 1000000003)".


        //Unsupported feature: Deletion (VariableCollection) on "GetEasterSunday(PROCEDURE 1000000007).LiL(Variable 1000000004)".


        //Unsupported feature: Deletion (VariableCollection) on "GetEasterSunday(PROCEDURE 1000000007).LiI(Variable 1000000005)".

}

