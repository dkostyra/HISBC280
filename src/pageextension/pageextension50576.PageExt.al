pageextension 50576 HISpageextension50576 extends "Duty Scheduling Sub/T"
{
    layout
    {
        modify(AddIn)
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GfTimeProcessing(Variable 1000000001)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfTimeProcessing : "Time Processing/T .NET";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfTimeProcessing : "Time Processing/T JS";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500008)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    //Unsupported feature: Parameter Insertion (Parameter: PdDate) (ParameterCollection) on "FillNumTimeType(PROCEDURE 11)".



    //Unsupported feature: Code Modification on "FillNumTimeType(PROCEDURE 11)".

    //procedure FillNumTimeType();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    //FillNumTimeType

    RtText := '';
    #4..249
              end;
            end;
            if LbFlag then begin
              LnmNum[1,1] := GrTimeType."Num. Employee Monday";
              LnmNum[1,2] := GrTimeType."Num. Employee Tuesday";
              LnmNum[1,3] := GrTimeType."Num. Employee Wednesday";
    #256..556
                              end;
                            end;
                          end;
                      end;
                    end;
                  end;
    #563..795
    end;

    exit(RtText);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..252
              if PdDate <> 0D then begin
                if GrTimeType."Capacity from Date" <> 0D then begin
                  if GrTimeType."Capacity from Date" > PdDate then begin
                    LbFlag := false;
                  end else begin
                    if GrTimeType."Capacity to Date" <> 0D then begin
                      if GrTimeType."Capacity to Date" < PdDate then begin
                        LbFlag := false;
    #560..562
                end else begin
                  if GrTimeType."Capacity to Date" <> 0D then begin
                    if GrTimeType."Capacity to Date" < PdDate then begin
                      LbFlag := false;
                    end;
                  end;
                end;
              end;
            end;
            if LbFlag then begin
    #253..798
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: lStringBuilder) (VariableCollection) on "FillAddIn(PROCEDURE 1000000000)".



    //Unsupported feature: Code Modification on "FillAddIn(PROCEDURE 1000000000)".

    //procedure FillAddIn();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    //FillAddIn

    CurrPage.AddIn.ShowAddIn(PbWindow);

    if not GrOrgGroup.Get(PcOrgGroupNo) then begin
      exit;
    end;

    if GrOrgGroup."Output Time Range" = GrOrgGroup."Output Time Range"::Date then begin
      GiColumnWidth := 85;
    end else begin
      GiColumnWidth := 95;
    end;

    CurrPage.AddIn.Init();
    CurrPage.AddIn.SetColumnWidth(GiColumnWidth);

    GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
    GdnOrgGroupLineColumn.Name := 'Number';
    GdnOrgGroupLineColumn.Caption := FieldCaption(Rec.Number);
    CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

    GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
    GdnOrgGroupLineColumn.Name := 'Description';
    GdnOrgGroupLineColumn.Caption := FieldCaption(Rec.Description);
    CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

    GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
    GdnOrgGroupLineColumn.Name := 'LineTypeInternal';
    GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Line Type");
    GdnOrgGroupLineColumn.IsVisible := false;
    CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

    if not GbDEAEmployeeField then begin
      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'Status';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec.Status);
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'LineType';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Line Type");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GrTimeAcc.Reset;
      GrTimeAcc.SetRange(GrTimeAcc."DS/Balance/Plan/Target Month",1,3);
      if GrTimeAcc.Find('-') then begin
        GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
        GdnOrgGroupLineColumn.Name := 'Balancecalculated';
        GdnOrgGroupLineColumn.Caption := 'Beschreibung';
        CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

        GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
        GdnOrgGroupLineColumn.Name := 'PlannedTimeperMonth';
        GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Planned Time per Month");
        CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

        GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
        GdnOrgGroupLineColumn.Name := 'TargetTimeperMonth';
        GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Target Time per Month");
        CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);
      end;

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'ValueCarFwd';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Value Car. Fwd.");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'BalancePeriod';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Balance Period");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'RemVacationBeginPeriod';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Rem. Vacation Begin Period");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'RemVacationEndPeriod';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Rem. Vacation End Period");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'Target';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec.Target);
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'Present';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec.Present);
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'EmploymentDate';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Employment Date");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'LeavingDate';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Leaving Date");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'DepartmentNo';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Department No.");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'DivisionNo';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Division No.");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'ActivityNo';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Activity No.");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'CompanyNo';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Company No.");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'PayGroupNo';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Pay Group No.");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'GroupNo1';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Group No. 1");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'GroupNo2';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Group No. 2");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'GroupNo3';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Group No. 3");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
      GdnOrgGroupLineColumn.Name := 'TimeObjectNo';
      GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Time Object No.");
      CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

      GrTimeAcc.Reset;
      GrTimeAcc.SetRange(GrTimeAcc."DS/Balance/Plan/Target Month",1,3);
      if GrTimeAcc.Find('-') then begin
        GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
        GdnOrgGroupLineColumn.Name := 'BalancefromDate';
        GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Balance from Date");
        CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

        GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
        GdnOrgGroupLineColumn.Name := 'BalancetoDate';
        GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Balance to Date");
        CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

        GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
        GdnOrgGroupLineColumn.Name := 'BalancecalcfromDate';
        GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Balance calc. from Date");
        CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);

        GdnOrgGroupLineColumn := GdnOrgGroupLineColumn.OrgGroupLineColumn();
        GdnOrgGroupLineColumn.Name := 'BalancecalctoDate';
        GdnOrgGroupLineColumn.Caption := FieldCaption(Rec."Balance calc. to Date");
        CurrPage.AddIn.AddOrgGroupLineColumn(GdnOrgGroupLineColumn);
      end;
    end;

    LdDate := PdFrDat;
    repeat
      GdnMatrixColumn := GdnMatrixColumn.MatrixColumn();
      GdnMatrixColumn.Name := Format(LdDate);

      GdnMatrixColumn.FontColor := 0;
      GdnMatrixColumn.BackColor := 0;

      if GrOrgGroup."Output Time Range" = GrOrgGroup."Output Time Range"::Date then begin
        if (LdDate <> 0D) then begin
          GrDate.Reset;
          GrDate.SetRange(GrDate."Period Type",GrDate."Period Type"::Date);
          GrDate.SetRange(GrDate."Period Start",LdDate);
          if GrDate.Find('-') then begin
            if GrSetup2."GE/Control Working Days" then begin
              case GrDate."Period No." of
                1:
                  begin
                    if not GrSetup2."GE/Monday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                2:
                  begin
                    if not GrSetup2."GE/Tuesday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                3:
                  begin
                    if not GrSetup2."GE/Wednesday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                4:
                  begin
                    if not GrSetup2."GE/Thursday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                5:
                  begin
                    if not GrSetup2."GE/Friday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                6:
                  begin
                    if not GrSetup2."GE/Saturday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                7:
                  begin
                    if not GrSetup2."GE/Sunday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
              end;
            end else begin
              if (GrDate."Period No." = 6) or (GrDate."Period No." = 7) then begin
                GdnMatrixColumn.FontColor := 255;
              end;
            end;
          end;

          GdnMatrixColumn.Caption := Format(LdDate,0,'<Weekday Text,2> <Day,2>.<Month,2>.<Year>');

          GrCalendar.Reset;
          GrCalendar.SetRange(GrCalendar."State No.",GrSetup."GE/State No.");
          GrCalendar.SetRange(GrCalendar."Current Date",LdDate);
          if GrCalendar.Find('-') then begin
            if GrCalendar."TA No. Public Holiday" <> '' then begin
              if GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") then begin
                if (GrTimeAcc."Class (General)" = GrTimeAcc."Class (General)"::"Public Holiday") and
                   (GrTimeAcc."Pre-Pub. Holiday no Output EP" = false) then begin
                  GdnMatrixColumn.FontColor := 255;
                  GdnMatrixColumn.Caption := GrTimeAcc.Symbol + ' ' + Format(LdDate);
                end;
              end;
            end;
          end;
        end;
      end else begin
        if (LdDate <> 0D) then begin
          LiTotalDays := LdDate - PdFrDat;
          LiDay := Round((LiTotalDays / 24) - 0.5,1);
          LiHours := LiTotalDays mod 24;
          LtHours := Format(LiHours);
          while StrLen(LtHours) < 2 do begin
            LtHours := '0' + LtHours;
          end;
          LtHours := LtHours + ':00';
          LdDate2 := PdFrDat + LiDay;
          if LdDate2 < PdFrDat then begin
            LdDate2 := PdFrDat;
          end;
          GrDate.Reset;
          GrDate.SetRange(GrDate."Period Type",GrDate."Period Type"::Date);
          GrDate.SetRange(GrDate."Period Start",LdDate2);
          if GrDate.Find('-') then begin
            if GrSetup2."GE/Control Working Days" then begin
              case GrDate."Period No." of
                1:
                  begin
                    if not GrSetup2."GE/Monday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                2:
                  begin
                    if not GrSetup2."GE/Tuesday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                3:
                  begin
                    if not GrSetup2."GE/Wednesday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                4:
                  begin
                    if not GrSetup2."GE/Thursday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                5:
                  begin
                    if not GrSetup2."GE/Friday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                6:
                  begin
                    if not GrSetup2."GE/Saturday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
                7:
                  begin
                    if not GrSetup2."GE/Sunday Working Day" then begin
                      GdnMatrixColumn.FontColor := 255;
                    end;
                  end;
              end;
            end else begin
              if (GrDate."Period No." = 6) or (GrDate."Period No." = 7) then begin
                GdnMatrixColumn.FontColor := 255;
              end;
            end;
          end;
          if (LiHours = 0) or (LiHours = 12) then begin
            GdnMatrixColumn.FontColor := 255;
          end;

          GdnMatrixColumn.Caption := Format(LdDate2,0,'<Day,2>.<Month,2>./ ') + LtHours;

          GrCalendar.Reset;
          GrCalendar.SetRange(GrCalendar."State No.",GrSetup."GE/State No.");
          GrCalendar.SetRange(GrCalendar."Current Date",LdDate2);
          if GrCalendar.Find('-') then begin
            if GrCalendar."TA No. Public Holiday" <> '' then begin
              if GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") then begin
                if (GrTimeAcc."Class (General)" = GrTimeAcc."Class (General)"::"Public Holiday") and
                   (GrTimeAcc."Pre-Pub. Holiday no Output EP" = false) then begin
                  GdnMatrixColumn.FontColor := 255;
                end;
              end;
            end;
          end;
        end;
      end;

      CurrPage.AddIn.AddMatrixColumn(GdnMatrixColumn);

      LdDate := LdDate + 1;
    until LdDate > PdToDat;

    CurrPage.AddIn.CreateMatrix();

    Rec.Reset;
    Rec.SetRange("Organization Group No.",PcOrgGroupNo);
    if Rec.Find('-') then begin
      GdnOrgGroupLineHelper := GdnOrgGroupLineHelper.OrgGroupLineHelper(Rec.Count);

      repeat
        GdnOrgGroupLineHelper.NewRecord();
        GdnOrgGroupLineHelper.AddField('OrganizationGroupNo',Rec."Organization Group No.");
        GdnOrgGroupLineHelper.AddField('LineNo',Rec."Line No.");
        GdnOrgGroupLineHelper.AddField('EmployeeNo',Rec."Employee No.");
        GdnOrgGroupLineHelper.AddField('Number',Rec.Number);
        GdnOrgGroupLineHelper.AddField('Description',Rec.Description);
        GdnOrgGroupLineHelper.AddField('Status',Format(Rec.Status));
        GdnOrgGroupLineHelper.AddField('LineTypeInternal',Rec."Line Type");
        GdnOrgGroupLineHelper.AddField('LineType',Format(Rec."Line Type"));
        GdnOrgGroupLineHelper.AddField('Balancecalculated',Rec."Balance calculated");
        GdnOrgGroupLineHelper.AddField('PlannedTimeperMonth',Rec."Planned Time per Month");
        GdnOrgGroupLineHelper.AddField('TargetTimeperMonth',Rec."Target Time per Month");
        GdnOrgGroupLineHelper.AddField('ValueCarFwd',Rec."Value Car. Fwd.");
        GdnOrgGroupLineHelper.AddField('BalancePeriod',Rec."Balance Period");
        GdnOrgGroupLineHelper.AddField('BalanceTotal',Rec."Balance Total");
        GdnOrgGroupLineHelper.AddField('RemVacationBeginPeriod',Rec."Rem. Vacation Begin Period");
        GdnOrgGroupLineHelper.AddField('RemVacationEndPeriod',Rec."Rem. Vacation End Period");
        GdnOrgGroupLineHelper.AddField('Target',Rec.Target);
        GdnOrgGroupLineHelper.AddField('Present',Rec.Present);
        GdnOrgGroupLineHelper.AddField('EmploymentDate',Format(Rec."Employment Date"));
        GdnOrgGroupLineHelper.AddField('LeavingDate',Format(Rec."Leaving Date"));
        GdnOrgGroupLineHelper.AddField('DepartmentNo',Rec."Department No.");
        GdnOrgGroupLineHelper.AddField('DivisionNo',Rec."Division No.");
        GdnOrgGroupLineHelper.AddField('ActivityNo',Rec."Activity No.");
        GdnOrgGroupLineHelper.AddField('CompanyNo',Rec."Company No.");
        GdnOrgGroupLineHelper.AddField('PayGroupNo',Rec."Pay Group No.");
        GdnOrgGroupLineHelper.AddField('GroupNo1',Rec."Group No. 1");
        GdnOrgGroupLineHelper.AddField('GroupNo2',Rec."Group No. 2");
        GdnOrgGroupLineHelper.AddField('GroupNo3',Rec."Group No. 3");
        GdnOrgGroupLineHelper.AddField('TimeObjectNo',Rec."Time Object No.");
        GdnOrgGroupLineHelper.AddField('BalancefromDate',Format(Rec."Balance from Date"));
        GdnOrgGroupLineHelper.AddField('BalancetoDate',Format(Rec."Balance to Date"));
        GdnOrgGroupLineHelper.AddField('BalancecalcfromDate',Format(Rec."Balance calc. from Date"));
        GdnOrgGroupLineHelper.AddField('BalancecalctoDate',Format(Rec."Balance calc. to Date"));
        GdnOrgGroupLineHelper.AddRecord();
      until Rec.Next = 0;
    end;

    CurrPage.AddIn.AddOrgGroupLines(GdnOrgGroupLineHelper);
    CurrPage.AddIn.FillMatrix(Format(PdFrDat),Format(PdToDat));
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..354
    lStringBuilder := lStringBuilder.StringBuilder();
    lStringBuilder.Append('<OrgGroupLine>');

    #355..357
      repeat
        lStringBuilder.Append('<Record>');
        lStringBuilder.Append('<OrganizationGroupNo>' + Rec."Organization Group No." + '</OrganizationGroupNo>');
        lStringBuilder.Append('<LineNo>' + Format(Rec."Line No.") + '</LineNo>');
        lStringBuilder.Append('<EmployeeNo>' + Rec."Employee No." + '</EmployeeNo>');
        lStringBuilder.Append('<Number>' + Rec.Number + '</Number>');
        lStringBuilder.Append('<Description>' + Rec.Description + '</Description>');
        lStringBuilder.Append('<Status>' + Format(Rec.Status) + '</Status>');
        lStringBuilder.Append('<LineTypeInternal>' + Format(Rec."Line Type",0,9) + '</LineTypeInternal>');
        lStringBuilder.Append('<LineType>' + Format(Rec."Line Type") + '</LineType>');
        lStringBuilder.Append('<Balancecalculated>' + Format(Rec."Balance calculated") + '</Balancecalculated>');
        lStringBuilder.Append('<PlannedTimeperMonth>' + Format(Rec."Planned Time per Month") + '</PlannedTimeperMonth>');
        lStringBuilder.Append('<TargetTimeperMonth>' + Format(Rec."Target Time per Month") + '</TargetTimeperMonth>');
        lStringBuilder.Append('<ValueCarFwd>' + Format(Rec."Value Car. Fwd.") + '</ValueCarFwd>');
        lStringBuilder.Append('<BalancePeriod>' + Format(Rec."Balance Period") + '</BalancePeriod>');
        lStringBuilder.Append('<BalanceTotal>' + Format(Rec."Balance Total") + '</BalanceTotal>');
        lStringBuilder.Append('<RemVacationBeginPeriod>' + Format(Rec."Rem. Vacation Begin Period") + '</RemVacationBeginPeriod>');
        lStringBuilder.Append('<RemVacationEndPeriod>' + Format(Rec."Rem. Vacation End Period") + '</RemVacationEndPeriod>');
        lStringBuilder.Append('<Target>' + Format(Rec.Target) + '</Target>');
        lStringBuilder.Append('<Present>' + Format(Rec.Present) + '</Present>');
        lStringBuilder.Append('<EmploymentDate>' + Format(Rec."Employment Date") + '</EmploymentDate>');
        lStringBuilder.Append('<LeavingDate>' + Format(Rec."Leaving Date") + '</LeavingDate>');
        lStringBuilder.Append('<DepartmentNo>' + Rec."Department No." + '</DepartmentNo>');
        lStringBuilder.Append('<DivisionNo>' + Rec."Division No." + '</DivisionNo>');
        lStringBuilder.Append('<ActivityNo>' + Rec."Activity No." + '</ActivityNo>');
        lStringBuilder.Append('<CompanyNo>' + Rec."Company No." + '</CompanyNo>');
        lStringBuilder.Append('<PayGroupNo>' + Rec."Pay Group No." + '</PayGroupNo>');
        lStringBuilder.Append('<GroupNo1>' + Rec."Group No. 1" + '</GroupNo1>');
        lStringBuilder.Append('<GroupNo2>' + Rec."Group No. 2" + '</GroupNo2>');
        lStringBuilder.Append('<GroupNo3>' + Rec."Group No. 3" + '</GroupNo3>');
        lStringBuilder.Append('<TimeObjectNo>' + Rec."Time Object No." + '</TimeObjectNo>');
        lStringBuilder.Append('<BalancefromDate>' + Format(Rec."Balance from Date") + '</BalancefromDate>');
        lStringBuilder.Append('<BalancetoDate>' + Format(Rec."Balance to Date") + '</BalancetoDate>');
        lStringBuilder.Append('<BalancecalcfromDate>' + Format(Rec."Balance calc. from Date") + '</BalancecalcfromDate>');
        lStringBuilder.Append('<BalancecalctoDate>' + Format(Rec."Balance calc. to Date") + '</BalancecalctoDate>');
        lStringBuilder.Append('</Record>');
    #396..398
    lStringBuilder.Append('</OrgGroupLine>');
    CurrPage.AddIn.AddOrgGroupLines(lStringBuilder.ToString());

    CurrPage.AddIn.FillMatrix(Format(PdFrDat),Format(PdToDat));
    */
    //end;


    //Unsupported feature: Code Modification on "OnFormatInternal(PROCEDURE 1000000001)".

    //procedure OnFormatInternal();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    //OnFormatInternal

    if not GrOrgGroup.Get("Organization Group No.") then begin
    #4..760
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(1,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.1":
            begin
    #768..772
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(2,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.2":
            begin
    #780..784
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(3,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.3":
            begin
    #792..796
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(4,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.4":
            begin
    #804..808
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(5,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.5":
            begin
    #816..820
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(6,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.6":
            begin
    #828..832
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(7,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.7":
            begin
    #840..844
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(8,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.8":
            begin
    #852..856
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(9,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.9":
            begin
    #864..868
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(10,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.10":
            begin
    #876..880
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(11,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.11":
            begin
    #888..892
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(24,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.12":
            begin
    #900..904
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(25,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.13":
            begin
    #912..916
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(26,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.14":
            begin
    #924..928
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(27,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.15":
            begin
    #936..940
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(28,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.16":
            begin
    #948..952
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(29,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.17":
            begin
    #960..964
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(30,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.18":
            begin
    #972..976
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(31,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.19":
            begin
    #984..988
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(32,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Qual.20":
            begin
    #996..1000
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(33,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Day Obj.":
            begin
    #1008..1072
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(12,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::Late:
            begin
    #1080..1082
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(13,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::Night:
            begin
    #1090..1092
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(14,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::Normal:
            begin
    #1100..1102
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(15,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::Special:
            begin
    #1110..1112
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(16,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"N.Dept.":
            begin
    #1120..1122
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(17,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"N.Order":
            begin
    #1130..1132
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(18,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"N.Task":
            begin
    #1140..1142
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(19,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"N.Dim.1":
            begin
    #1150..1152
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(20,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"N.Dim.2":
            begin
    #1160..1162
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(21,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"N.Dim.3":
            begin
    #1170..1172
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(22,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"N.Dim.4":
            begin
    #1180..1182
              GiBoxColor := 8421504;
              GiLineColor := 8421504;

              Text := FillNumTimeType(23,LiWeekday,LnNum,LnExam,LnmActivity);
            end;
          "Line Type"::"Org-Value":
            begin
    #1190..2754
      GtToolTip := GtRemark;
    end;
    CurrPage.AddIn.OnFormatBack(PiRow, PiColumn, GtValue, GtToolTip, GbEditable, GbIsOthers, GbRemark, GbFontBold, GbFontItalic, GiFontColor, GiBoxColor, GiLineColor, GiMaxLength);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..763
              Text := FillNumTimeType(LdPeriodBegin,1,LiWeekday,LnNum,LnExam,LnmActivity);
    #765..775
              Text := FillNumTimeType(LdPeriodBegin,2,LiWeekday,LnNum,LnExam,LnmActivity);
    #777..787
              Text := FillNumTimeType(LdPeriodBegin,3,LiWeekday,LnNum,LnExam,LnmActivity);
    #789..799
              Text := FillNumTimeType(LdPeriodBegin,4,LiWeekday,LnNum,LnExam,LnmActivity);
    #801..811
              Text := FillNumTimeType(LdPeriodBegin,5,LiWeekday,LnNum,LnExam,LnmActivity);
    #813..823
              Text := FillNumTimeType(LdPeriodBegin,6,LiWeekday,LnNum,LnExam,LnmActivity);
    #825..835
              Text := FillNumTimeType(LdPeriodBegin,7,LiWeekday,LnNum,LnExam,LnmActivity);
    #837..847
              Text := FillNumTimeType(LdPeriodBegin,8,LiWeekday,LnNum,LnExam,LnmActivity);
    #849..859
              Text := FillNumTimeType(LdPeriodBegin,9,LiWeekday,LnNum,LnExam,LnmActivity);
    #861..871
              Text := FillNumTimeType(LdPeriodBegin,10,LiWeekday,LnNum,LnExam,LnmActivity);
    #873..883
              Text := FillNumTimeType(LdPeriodBegin,11,LiWeekday,LnNum,LnExam,LnmActivity);
    #885..895
              Text := FillNumTimeType(LdPeriodBegin,24,LiWeekday,LnNum,LnExam,LnmActivity);
    #897..907
              Text := FillNumTimeType(LdPeriodBegin,25,LiWeekday,LnNum,LnExam,LnmActivity);
    #909..919
              Text := FillNumTimeType(LdPeriodBegin,26,LiWeekday,LnNum,LnExam,LnmActivity);
    #921..931
              Text := FillNumTimeType(LdPeriodBegin,27,LiWeekday,LnNum,LnExam,LnmActivity);
    #933..943
              Text := FillNumTimeType(LdPeriodBegin,28,LiWeekday,LnNum,LnExam,LnmActivity);
    #945..955
              Text := FillNumTimeType(LdPeriodBegin,29,LiWeekday,LnNum,LnExam,LnmActivity);
    #957..967
              Text := FillNumTimeType(LdPeriodBegin,30,LiWeekday,LnNum,LnExam,LnmActivity);
    #969..979
              Text := FillNumTimeType(LdPeriodBegin,31,LiWeekday,LnNum,LnExam,LnmActivity);
    #981..991
              Text := FillNumTimeType(LdPeriodBegin,32,LiWeekday,LnNum,LnExam,LnmActivity);
    #993..1003
              Text := FillNumTimeType(LdPeriodBegin,33,LiWeekday,LnNum,LnExam,LnmActivity);
    #1005..1075
              Text := FillNumTimeType(LdPeriodBegin,12,LiWeekday,LnNum,LnExam,LnmActivity);
    #1077..1085
              Text := FillNumTimeType(LdPeriodBegin,13,LiWeekday,LnNum,LnExam,LnmActivity);
    #1087..1095
              Text := FillNumTimeType(LdPeriodBegin,14,LiWeekday,LnNum,LnExam,LnmActivity);
    #1097..1105
              Text := FillNumTimeType(LdPeriodBegin,15,LiWeekday,LnNum,LnExam,LnmActivity);
    #1107..1115
              Text := FillNumTimeType(LdPeriodBegin,16,LiWeekday,LnNum,LnExam,LnmActivity);
    #1117..1125
              Text := FillNumTimeType(LdPeriodBegin,17,LiWeekday,LnNum,LnExam,LnmActivity);
    #1127..1135
              Text := FillNumTimeType(LdPeriodBegin,18,LiWeekday,LnNum,LnExam,LnmActivity);
    #1137..1145
              Text := FillNumTimeType(LdPeriodBegin,19,LiWeekday,LnNum,LnExam,LnmActivity);
    #1147..1155
              Text := FillNumTimeType(LdPeriodBegin,20,LiWeekday,LnNum,LnExam,LnmActivity);
    #1157..1165
              Text := FillNumTimeType(LdPeriodBegin,21,LiWeekday,LnNum,LnExam,LnmActivity);
    #1167..1175
              Text := FillNumTimeType(LdPeriodBegin,22,LiWeekday,LnNum,LnExam,LnmActivity);
    #1177..1185
              Text := FillNumTimeType(LdPeriodBegin,23,LiWeekday,LnNum,LnExam,LnmActivity);
    #1187..2757
    */
    //end;
}

