pageextension 50481 HISpageextension50481 extends "Soft-Terminal Clockings/T"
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
    }
    actions
    {
        modify(BtnOK)
        {
            ApplicationArea = All;
        }
        modify(BtnCancel)
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GfTimeProcessing(Variable 1113500035)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfTimeProcessing : "Time Processing/T .NET";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfTimeProcessing : "Time Processing/T JS";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500028)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GrTimeAcc: Record "Time Account/T";

    var
        TgError011: Label 'Clocking not correct -> Absence must be ended';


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
          case GoClock of
            GoClock::"P.Info":
              begin
                if GrEmployee."Soft-Term. Empl-Info Inactive" then begin
                  Message(TgError001);
                end else begin
                  Clear(GfSoftTermList);
                  if not GrSetup2."CC/Soft Term. Password+User ID" then begin
                    GfSoftTermList.SetTableView(GrEmployee);
                  end else begin
                    GfSoftTermList.Def1(GrEmployee."No.");
                  end;
                  GfSoftTermList.RunModal;
                end;
              end;
            GoClock::"P.Akte":
              begin
                if GrEmployee."Soft-Term. Empl-File Inactive" then begin
                  Message(TgError001);
                end else begin
                  Clear(GfEmployeeFile);
                  GfEmployeeFile.Def(GrEmployee."No.",true);
                  GfEmployeeFile.RunModal;
                end;
              end;
            GoClock::"Antr.stellen":
              begin
                if GrEmployee."Soft-Term. Make Vac. Inactive" then begin
                  Message(TgError001);
                end else begin
                  Clear(GfADApplMakeList);
                  GfADApplMakeList.Def(GrEmployee."No.");
                  GfADApplMakeList.RunModal;
                end;
              end;
            GoClock::"Antr.genehmigen":
              begin
                if GrEmployee."Soft-Term. Appr. Vac. Inactive" then begin
                  Message(TgError001);
                end else begin
                  Clear(GfADApplApproveList);
                  GfADApplApproveList.Def(GrEmployee."No.");
                  GfADApplApproveList.RunModal;
                end;
              end;
            GoClock::ZV:
              begin
                if GrEmployee."ST Appr. TC Inactive" then begin
                  Message(TgError001);
                end else begin
                  if (GrSetup."GE/Customer Parameter" = 'UELZEN') or
                     (GrSetup."GE/Customer Parameter" = 'EFKON') then begin
        //XXX            CLEAR(GfOrderInput);
        //XXX            GfOrderInput.Def(GrEmployee."Nr.");
        //XXX            GfOrderInput.RUNMODAL;
                  end else begin
                    Clear(GfTimeProcessing);
                    case GrSetup2."CC/ST TP Transfer Date" of
                      GrSetup2."CC/ST TP Transfer Date"::Today:
                        begin
                          GfTimeProcessing.Def(GrEmployee."No.",GdDate,true,false);
                        end;
                      GrSetup2."CC/ST TP Transfer Date"::"Day before":
                        begin
                          GfTimeProcessing.Def(GrEmployee."No.",GdDate - 1,true,false);
                        end;
                      GrSetup2."CC/ST TP Transfer Date"::"Begin of Period":
                        begin
                          GfTimeProcessing.Def(GrEmployee."No.",GrSetup."GE/Begin of Current Period",true,false);
                        end;
                    end;
                    GfTimeProcessing.RunModal;
                  end;
                end;
              end;
            GoClock::Korr:
              begin
                if GrEmployee."ST Make Corr. Inactive" then begin
                  Message(TgError001);
                end else begin
        //XXX          CLEAR(GfTimeCorrection);
        //XXX          GfTimeCorrection.Def(GrEmployee."No.");
        //XXX          GfTimeCorrection.RUNMODAL;
                end;
              end;
            GoClock::"ZK.beantragen":
              begin
                if GrEmployee."ST Make Corr. Inactive" then begin
                  Message(TgError001);
                end else begin
                  Clear(GfTCApplMakeList);
                  GfTCApplMakeList.Def(GrEmployee."No.");
                  GfTCApplMakeList.RunModal;
                end;
              end;
            GoClock::"Zk.genehmigen":
              begin
                if GrEmployee."ST Appr. TC Inactive" then begin
                  Message(TgError001);
                end else begin
                  Clear(GfTCApplApproveList);
                  GfTCApplApproveList.Def(GrEmployee."No.");
                  GfTCApplApproveList.RunModal;
                end;
              end;
            else
              begin
                if GiKey <> 0 then begin
                  LbFlag := true;
                  if (GiKey = 1) and (GrEmployee."Soft-Term. Coming Inactive" = true) then begin
                    LbFlag := false;
                  end;
                  if (GiKey = 2) and (GrEmployee."Soft-Term. Leaving Inactive" = true) then begin
                    LbFlag := false;
                  end;
                  if (GiKey = 3) and (GrEmployee."Soft-Term. Errand Inactive" = true) then begin
                    LbFlag := false;
                  end;
                  if (GiKey = 5) and (GrEmployee."Soft-Term. Break Inactive" = true) then begin
                    LbFlag := false;
                  end;
                  if not LbFlag then begin
                    Message(TgError001);
                  end else begin
                    LbFlag := true;
                    if GrSetup2."CC/Soft-Term. Clocking-Check" then begin
                      LiLastKey := GuStdServices.StatusLastClock(GrEmployee,GdDate);
                      LiLastKeyFollDay := GuStdServices.StatusLastClock(GrEmployee,GdDate+1);
                      if LiLastKeyFollDay = 0 then begin
                        if GiKey = 1 then begin
                          if (LiLastKey = 1) then begin
                            Message(TgError004);
                            LbFlag := false;
                          end;
                          if (LiLastKey = 3) then begin
                            Message(TgError005);
                            LbFlag := false
                          end;
                          if (LiLastKey = 5) then begin
                            Message(TgError006);
                            LbFlag := false
                          end;
                        end;
                        if GiKey = 2 then begin
                          if (LiLastKey = 2) then begin
                            Message(TgError002);
                            LbFlag := false
                          end;
                          if (LiLastKey = 3) then begin
                            Message(TgError005);
                            LbFlag := false
                          end;
                          if (LiLastKey = 5) then begin
                            Message(TgError006);
                            LbFlag := false
                          end;
                        end;
                        if GiKey = 3 then begin
                          if (LiLastKey = 2) then begin
                            Message(TgError002);
                            LbFlag := false
                          end;
                          if (LiLastKey = 5) then begin
                            Message(TgError006);
                            LbFlag := false
                          end;
                        end;
                        if GiKey = 5 then begin
                          if (LiLastKey = 2) then begin
                            Message(TgError002);
                            LbFlag := false
                          end;
                          if (LiLastKey = 3) then begin
                            Message(TgError005);
                            LbFlag := false
                          end;
                        end;
                      end else begin
                        if GiKey = 1 then begin
                          if (LiLastKeyFollDay = 1) then begin
                            Message(TgError004);
                            LbFlag := false;
                          end;
                          if (LiLastKeyFollDay = 3) then begin
                            Message(TgError005);
                            LbFlag := false
                          end;
                          if (LiLastKeyFollDay = 5) then begin
                            Message(TgError006);
                            LbFlag := false
                          end;
                        end;
                        if GiKey = 2 then begin
                          if (LiLastKeyFollDay = 0) then begin
                            Message(TgError002);
                            LbFlag := false;
                          end;
                          if (LiLastKeyFollDay = 2) then begin
                            Message(TgError002);
                            LbFlag := false
                          end;
                          if (LiLastKeyFollDay = 3) then begin
                            Message(TgError005);
                            LbFlag := false
                          end;
                          if (LiLastKeyFollDay = 5) then begin
                            Message(TgError006);
                            LbFlag := false
                          end;
                        end;
                        if GiKey = 3 then begin
                          if (LiLastKeyFollDay = 0) then begin
                            Message(TgError002);
                            LbFlag := false;
                          end;
                          if (LiLastKeyFollDay = 2) then begin
                            Message(TgError002);
                            LbFlag := false
                          end;
                          if (LiLastKeyFollDay = 5) then begin
                            Message(TgError006);
                            LbFlag := false
                          end;
                        end;
                        if GiKey = 5 then begin
                          if (LiLastKeyFollDay = 0) then begin
                            Message(TgError002);
                            LbFlag := false;
                          end;
                          if (LiLastKeyFollDay = 2) then begin
                            Message(TgError002);
                            LbFlag := false
                          end;
                          if (LiLastKeyFollDay = 3) then begin
                            Message(TgError005);
                            LbFlag := false
                          end;
                        end;
                      end;
                    end;
                    if not LbFlag then begin
                      Message(TgError003);
                    end else begin
                      LbFlag := true;
                      if (LiLastKey = 0) then begin
                        if GrSetup2."CC/Soft-Term. Clocking-Check" then begin
                          LiI := 0;
                          repeat
                            LiI := LiI + 1;
                            LiLastKeyPreDay := GuStdServices.StatusLastClock(GrEmployee,GdDate-LiI);
                          until (LiI = 365) or (LiLastKeyPreDay <> 0);
                          if GiKey = 1 then begin
                            if (LiLastKeyPreDay = 1) then begin
                              Message(TgError004);
                              LbFlag := false;
                            end;
                            if (LiLastKeyPreDay = 3) then begin
                              Message(TgError005);
                              LbFlag := false
                            end;
                            if (LiLastKeyPreDay = 5) then begin
                              Message(TgError006);
                              LbFlag := false
                            end;
                          end;
                          if GiKey = 2 then begin
                            if (LiLastKeyPreDay = 0) then begin
                              Message(TgError002);
                              LbFlag := false;
                            end;
                            if (LiLastKeyPreDay = 2) then begin
                              Message(TgError002);
                              LbFlag := false
                            end;
                            if (LiLastKeyPreDay = 3) then begin
                              Message(TgError005);
                              LbFlag := false
                            end;
                            if (LiLastKeyPreDay = 5) then begin
                              Message(TgError006);
                              LbFlag := false
                            end;
                          end;
                          if GiKey = 3 then begin
                            if (LiLastKeyPreDay = 0) then begin
                              Message(TgError002);
                              LbFlag := false;
                            end;
                            if (LiLastKeyPreDay = 2) then begin
                              Message(TgError002);
                              LbFlag := false
                            end;
                            if (LiLastKeyPreDay = 5) then begin
                              Message(TgError006);
                              LbFlag := false
                            end;
                          end;
                          if GiKey = 5 then begin
                            if (LiLastKeyPreDay = 0) then begin
                              Message(TgError002);
                              LbFlag := false;
                            end;
                            if (LiLastKeyPreDay = 2) then begin
                              Message(TgError002);
                              LbFlag := false
                            end;
                            if (LiLastKeyPreDay = 3) then begin
                              Message(TgError005);
                              LbFlag := false
                            end;
                          end;
                        end;
                      end;
                      if not LbFlag then begin
                        Message(TgText009,Format(GdDate - LiI));
                      end;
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
                      LbFlag := true;
                      if (GrSetup."CC/Errand B3 as A2-Record" = true) and (GiKey = 3) then begin
                        if GoLicenseType = GoLicenseType::"Full User" then begin
                          if GuTermServices.TimeClockInsertEmplNo(GrEmployee."No.",'A2',8,
                             GdDate,GzTime,' ',0,'9999','B3','','','','','','',LcmAddOn,LnmAddOn) then begin
                            GuTermServices.TimePlanInsertEmplNo(GrEmployee."No.",GdDate);
                          end;
                        end else begin
                          GuSoftTermServices.BuchungSpeichernPZE(GrEmployee."No.",8,'A2',GdDate,GzTime,'9999','B3',
                            GbError,GtError);

                          if GtError <> '' then begin
                            if GbError then begin
                              Error(GtError);
                            end else begin
                              Message(GtError);
                            end;
                          end;
                        end;
                      end else begin
                        if GrSetup."CC/FDC-Collect later" then begin
                          if GrSetup."CC/Check Col-End at Leaving" then begin
                            LbFlag := FDCLastCollectBegin(GdDate);
                          end;
                        end;
                        if LbFlag then begin
                          if GrSetup2."CC/Coming creates Department" then begin
                            if (GiKey = 1) and (GrEmployee."Department No." <> '') then begin
                              LbFlag1 := true;
                              LbFollDay := false;
                              if GrEmployee."Key Reference No." <> '' then begin
                                if KeyRefCheck(GrEmployee."Key Reference No.",1,GdDate,GzTime,LcOrder) = 'F' then begin
                                  LbFollDay := true;
                                end;
                              end else begin
                                if GrSetup."TP/Def. Key Reference No." <> '' then begin
                                  if KeyRefCheck(GrSetup."TP/Def. Key Reference No.",1,GdDate,
                                     GzTime,LcOrder) = 'F' then begin
                                    LbFollDay := true;
                                  end;
                                end;
                              end;
                              if not LbFollDay then begin
                                GrTimeClock.Reset;
                                GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
                                GrTimeClock.SetRange(GrTimeClock."Current Date",GdDate);
                                if GrTimeClock.Find('-') then begin
                                  repeat
                                    if (GrTimeClock."Coming Clocking Original" <> 0T) and
                                       (GrTimeClock."Coming Ref. Original" <> 'V') then begin
                                      LbFlag1 := false;
                                    end;
                                  until (GrTimeClock.Next = 0) or not LbFlag;
                                end;
                              end else begin
                                GrTimeClock.Reset;
                                GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
                                GrTimeClock.SetRange(GrTimeClock."Current Date",GdDate + 1);
                                if GrTimeClock.Find('-') then begin
                                  repeat
                                    if (GrTimeClock."Coming Clocking Original" <> 0T) then begin
                                      LbFlag1 := false;
                                    end;
                                  until (GrTimeClock.Next = 0) or not LbFlag1;
                                end;
                              end;
                            end;
                            if LbFlag1 then begin
                              if GoLicenseType = GoLicenseType::"Full User" then begin
                                if GuTermServices.TimeClockInsertEmplNo(
                                   GrEmployee."No.",'B4',4,GdDate,GzTime,' ',0,'9999',GrEmployee."Department No.",
                                   '','','','','','',LcmAddOn,LnmAddOn) then begin
                                  GuTermServices.TimePlanInsertEmplNo(GrEmployee."No.",GdDate);
                                end;
                              end else begin
                                GuSoftTermServices.BuchungSpeichernPZE(GrEmployee."No.",4,'B4',GdDate,GzTime,'9999',
                                  GrEmployee."Department No.",GbError,GtError);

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
                          if GoLicenseType = GoLicenseType::"Full User" then begin
                            if GuTermServices.TimeClockInsertEmplNo(
                               GrEmployee."No.",GcRecType,GiKey,GdDate,GzTime,' ',0,'9999',GcInput,'','','','','','',
                                 LcmAddOn,LnmAddOn) then begin
                              GuTermServices.TimePlanInsertEmplNo(GrEmployee."No.",GdDate);
                            end;
                          end else begin
                            GuSoftTermServices.BuchungSpeichernPZE(GrEmployee."No.",GiKey,GcRecType,GdDate,GzTime,'9999',
                              GcInput,GbError,GtError);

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
                      if GrSetup."CC/Coming -> Dept./Activity" then begin
                        if (GiKey = 1) and (GrEmployee."Department No." <> '') and (GrEmployee."Activity No." <> '') then begin
                          GrTimeClock.Reset;
                          GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
                          GrTimeClock.SetRange(GrTimeClock."Current Date",GdDate);
                          if GrTimeClock.Find('-') then begin
                            if GrTimeClock."Order Begin Clock. Orig." = 0T then begin
                              LcOrder := GrEmployee."Department No.";
                              LcTask := GrEmployee."Activity No.";
                              if GoLicenseType = GoLicenseType::"Full User" then begin
                                if GuTermServices.TimeClockInsertEmplNo(GrEmployee."No.",'FC',9,GdDate,GzTime,' ',0,'9999','',
                                   LcOrder,LcTask,'','','','',LcmAddOn,LnmAddOn) then begin
                                  GuTermServices.TimePlanInsertEmplNo(GrEmployee."No.",GdDate);
                                end;
                              end else begin
                                GuSoftTermServices.BuchungSpeichernBDE(GrEmployee."No.",9,'FC',GdDate,GzTime,'9999',
                                  LcOrder,LcTask,'','','','',0,0,'',false,GbError,GtError);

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
                      end;
                      if (LbFlag = true) and (GrSetup."CC/FDC/Leaving stops Parallel" = true) and (GiKey = 2) then begin
                        LiOrdBegNumPAR := 0;
                        LiOrdEndNumPAR := 0;
                        for LiI := 1 to 160 do begin
                          LzmOrdBegClockPAR[LiI] := 0T;
                          LcmOrdBegRefPAR[LiI] := '';
                          LcmOrdBegInputPAR[LiI] := '';
                          LcmTaskBegInputPAR[LiI] := '';
                          LcmDim1BegInputPAR[LiI] := '';
                          LcmDim2BegInputPAR[LiI] := '';
                          LcmDim3BegInputPAR[LiI] := '';
                          LcmDim4BegInputPAR[LiI] := '';
                          LzmOrdEndClockPAR[LiI] := 0T;
                          LcmOrdEndRefPAR[LiI] := '';
                          LcmOrdEndInputPAR[LiI] := '';
                          LcmTaskEndInputPAR[LiI] := '';
                          LcmDim1EndInputPAR[LiI] := '';
                          LcmDim2EndInputPAR[LiI] := '';
                          LcmDim3EndInputPAR[LiI] := '';
                          LcmDim4EndInputPAR[LiI] := '';
                        end;
                        GrTimeClock.Reset;
                        GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
                        GrTimeClock.SetRange(GrTimeClock."Current Date",GdDate);
                        if GrTimeClock.Find('-') then begin
                          repeat
                            if GrTimeClock."Order Begin Clock. Orig. PAR" <> 0T then begin
                              if LiOrdBegNumPAR < 160 then begin
                                LiOrdBegNumPAR := LiOrdBegNumPAR + 1;
                                LzmOrdBegClockPAR[LiOrdBegNumPAR] := GrTimeClock."Order Begin Clock. Orig. PAR";
                                LcmOrdBegRefPAR[LiOrdBegNumPAR] := GrTimeClock."Order Begin Ref. Orig. PAR";
                                LcmOrdBegInputPAR[LiOrdBegNumPAR] := GrTimeClock."Order Begin Entry PAR";
                                LcmTaskBegInputPAR[LiOrdBegNumPAR] := GrTimeClock."Task Begin Entry PAR";
                                LcmDim1BegInputPAR[LiOrdBegNumPAR] := GrTimeClock."Dimension 1 Begin Entry PAR";
                                LcmDim2BegInputPAR[LiOrdBegNumPAR] := GrTimeClock."Dimension 2 Begin Entry PAR";
                                LcmDim3BegInputPAR[LiOrdBegNumPAR] := GrTimeClock."Dimension 3 Begin Entry PAR";
                                LcmDim4BegInputPAR[LiOrdBegNumPAR] := GrTimeClock."Dimension 4 Begin Entry PAR";
                              end;
                            end;
                            if GrTimeClock."Order End Clock. Orig. PAR" <> 0T then begin
                              if LiOrdEndNumPAR < 160 then begin
                                LiOrdEndNumPAR := LiOrdEndNumPAR + 1;
                                LzmOrdEndClockPAR[LiOrdEndNumPAR] := GrTimeClock."Order End Clock. Orig. PAR";
                                LcmOrdEndRefPAR[LiOrdEndNumPAR] := GrTimeClock."Order End Ref. Orig. PAR";
                                LcmOrdEndInputPAR[LiOrdEndNumPAR] := GrTimeClock."Order End Entry PAR";
                                LcmTaskEndInputPAR[LiOrdEndNumPAR] := GrTimeClock."Task End Entry PAR";
                                LcmDim1EndInputPAR[LiOrdEndNumPAR] := GrTimeClock."Dimension 1 End Entry PAR";
                                LcmDim2EndInputPAR[LiOrdEndNumPAR] := GrTimeClock."Dimension 2 End Entry PAR";
                                LcmDim3EndInputPAR[LiOrdEndNumPAR] := GrTimeClock."Dimension 3 End Entry PAR";
                                LcmDim4EndInputPAR[LiOrdEndNumPAR] := GrTimeClock."Dimension 4 End Entry PAR";
                              end;
                            end;
                          until GrTimeClock.Next = 0;
                        end;
                        for LiI := 1 to LiOrdBegNumPAR do begin
                          for LiJ := 1 to LiOrdEndNumPAR do begin
                            if (LzmOrdBegClockPAR[LiI] <> 0T) and (LzmOrdEndClockPAR[LiJ] <> 0T) then begin
                              if GuStdServices.TvTimeDiff(LzmOrdBegClockPAR[LiI],LcmOrdBegRefPAR[LiI],
                                 LzmOrdEndClockPAR[LiJ],LcmOrdEndRefPAR[LiJ]) >= 0 then begin
                                if (LcmOrdBegInputPAR[LiI] = LcmOrdEndInputPAR[LiJ]) and
                                   (LcmTaskBegInputPAR[LiI] = LcmTaskEndInputPAR[LiJ]) and
                                   (LcmDim1BegInputPAR[LiI] = LcmDim1EndInputPAR[LiJ]) and
                                   (LcmDim2BegInputPAR[LiI] = LcmDim2EndInputPAR[LiJ]) and
                                   (LcmDim3BegInputPAR[LiI] = LcmDim3EndInputPAR[LiJ]) and
                                   (LcmDim4BegInputPAR[LiI] = LcmDim4EndInputPAR[LiJ]) then begin
                                  LzmOrdBegClockPAR[LiI] := 0T;
                                  LcmOrdBegRefPAR[LiI] := '';
                                  LcmOrdBegInputPAR[LiI] := '';
                                  LcmTaskBegInputPAR[LiI] := '';
                                  LcmDim1BegInputPAR[LiI] := '';
                                  LcmDim2BegInputPAR[LiI] := '';
                                  LcmDim3BegInputPAR[LiI] := '';
                                  LcmDim4BegInputPAR[LiI] := '';
                                  LzmOrdEndClockPAR[LiJ] := 0T;
                                  LcmOrdEndRefPAR[LiJ] := '';
                                  LcmOrdEndInputPAR[LiJ] := '';
                                  LcmTaskEndInputPAR[LiJ] := '';
                                  LcmDim1EndInputPAR[LiJ] := '';
                                  LcmDim2EndInputPAR[LiJ] := '';
                                  LcmDim3EndInputPAR[LiJ] := '';
                                  LcmDim4EndInputPAR[LiJ] := '';
                                  LiJ := LiOrdEndNumPAR;
                                end;
                              end;
                            end;
                          end;
                        end;
                        LiI := 1;
                        repeat
                          if (LzmOrdBegClockPAR[LiI] <> 0T) and (LcmOrdBegInputPAR[LiI] <> '') then begin
                            if GoLicenseType = GoLicenseType::"Full User" then begin
                              if GuTermServices.TimeClockInsertEmplNo(GrEmployee."No.",'QC',12,GdDate,GzTime,' ',0,'9999','',
                                 LcmOrdBegInputPAR[LiI],LcmTaskBegInputPAR[LiI],LcmDim1BegInputPAR[LiI],
                                 LcmDim2BegInputPAR[LiI],LcmDim3BegInputPAR[LiI],LcmDim4BegInputPAR[LiI],
                                 LcmAddOn,LnmAddOn) then begin
                                GuTermServices.TimePlanInsertEmplNo(GrEmployee."No.",GdDate);
                              end;
                            end else begin
                              GuSoftTermServices.BuchungSpeichernBDE(GrEmployee."No.",12,'QC',GdDate,GzTime,'9999',
                                LcmOrdBegInputPAR[LiI],LcmTaskBegInputPAR[LiI],LcmDim1BegInputPAR[LiI],
                                LcmDim2BegInputPAR[LiI],LcmDim3BegInputPAR[LiI],LcmDim4BegInputPAR[LiI],
                                0,0,'',false,GbError,GtError);

                              if GtError <> '' then begin
                                if GbError then begin
                                  Error(GtError);
                                end else begin
                                  Message(GtError);
                                end;
                              end;
                            end;
                          end;
                          LiI := LiI + 1;
                        until LiI > LiOrdBegNumPAR;
                      end;
                      GwWindowSoftTerm.Close();
                    end;
                  end;
                end;
              end;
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
        #33..55
                    GfSoftTermList.Def(GrEmployee."No.");
        #57..171
                      LiLastKey := GuSoftTermServices.StatusLastClocking(GrEmployee."No.",GdDate);
                      LiLastKeyFollDay := GuSoftTermServices.StatusLastClocking(GrEmployee."No.",GdDate+1);
        #174..201
                          if (LiLastKey = 8) then begin
                            Message(TgError011);
                            LbFlag := false;
        #254..256
        #204..222
                        if GiKey = 8 then begin
                          if GrTimeAcc.Get(GcInput) then begin
                            if GrTimeAcc."ST/Info Clock. Check Present" then begin
                              if (LiLastKey = 0) then begin
                                Message(TgError002);
                                LbFlag := false;
                              end;
                              if (LiLastKey = 2) then begin
                                Message(TgError002);
                                LbFlag := false;
                              end;
                              if (LiLastKey = 3) then begin
                                Message(TgError005);
                                LbFlag := false;
                              end;
                              if (LiLastKey = 5) then begin
                                Message(TgError006);
                                LbFlag := false;
        #460..462
                        end;
        #223..283
                        if GiKey = 8 then begin
                          if GrTimeAcc.Get(GcInput) then begin
                            if GrTimeAcc."ST/Info Clock. Check Present" then begin
                              if (LiLastKeyFollDay = 0) then begin
                                Message(TgError002);
                                LbFlag := false;
                              end;
                              if (LiLastKeyFollDay = 2) then begin
                                Message(TgError002);
                                LbFlag := false;
                              end;
                              if (LiLastKeyFollDay = 3) then begin
                                Message(TgError005);
                                LbFlag := false;
                              end;
                              if (LiLastKeyFollDay = 5) then begin
                                Message(TgError006);
                                LbFlag := false;
        #478..482
        #285..294
                            LiLastKeyPreDay := GuSoftTermServices.StatusLastClocking(GrEmployee."No.",GdDate-LiI);
        #296..356
                          if GiKey = 8 then begin
                            if GrTimeAcc.Get(GcInput) then begin
                              if GrTimeAcc."ST/Info Clock. Check Present" then begin
                                if (LiLastKeyPreDay = 0) then begin
                                  Message(TgError002);
                                  LbFlag := false;
                                end;
                                if (LiLastKeyPreDay = 2) then begin
                                  Message(TgError002);
                                  LbFlag := false;
                                end;
                                if (LiLastKeyPreDay = 3) then begin
                                  Message(TgError005);
                                  LbFlag := false;
                                end;
                                if (LiLastKeyPreDay = 5) then begin
                                  Message(TgError006);
                                  LbFlag := false;
        #439..441
        #510..512
        #359..382
                          GuSoftTermServices.ClockSaveTP(GrEmployee."No.",8,'A2',GdDate,GzTime,'9999','B3',
        #384..449
                                GuSoftTermServices.ClockSaveTP(GrEmployee."No.",4,'B4',GdDate,GzTime,'9999',
        #451..469
                            GuSoftTermServices.ClockSaveTP(GrEmployee."No.",GiKey,GcRecType,GdDate,GzTime,'9999',
        #471..497
                                GuSoftTermServices.ClockSaveFDC(GrEmployee."No.",9,'FC',GdDate,GzTime,'9999',
        #499..515
                        for LiI := 1 to 400 do begin
        #517..539
                              if LiOrdBegNumPAR < 400 then begin
        #541..552
                              if LiOrdEndNumPAR < 400 then begin
        #554..610
                              GuSoftTermServices.ClockSaveFDC(GrEmployee."No.",12,'QC',GdDate,GzTime,'9999',
        #612..637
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

