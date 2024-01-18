pageextension 50460 HISpageextension50460 extends "Plan Continuation Org-Form/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Plan Continuation Org-Form/T"(Page 5056504)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Plan Continuation Org-Form/T"(Page 5056504)".

    layout
    {
        modify(GdBeginCont)
        {
            ApplicationArea = All;
        }
        modify(GdEndCont)
        {
            ApplicationArea = All;
        }
        modify(GbRelBegPlanCont)
        {
            ApplicationArea = All;
        }
        modify(GbPlanContRollDate)
        {
            ApplicationArea = All;
        }
        modify(GiPlanContRollLine)
        {
            ApplicationArea = All;
        }
        modify(GiPlanContRollWeek)
        {
            ApplicationArea = All;
        }
        modify(GcTimeObj)
        {
            ApplicationArea = All;
        }
        modify(GbTimeObjInEmplTable)
        {
            ApplicationArea = All;
        }
        modify(GcDayObj)
        {
            ApplicationArea = All;
        }
        modify(GbInactive)
        {
            ApplicationArea = All;
        }
        modify(GbwoUpdClocStat)
        {

            //Unsupported feature: Property Modification (Name) on "GbwoUpdClocStat(Control 27)".


            //Unsupported feature: Property Modification (SourceExpr) on "GbwoUpdClocStat(Control 27)".

            ApplicationArea = All;
        }
        modify("<GbProcessingSingleDays>")
        {
            ApplicationArea = All;
        }
        modify(GcTAOver)
        {
            ApplicationArea = All;
        }
        modify(GcGROver)
        {
            ApplicationArea = All;
        }
        modify(GcTAMiss)
        {
            ApplicationArea = All;
        }
        modify(GcGRMiss)
        {
            ApplicationArea = All;
        }
        modify(GcRoundGroup)
        {
            ApplicationArea = All;
        }
        modify(GbBreakThrou1)
        {
            ApplicationArea = All;
        }
        modify(GbBreakThrou2)
        {
            ApplicationArea = All;
        }
        modify(GbBreakThrou3)
        {
            ApplicationArea = All;
        }
        modify(GbBreakThrou4)
        {
            ApplicationArea = All;
        }
        modify(GcBreakObj1)
        {
            ApplicationArea = All;
        }
        modify(GbBreakProcessed1)
        {
            ApplicationArea = All;
        }
        modify(GcBreakObj2)
        {
            ApplicationArea = All;
        }
        modify(GbBreakProcessed2)
        {
            ApplicationArea = All;
        }
        modify(GcBreakObj3)
        {
            ApplicationArea = All;
        }
        modify(GbBreakProcessed3)
        {
            ApplicationArea = All;
        }
        modify(GcBreakObj4)
        {
            ApplicationArea = All;
        }
        modify(GbBreakProcessed4)
        {
            ApplicationArea = All;
        }
        modify(GcEmplNoRoll)
        {
            ApplicationArea = All;
        }
        modify(GdBeginRoll)
        {
            ApplicationArea = All;
        }
        modify(GdEndRoll)
        {
            ApplicationArea = All;
        }
        modify(GtFilterEmployee)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDepartment)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDivision)
        {
            ApplicationArea = All;
        }
        modify(GtFilterActivity)
        {
            ApplicationArea = All;
        }
        modify(GtFilterComp)
        {
            ApplicationArea = All;
        }
        modify(GtFilterPayGroup)
        {
            ApplicationArea = All;
        }
        modify(GtFilterGroup1)
        {
            ApplicationArea = All;
        }
        modify(GtFilterGroup2)
        {
            ApplicationArea = All;
        }
        modify(GtFilterGroup3)
        {
            ApplicationArea = All;
        }
        modify(GtFilterTimeObj)
        {
            ApplicationArea = All;
        }
        modify(GtFilterDayObj)
        {
            ApplicationArea = All;
        }
        modify(GdFrDateDObj)
        {
            ApplicationArea = All;
        }
        modify(GdToDateDObj)
        {
            ApplicationArea = All;
        }
        modify(GiNumDayObj)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 14).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GuStdServices.TvMultiUserCheck then begin
          LiCount := 0;
          GvEmployee.Reset;
          if GvEmployee.Find('-') then begin
            repeat
              GvEmployee.DeleteAll;
            until GvEmployee.Next = 0;
          end;
          GrEmployee.Reset;
          GrEmployee.SetRange(GrEmployee."All Modules Inactive",false);
        #11..44
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
            GvEmployee.DeleteAll;
        #8..47
        */
        //end;
        addafter(GbRelBegPlanCont)
        {
            field("<GbRelBegPlanContRollWeek>"; GbRelBegPlanContRollWeek)
            {
                ApplicationArea = All;
                Caption = 'Relative to Begin of Plan Cont. from week rolling';
            }
        }
    }
    actions
    {
        modify("&Plan Continuation")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action87>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Special Days Continuation")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action85>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GbRelBegPlanContRollWeek: Boolean;

    var
        GbwoUpdClockStat: Boolean;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuStdServices.TvUserAccessCheck('F5056504');

        GrSetup.Get('1');
        GrSetup2.Get('1');
        GdFrDateDObj := Today;
        GdToDateDObj := Today;
        GiNumDayObj := 1;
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
        #2..7
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LiWeekRolling) (VariableCollection) on "PlanContAll(PROCEDURE 5)".


        //Unsupported feature: Variable Insertion (Variable: LiPlanContRollWeek) (VariableCollection) on "PlanContAll(PROCEDURE 5)".



        //Unsupported feature: Code Modification on "PlanContAll(PROCEDURE 5)".

        //procedure PlanContAll();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Reset;
        if GtFilterEmployee <> '' then
          SetFilter("No.",GtFilterEmployee);
        #4..38
            Error(TgError005);
          end;
        end;

        LdFrDate1 := GdBeginCont;
        LdToDate1 := GdEndCont;
        #45..200
              if GrTimeObj."Day Cycle" > 0 then begin
                GuStdServices.TvDateCycle(LdFrDate2,LdOffset,GrTimeObj."Day Cycle",LdFrDate3,LdDate);
                GuStdServices.TvDateCycle(LdToDate2,LdOffset,GrTimeObj."Day Cycle",LdDate,LdToDate3);
                if GiPlanContRollWeek = 0 then begin
                  LiI := 1;
                  GrTObjLine.Reset;
                  GrTObjLine.SetRange(GrTObjLine."Time Object No.",LcTimeObj);
        #208..220
                  GrTObjLine.SetRange(GrTObjLine."Time Object No.",LcTimeObj);
                  if GrTObjLine.Find('-') then begin
                    repeat
                      if GrTObjLine.Week >= GiPlanContRollWeek then begin
                        if LiI <= 380 then begin
                          LcmTimeObj[LiI,1] := GrTObjLine."Day Object No.";
                          LcmTimeObj[LiI,2] := GrTObjLine."Alternative No.";
        #228..234
                  GrTObjLine.SetRange(GrTObjLine."Time Object No.",LcTimeObj);
                  if GrTObjLine.Find('-') then begin
                    repeat
                      if GrTObjLine.Week < GiPlanContRollWeek then begin
                        if LiI <= 380 then begin
                          LcmTimeObj[LiI,1] := GrTObjLine."Day Object No.";
                          LcmTimeObj[LiI,2] := GrTObjLine."Alternative No.";
        #242..423
                          GrTimePlan."Alternative No." := '';
                        end;
                      end;
                      if not GbwoUpdClocStat then begin
                        GrTimePlan."TP/Clocking Status" := GrTimePlan."TP/Clocking Status"::Unfinished;
                      end;
                      GrTimePlan.Modify(true);
        #431..546
                GrTimePlan."TP/Target Break End Clock. 4" := 0T;
                GrTimePlan."TP/Target Break End Ref. 4" := '';
                GrTimePlan."TP/Target Break Minutes 4" := 0;
                if not GbwoUpdClocStat then begin
                  GrTimePlan."TP/Clocking Status" := GrTimePlan."TP/Clocking Status"::Unfinished;
                end;
                GrTimePlan.Modify(true);
        #554..582
          until Rec.Next = 0;
        end;
        Message(TgText001);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..41
        LiPlanContRollWeek := GiPlanContRollWeek;
        #42..203
                if GbRelBegPlanContRollWeek then begin
                  LiPlanContRollWeek := 0;
                  if ("From Week Plan Cont. rolling" > 0) and ("From Week Plan Cont. rolling" <= 12) then begin
                    LiPlanContRollWeek := "From Week Plan Cont. rolling";
                  end;
                end;
                if LiPlanContRollWeek = 0 then begin
        #205..223
                      if GrTObjLine.Week >= LiPlanContRollWeek then begin
        #225..237
                      if GrTObjLine.Week < LiPlanContRollWeek then begin
        #239..426
                      if not GbwoUpdClockStat then begin
        #428..549
                if not GbwoUpdClockStat then begin
        #551..585
        */
        //end;

        //Unsupported feature: Variable Insertion (Variable: LiPlanContRollWeek) (VariableCollection) on "PlanContAllPlanB(PROCEDURE 1113500001)".



        //Unsupported feature: Code Modification on "PlanContAllPlanB(PROCEDURE 1113500001)".

        //procedure PlanContAllPlanB();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Reset;
        if GtFilterEmployee <> '' then
          SetFilter("No.",GtFilterEmployee);
        #4..38
            Error(TgError005);
          end;
        end;

        LdFrDate1 := GdBeginCont;
        LdToDate1 := GdEndCont;
        #45..165
              if GrTimeObj."Day Cycle" > 0 then begin
                GuStdServices.TvDateCycle(LdFrDate2,LdOffset,GrTimeObj."Day Cycle",LdFrDate3,LdDate);
                GuStdServices.TvDateCycle(LdToDate2,LdOffset,GrTimeObj."Day Cycle",LdDate,LdToDate3);
                if GiPlanContRollWeek = 0 then begin
                  LiI := 1;
                  GrTObjLine.Reset;
                  GrTObjLine.SetRange(GrTObjLine."Time Object No.",LcTimeObj);
        #173..184
                  GrTObjLine.SetRange(GrTObjLine."Time Object No.",LcTimeObj);
                  if GrTObjLine.Find('-') then begin
                    repeat
                      if GrTObjLine.Week >= GiPlanContRollWeek then begin
                        if LiI <= 380 then begin
                          LcmTimeObj[LiI,1] := GrTObjLine."Day Object No. Plan B";
                          LimTimeObjLine[LiI] := GrTObjLine."Line No.";
        #192..197
                  GrTObjLine.SetRange(GrTObjLine."Time Object No.",LcTimeObj);
                  if GrTObjLine.Find('-') then begin
                    repeat
                      if GrTObjLine.Week < GiPlanContRollWeek then begin
                        if LiI <= 380 then begin
                          LcmTimeObj[LiI,1] := GrTObjLine."Day Object No. Plan B";
                          LimTimeObjLine[LiI] := GrTObjLine."Line No.";
        #205..277
          end;
        until Next = 0;
        Message(TgText001);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..41
        LiPlanContRollWeek := GiPlanContRollWeek;
        #42..168
                if GbRelBegPlanContRollWeek then begin
                  LiPlanContRollWeek := 0;
                  if ("From Week Plan Cont. rolling" > 0) and ("From Week Plan Cont. rolling" <= 12) then begin
                    LiPlanContRollWeek := "From Week Plan Cont. rolling";
                  end;
                end;
                if LiPlanContRollWeek = 0 then begin
        #170..187
                      if GrTObjLine.Week >= LiPlanContRollWeek then begin
        #189..200
                      if GrTObjLine.Week < LiPlanContRollWeek then begin
        #202..280
        */
        //end;
}

