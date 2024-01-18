pageextension 50610 HISpageextension50610 extends "Soft-Terminal Project/T"
{
    layout
    {
        modify(GtClockText)
        {
            ApplicationArea = All;
        }
        modify(GIDSEARCHINP)
        {
            ApplicationArea = All;
        }
        modify(GIDEMPLINP)
        {
            ApplicationArea = All;
        }
        modify(GIDPASSINP)
        {
            ApplicationArea = All;
        }
        modify(GIDPASSEMPLINP)
        {
            ApplicationArea = All;
        }
        modify(GtName)
        {
            ApplicationArea = All;
        }
        modify(GidDateInput)
        {
            ApplicationArea = All;
        }
        modify(GidTimeInput)
        {
            ApplicationArea = All;
        }
        modify(GcProject)
        {
            ApplicationArea = All;
        }
        modify(GtProjDesc)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "GIDPASSINP(Control 1113500006).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GtName := '';
        if GtPassword <> '' then begin
          if VerifyPassword(GtPassword) then begin
        #4..29
              end;
              if LbFlag then begin
                GtName := GrEmployee.Name;
                if GrSetup2."CC/Soft-Term. Direct-Save" then begin
                  ClockSave;
                end;
              end else begin
                GtPassword := '';
              end;
            end else begin
              GtPassword := '';
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..32
        #36..43
        */
        //end;


        //Unsupported feature: Code Modification on "GIDPASSEMPLINP(Control 1113500012).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GtName := '';
        GcPasswordEmplNoInp := '';
        if GtPassword <> '' then begin
        #4..32
                end;
                if LbFlag then begin
                  GtName := GrEmployee.Name;
                  if GrSetup2."CC/Soft-Term. Direct-Save" then begin
                    ClockSave;
                  end;
                end else begin
                  GtPassword := '';
                end;
        #42..44
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..35
        #39..47
        */
        //end;
    }
    actions
    {
        modify(BtnOK)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnCancel)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500028)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup.Get('1');
        GrSetup2.Get('1');

        #4..10
        GbGIDSEARCHINPVisible := true;
        GbGIDSEARCHTEXTINPVisible := true;

        GoNumberBlockActiv := GrSetup2."CC/ST FDC Number-Block active";
        if UpperCase(UserId) <> '' then begin
          GrUserLine.Reset;
          GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
          if GrUserLine.Find('-') then begin
            GoLicenseType := GrUserLine."CC/Soft-Term. License Type";
            if GrUserLine."CC/Soft-Term. Control" then begin
              GoNumberBlockActiv := GrUserLine."CC/ST FDC Number-Block active";
            end;
          end;
        end;
        GdDate := Today;
        #26..80
            exit;
          end;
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

        #1..13
        #15..19
        #23..83
        */
        //end;


        //Unsupported feature: Code Modification on "ClockSave(PROCEDURE 3)".

        //procedure ClockSave();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrSetup2."CC/ST FDC Number-Block active" > 0 then begin
          if GbGIDPASSINPVisible then begin
            GtName := '';
            if GtPassword <> '' then begin
              GrEmployee.Reset;
              GrEmployee.SetCurrentKey(GrEmployee."Soft Terminal Password");
              GrEmployee.SetRange(GrEmployee."Soft Terminal Password",GtPassword);
              if GrEmployee.Find('-') then begin
                GtName := GrEmployee.Name;
              end else begin
                GtPassword := '';
              end;
            end;
          end else begin
            GtName := '';
            GcPasswordEmplNoInp := '';
            if GtPassword <> '' then begin
              GrEmployee.Reset;
              GrEmployee.SetRange(GrEmployee."No.",GcEmplNoEmplNoInp);
              GrEmployee.SetRange(GrEmployee."Soft Terminal Password",GtPassword);
              if GrEmployee.Find('-') then begin
                GcPasswordEmplNoInp := GrEmployee."No.";
                if GcEmplNoEmplNoInp = GcPasswordEmplNoInp then begin
                  GtName := GrEmployee.Name;
                end;
              end else begin
                GtPassword := '';
              end;
            end;
          end;
        end;

        LbWork := false;
        if (GtPassword <> '') or (GcEmplNo <> '') then begin
          if (GrSetup2."CC/Soft-Term. with Empl-No." = true) or (GrSetup2."CC/Soft-Term. with Search Item" = true) then begin
            if (GcEmplNoEmplNoInp <> '') and (GcPasswordEmplNoInp <> '') then begin
              if GcEmplNoEmplNoInp = GcPasswordEmplNoInp then begin
                LbWork := true;
              end;
            end;
          end else begin
            LbWork := true;
          end;
        end;
        if LbWork then begin

          LbFlag := true;
          case GoClock of
            GoClock::Auftrag:
              begin
                if GrEmployee."Soft-Term. Order Inactive" then begin
                  Message(TgError001);
                  LbFlag := false;
                end else begin
                  if GcProject = '' then begin
                    Message(TgError003);
                    LbFlag := false;
                  end;
                end;
              end;
          end;
          if LbFlag then begin
            if not GrSetup."CC/Soft Term. Time/Date Entry" then begin
              GdDate := Today;
              GzTime := Time;
            end;
            GwWindowSoftTerm.Open(TgField001 + TgField002 + TgField003 + TgField004);
            GwWindowSoftTerm.Update(1,GrEmployee."No.");
            GwWindowSoftTerm.Update(2,GrEmployee.Name);
            GwWindowSoftTerm.Update(3,GdDate);
            GwWindowSoftTerm.Update(4,GzTime);
            if not GrSetup."CC/Soft Term. Time/Date Entry" then begin
              GdDate := Today;
              GzTime := Time;
            end;
            if GoLicenseType = GoLicenseType::"Full User" then begin
              if GuTermServices.TimeClockInsertEmplNo(GrEmployee."No.",GcRecType,GiKey,
                  GdDate,GzTime,' ',0,'9999','',GcProject,'','','','','',LcmAddOn,LnmAddOn) then begin
                GuTermServices.TimePlanInsertEmplNo(GrEmployee."No.",GdDate);
              end;
            end else begin
              GuSoftTermServices.BuchungSpeichernBDE(GrEmployee."No.",GiKey,GcRecType,GdDate,GzTime,'9999',
                GcProject,'','','','','',0,0,'',false,GbError,GtError);

              if GtError <> '' then begin
                if GbError then begin
                  Error(GtError);
                end else begin
                  Message(GtError);
                end;
              end;
            end;
            if GrSetup2."CC/Order creates Coming" then begin
              GrTimeClock.Reset;
              GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
              GrTimeClock.SetRange(GrTimeClock."Current Date",GdDate);
              if GrTimeClock.Find('-') then begin
                if GrTimeClock."Coming Clocking Original" = 0T then begin
                  if GoLicenseType = GoLicenseType::"Full User" then begin
                    GuTermServices.TimeClockInsertEmplNo(GrEmployee."No.",'B1',1,
                      GdDate,GzTime,' ',0,'9999','','','','','','','',LcmAddOn,LnmAddOn);
                  end else begin
                    GuSoftTermServices.BuchungSpeichernPZE(GrEmployee."No.",1,'B1',GdDate,GzTime,'9999',
                      '',GbError,GtError);

                    if GtError <> '' then begin
                      if GbError then begin
                        Error(GtError);
                      end else begin
                        Message(GtError);
                      end;
                    end;
                  end;
                end;
              end;
            end;
            GwWindowSoftTerm.Close();
          end;
        end else begin
          Message(TgText001);
        end;
        CurrPage.Close;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #33..81
              GuSoftTermServices.ClockSaveFDC(GrEmployee."No.",GiKey,GcRecType,GdDate,GzTime,'9999',
        #83..102
                    GuSoftTermServices.ClockSaveTP(GrEmployee."No.",1,'B1',GdDate,GzTime,'9999',
        #104..122
        */
        //end;


        //Unsupported feature: Code Modification on "InputNumberBlock(PROCEDURE 4)".

        //procedure InputNumberBlock();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if PtInput = 'E' then begin
          case GcInputField of
            'EMPL':
              begin
                GtName := '';
                GcEmplNoEmplNoInp := '';
                if GcEmplNoInp <> '' then begin
                  if GrEmployee.Get(GcEmplNoInp) then begin
                    GtName := GrEmployee.Name;
                    GcEmplNoEmplNoInp := GrEmployee."No.";
                  end else begin
                    GcEmplNoInp := '';
                  end;
                end;
                if GbGIDPASSINPVisible then begin
                //CurrPage.GIDPASSINP.ACTIVATE;
                end else begin
                //CurrPage.GIDPASSEMPLINP.ACTIVATE;
                end;
              end;
            'PASS':
              begin
                if GbGIDPASSINPVisible then begin
                  GtName := '';
                  if GtPassword <> '' then begin
                    GrEmployee.Reset;
                    GrEmployee.SetCurrentKey(GrEmployee."Soft Terminal Password");
                    GrEmployee.SetRange(GrEmployee."Soft Terminal Password",GtPassword);
                    if GrEmployee.Find('-') then begin
                      GtName := GrEmployee.Name;
                      if GrSetup2."CC/Soft-Term. Direct-Save" then begin
                        ClockSave;
                      end;
                    end else begin
                      GtPassword := '';
                    end;
                  end;
                end else begin
                  GtName := '';
                  GcPasswordEmplNoInp := '';
                  if GtPassword <> '' then begin
                    GrEmployee.Reset;
                    GrEmployee.SetRange(GrEmployee."No.",GcEmplNoEmplNoInp);
                    GrEmployee.SetRange(GrEmployee."Soft Terminal Password",GtPassword);
                    if GrEmployee.Find('-') then begin
                      GcPasswordEmplNoInp := GrEmployee."No.";
                      if GcEmplNoEmplNoInp = GcPasswordEmplNoInp then begin
                        GtName := GrEmployee.Name;
                        if GrSetup2."CC/Soft-Term. Direct-Save" then begin
                          ClockSave;
                        end;
                      end;
                    end else begin
                      GtPassword := '';
                    end;
                  end;
                end;
                //CurrPage.GIDOK.ACTIVATE;
              end;
          end;
          exit;
        end;

        if PtInput = 'd' then begin
          case GcInputField of
            'EMPL':
              begin
                if StrLen(GcEmplNoInp) > 0 then begin
                  GcEmplNoInp := PadStr(GcEmplNoInp,StrLen(GcEmplNoInp) - 1);
                end;
              end;
            'PASS':
              begin
                if StrLen(GtPassword) > 0 then begin
                  GtPassword := PadStr(GtPassword,StrLen(GtPassword) - 1);
                end;
              end;
          end;
          exit;
        end;

        if PtInput = 'D' then begin
          case GcInputField of
            'EMPL':
              begin
                GcEmplNoInp := '';
              end;
            'PASS':
              begin
                GtPassword := '';
              end;
          end;
          exit;
        end;

        if (PtInput = '1') or (PtInput = '2') or (PtInput = '3') or (PtInput = '4') or (PtInput = '5') or
           (PtInput = '6') or (PtInput = '7') or (PtInput = '8') or (PtInput = '9') or (PtInput = '0') then begin
          Evaluate(LiInput,PtInput);
          case GcInputField of
            'EMPL':
              begin
                if StrLen(GcEmplNoInp) < 20 then begin
                  GcEmplNoInp := GcEmplNoInp + PtInput;
                end;
              end;
            'PASS':
              begin
                if StrLen(GtPassword) < 20 then begin
                  GtPassword := GtPassword + PtInput;
                end;
              end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..30
        #34..48
        #33..37
        #57..113
        */
        //end;


        //Unsupported feature: Code Modification on "KeyRefCheck(PROCEDURE 7)".

        //procedure KeyRefCheck();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //KeyRefCheck

        GrKeyRef.Reset;
        #4..391
              end;
            end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..394
        case GrKeyRef."Comp. Operator 6" of
          GrKeyRef."Comp. Operator 6"::smaller:
            begin
              if GrKeyRef."If Terminal Key 6" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 6",' ') > 0 then begin
                  RcStatus := GrKeyRef."Then Reference 6";
                  if not KeyRefCheck1(PiKey,PdDate,PzClock,PcOrder) then begin
                    RcStatus := '';
                  end;
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 6" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 6",' ') > 0 then begin
                    RcStatus := GrKeyRef."Then Reference 6";
                  end;
                end;
              end;
            end;
          GrKeyRef."Comp. Operator 6"::"smaller/equal":
            begin
              if GrKeyRef."If Terminal Key 6" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 6",' ') >= 0 then begin
                  RcStatus := GrKeyRef."Then Reference 6";
                  if not KeyRefCheck1(PiKey,PdDate,PzClock,PcOrder) then begin
                    RcStatus := '';
                  end;
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 6" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 6",' ') >= 0 then begin
                    RcStatus := GrKeyRef."Then Reference 6";
                  end;
                end;
              end;
            end;
          GrKeyRef."Comp. Operator 6"::greater:
            begin
              if GrKeyRef."If Terminal Key 6" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 6",' ') < 0 then begin
                  RcStatus := GrKeyRef."Then Reference 6";
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 6" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 6",' ') < 0 then begin
                    RcStatus := GrKeyRef."Then Reference 6";
                  end;
                end;
              end;
            end;
          GrKeyRef."Comp. Operator 6"::"greater/equal":
            begin
              if GrKeyRef."If Terminal Key 6" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 6",' ') <= 0 then begin
                  RcStatus := GrKeyRef."Then Reference 6";
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 6" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 6",' ') <= 0 then begin
                    RcStatus := GrKeyRef."Then Reference 6";
                  end;
                end;
              end;
            end;
        end;
        case GrKeyRef."Comp. Operator 7" of
          GrKeyRef."Comp. Operator 7"::smaller:
            begin
              if GrKeyRef."If Terminal Key 7" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 7",' ') > 0 then begin
                  RcStatus := GrKeyRef."Then Reference 7";
                  if not KeyRefCheck1(PiKey,PdDate,PzClock,PcOrder) then begin
                    RcStatus := '';
                  end;
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 7" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 7",' ') > 0 then begin
                    RcStatus := GrKeyRef."Then Reference 7";
                  end;
                end;
              end;
            end;
          GrKeyRef."Comp. Operator 7"::"smaller/equal":
            begin
              if GrKeyRef."If Terminal Key 7" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 7",' ') >= 0 then begin
                  RcStatus := GrKeyRef."Then Reference 7";
                  if not KeyRefCheck1(PiKey,PdDate,PzClock,PcOrder) then begin
                    RcStatus := '';
                  end;
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 7" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 7",' ') >= 0 then begin
                    RcStatus := GrKeyRef."Then Reference 7";
                  end;
                end;
              end;
            end;
          GrKeyRef."Comp. Operator 7"::greater:
            begin
              if GrKeyRef."If Terminal Key 7" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 7",' ') < 0 then begin
                  RcStatus := GrKeyRef."Then Reference 7";
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 7" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 7",' ') < 0 then begin
                    RcStatus := GrKeyRef."Then Reference 7";
                  end;
                end;
              end;
            end;
          GrKeyRef."Comp. Operator 7"::"greater/equal":
            begin
              if GrKeyRef."If Terminal Key 7" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 7",' ') <= 0 then begin
                  RcStatus := GrKeyRef."Then Reference 7";
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 7" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 7",' ') <= 0 then begin
                    RcStatus := GrKeyRef."Then Reference 7";
                  end;
                end;
              end;
            end;
        end;
        case GrKeyRef."Comp. Operator 8" of
          GrKeyRef."Comp. Operator 8"::smaller:
            begin
              if GrKeyRef."If Terminal Key 8" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 8",' ') > 0 then begin
                  RcStatus := GrKeyRef."Then Reference 8";
                  if not KeyRefCheck1(PiKey,PdDate,PzClock,PcOrder) then begin
                    RcStatus := '';
                  end;
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 8" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 8",' ') > 0 then begin
                    RcStatus := GrKeyRef."Then Reference 8";
                  end;
                end;
              end;
            end;
          GrKeyRef."Comp. Operator 8"::"smaller/equal":
            begin
              if GrKeyRef."If Terminal Key 8" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 8",' ') >= 0 then begin
                  RcStatus := GrKeyRef."Then Reference 8";
                  if not KeyRefCheck1(PiKey,PdDate,PzClock,PcOrder) then begin
                    RcStatus := '';
                  end;
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 8" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 8",' ') >= 0 then begin
                    RcStatus := GrKeyRef."Then Reference 8";
                  end;
                end;
              end;
            end;
          GrKeyRef."Comp. Operator 8"::greater:
            begin
              if GrKeyRef."If Terminal Key 8" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 8",' ') < 0 then begin
                  RcStatus := GrKeyRef."Then Reference 8";
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 8" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 8",' ') < 0 then begin
                    RcStatus := GrKeyRef."Then Reference 8";
                  end;
                end;
              end;
            end;
          GrKeyRef."Comp. Operator 8"::"greater/equal":
            begin
              if GrKeyRef."If Terminal Key 8" = PiKey then begin
                if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 8",' ') <= 0 then begin
                  RcStatus := GrKeyRef."Then Reference 8";
                end;
              end;
              if LbOrderEnd then begin
                if GrKeyRef."If Terminal Key 8" = 10 then begin
                  if GuStdServices.TvTimeDiff(PzClock,' ',GrKeyRef."Comp. Clocking 8",' ') <= 0 then begin
                    RcStatus := GrKeyRef."Then Reference 8";
                  end;
                end;
              end;
            end;
        end;
        */
        //end;

        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LzmOrdBegClockPAR(Variable 1113500018)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmOrdBegRefPAR(Variable 1113500019)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmOrdBegInputPAR(Variable 1113500020)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmTaskBegInputPAR(Variable 1113500021)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmDim1BegInputPAR(Variable 1113500022)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmDim2BegInputPAR(Variable 1113500023)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmDim3BegInputPAR(Variable 1113500024)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmDim4BegInputPAR(Variable 1113500025)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LzmOrdEndClockPAR(Variable 1113500027)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmOrdEndRefPAR(Variable 1113500028)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmOrdEndInputPAR(Variable 1113500029)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmTaskEndInputPAR(Variable 1113500030)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmDim1EndInputPAR(Variable 1113500031)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmDim2EndInputPAR(Variable 1113500032)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmDim3EndInputPAR(Variable 1113500033)".


        //Unsupported feature: Property Modification (Dimensions) on "ClockSave(PROCEDURE 3).LcmDim4EndInputPAR(Variable 1113500034)".

}

