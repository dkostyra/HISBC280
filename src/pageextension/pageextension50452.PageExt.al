pageextension 50452 HISpageextension50452 extends "Absent Days Matrix/T .NET"
{

    //Unsupported feature: Property Modification (Name) on ""Absent Days Matrix/T .NET"(Page 5056427)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""Absent Days Matrix/T .NET"(Page 5056427)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Absent Days Matrix/T .NET"(Page 5056427)".

    layout
    {
        modify("<GdDate>")
        {
            ApplicationArea = All;
        }
        modify(SendMessage)
        {

            //Unsupported feature: Property Modification (Name) on "SendMessage(Control 1113500014)".


            //Unsupported feature: Property Modification (ControlAddIn) on "SendMessage(Control 1113500014)".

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
        modify(GbInclAllModDea)
        {
            ApplicationArea = All;
        }
        modify(GbInclEmplPlanDea)
        {
            ApplicationArea = All;
        }
        modify(Control1113500000)
        {
            ApplicationArea = All;
        }
        modify(SendMessage)
        {
            Visible = false;
        }

        //Unsupported feature: Property Deletion (CaptionML) on "SendMessage(Control 1113500014)".


        //Unsupported feature: Property Deletion (SourceExpr) on "SendMessage(Control 1113500014)".


        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 1113500012).OnLookup".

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
          GrEmployee1.Reset;
          GrEmployee1.SetRange(GrEmployee1."All Modules Inactive",false);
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
        addafter(GbInclEmplPlanDea)
        {
            field(HISGtFilterTAGroup; GtFilterTAGroup)
            {
                ApplicationArea = All;
                Caption = 'Time Account Group Filter';
                TableRelation = "Time Account Group/T"."No.";

                trigger OnValidate()
                begin
                    MatrixCreate;
                end;
            }
        }
    }
    actions
    {
        modify("-1 Month")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("-1 Week")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("+1 Week")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("+1 Month")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500021)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GrTAGrLine: Record "Time Account Group Line/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GtFilterTAGroup: Text[30];

    var
        "*** AddIn ***": Integer;
        lLanguageHelper: DotNet LanguageHelper2;
        TgField003: Label 'PH';
        lColumnHelper: DotNet ColumnHelper;
        lRowHelper: DotNet RowHelper;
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
        GuStdServices.TvUserAccessCheck('F5056422');

        GrSetup.Get('1');
        GrSetup2.Get('1');

        GdDate := Today;
        MatrixCreate;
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
        #2..6
        */
        //end;

    trigger ControlAddInReady()
    begin
        MatrixCreate;
    end;

    trigger ControlAddInResize()
    begin
    end;

    trigger CellClicked(index: Integer; data: Text)
    begin
    end;


    //Unsupported feature: Code Modification on "EmployeeFilter(PROCEDURE 1)".

    //procedure EmployeeFilter();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GrEmployee.Reset;
    if GtFilterEmployee <> '' then
      GrEmployee.SetFilter(GrEmployee."No.",GtFilterEmployee);
    if GtFilterDepartment <> '' then
      GrEmployee.SetFilter(GrEmployee."Department No.",GtFilterDepartment);
    if GtFilterDivision <> '' then
      GrEmployee.SetFilter(GrEmployee."Division No.",GtFilterDivision);
    if GtFilterActivity <> '' then
      GrEmployee.SetFilter(GrEmployee."Activity No.",GtFilterActivity);
    if GtFilterComp <> '' then
      GrEmployee.SetFilter(GrEmployee."Company No.",GtFilterComp);
    if GtFilterPayGroup <> '' then
      GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtFilterPayGroup);
    if GtFilterGroup1 <> '' then
      GrEmployee.SetFilter(GrEmployee."Group No. 1",GtFilterGroup1);
    if GtFilterGroup2 <> '' then
      GrEmployee.SetFilter(GrEmployee."Group No. 2",GtFilterGroup2);
    if GtFilterGroup3 <> '' then
      GrEmployee.SetFilter(GrEmployee."Group No. 3",GtFilterGroup3);
    if GtFilterTimeObj <> '' then
      GrEmployee.SetFilter(GrEmployee."Time Object No.",GtFilterTimeObj);

    GrEmployee.FilterGroup(4);
    if UpperCase(UserId) <> '' then begin
      GtDynFilter := '';
      GrUserLine.Reset;
      GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
      if GrUserLine.Find('-') then begin
        GtDynFilter := '';
        if (GrUserLine."Org-Value from 1" <> '') and (GrUserLine."Org-Value to 1" <> '') then begin
          if GrUserLine."Org-Form NOT 1" then begin
            GtDynFilter := '<' + GrUserLine."Org-Value from 1" + '|' + '>' + GrUserLine."Org-Value to 1";
          end else begin
            GtDynFilter := GrUserLine."Org-Value from 1" + '..' + GrUserLine."Org-Value to 1";
          end;
        end else begin
          if GrUserLine."Org-Group No. 1" <> '' then begin
            GrOrgGrLine.Reset;
            GrOrgGrLine.SetRange(GrOrgGrLine."Organization Group No.",GrUserLine."Org-Group No. 1");
            if GrOrgGrLine.Find('-') then begin
              repeat
                if GrOrgGrLine."Organization Value" <> '' then begin
                  if GrUserLine."Org-Form NOT 1" then begin
                    if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                      if GtDynFilter = '' then begin
                        GtDynFilter := '<>' + GrOrgGrLine."Organization Value";
                      end else begin
                        GtDynFilter := GtDynFilter + '&<>' + GrOrgGrLine."Organization Value";
                      end;
                    end;
                  end else begin
                    if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                      if GtDynFilter = '' then begin
                        GtDynFilter := GrOrgGrLine."Organization Value";
                      end else begin
                        GtDynFilter := GtDynFilter + '|' + GrOrgGrLine."Organization Value";
                      end;
                    end;
                  end;
                end;
              until GrOrgGrLine.Next = 0;
            end;
          end;
        end;
        if GtDynFilter <> '' then begin
          case GrUserLine."Org-Form 1" of
            GrUserLine."Org-Form 1"::Employee:
              begin
                GrEmployee.SetFilter(GrEmployee."No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::Department:
              begin
                GrEmployee.SetFilter(GrEmployee."Department No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::Division:
              begin
                GrEmployee.SetFilter(GrEmployee."Division No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::Activity:
              begin
                GrEmployee.SetFilter(GrEmployee."Activity No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::Company:
              begin
                GrEmployee.SetFilter(GrEmployee."Company No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::"Pay Group":
              begin
                GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::"Group 1":
              begin
                GrEmployee.SetFilter(GrEmployee."Group No. 1",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::"Group 2":
              begin
                GrEmployee.SetFilter(GrEmployee."Group No. 2",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::"Group 3":
              begin
                GrEmployee.SetFilter(GrEmployee."Group No. 3",GtDynFilter);
              end;
            GrUserLine."Org-Form 1"::"Time Object":
              begin
                GrEmployee.SetFilter(GrEmployee."Time Object No.",GtDynFilter);
              end;
          end;
        end;
        GtDynFilter := '';
        if (GrUserLine."Org-Value from 2" <> '') and (GrUserLine."Org-Value to 2" <> '') then begin
          if GrUserLine."Org-Form NOT 2" then begin
            GtDynFilter := '<' + GrUserLine."Org-Value from 2" + '|' + '>' + GrUserLine."Org-Value to 2";
          end else begin
            GtDynFilter := GrUserLine."Org-Value from 2" + '..' + GrUserLine."Org-Value to 2";
          end;
        end else begin
          if GrUserLine."Org-Group No. 2" <> '' then begin
            GrOrgGrLine.Reset;
            GrOrgGrLine.SetRange(GrOrgGrLine."Organization Group No.",GrUserLine."Org-Group No. 2");
            if GrOrgGrLine.Find('-') then begin
              repeat
                if GrOrgGrLine."Organization Value" <> '' then begin
                  if GrUserLine."Org-Form NOT 2" then begin
                    if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                      if GtDynFilter = '' then begin
                        GtDynFilter := '<>' + GrOrgGrLine."Organization Value";
                      end else begin
                        GtDynFilter := GtDynFilter + '&<>' + GrOrgGrLine."Organization Value";
                      end;
                    end;
                  end else begin
                    if StrLen(GtDynFilter + '|' + GrOrgGrLine."Organization Value") <= 1024 then begin
                      if GtDynFilter = '' then begin
                        GtDynFilter := GrOrgGrLine."Organization Value";
                      end else begin
                        GtDynFilter := GtDynFilter + '|' + GrOrgGrLine."Organization Value";
                      end;
                    end;
                  end;
                end;
              until GrOrgGrLine.Next = 0;
            end;
          end;
        end;
        if GtDynFilter <> '' then begin
          case GrUserLine."Org-Form 2" of
            GrUserLine."Org-Form 2"::Employee:
              begin
                GrEmployee.SetFilter(GrEmployee."No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::Department:
              begin
                GrEmployee.SetFilter(GrEmployee."Department No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::Division:
              begin
                GrEmployee.SetFilter(GrEmployee."Division No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::Activity:
              begin
                GrEmployee.SetFilter(GrEmployee."Activity No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::Company:
              begin
                GrEmployee.SetFilter(GrEmployee."Company No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::"Pay Group":
              begin
                GrEmployee.SetFilter(GrEmployee."Pay Group No.",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::"Group 1":
              begin
                GrEmployee.SetFilter(GrEmployee."Group No. 1",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::"Group 2":
              begin
                GrEmployee.SetFilter(GrEmployee."Group No. 2",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::"Group 3":
              begin
                GrEmployee.SetFilter(GrEmployee."Group No. 3",GtDynFilter);
              end;
            GrUserLine."Org-Form 2"::"Time Object":
              begin
                GrEmployee.SetFilter(GrEmployee."Time Object No.",GtDynFilter);
              end;
          end;
        end;
      end;
    end;
    if not GbInclAllModDea then begin
      GrEmployee.SetRange("All Modules Inactive",false);
    end;
    if not GbInclEmplPlanDea then begin
      GrEmployee.SetRange("Employee Planning Inactive",false);
    end;
    CurrPage.Update(false);
    GrEmployee.FilterGroup(0);
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    //EmployeeFilter

    #1..22
    GrEmployee.SetFilter(GrEmployee."Employment Date",'%1|<=%2',0D,GdDate+30);
    GrEmployee.SetFilter(GrEmployee."Leaving Date",'%1|>=%2',0D,GdDate);

    #191..196
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: LiWeekday) (VariableCollection) on "MatrixCreate(PROCEDURE 1113500000)".


    //Unsupported feature: Variable Insertion (Variable: LbmWorkdays) (VariableCollection) on "MatrixCreate(PROCEDURE 1113500000)".


    //Unsupported feature: Variable Insertion (Variable: LtText) (VariableCollection) on "MatrixCreate(PROCEDURE 1113500000)".


    //Unsupported feature: Variable Insertion (Variable: LiColor) (VariableCollection) on "MatrixCreate(PROCEDURE 1113500000)".



    //Unsupported feature: Code Modification on "MatrixCreate(PROCEDURE 1113500000)".

    //procedure MatrixCreate();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    EmployeeFilter;

    lStringBuilder := lStringBuilder.StringBuilder();

    lStringBuilder.Append('INIT|');
    lStringBuilder.Append(Format(GdDate) + '#');

    LtTemp := '';
    LtTemp := TgField001 + ';' + TgField002;
    lStringBuilder.Append(LtTemp + '#');

    LtTemp := '';
    if GrSetup2."GE/Control Working Days" then begin
      if GrSetup2."GE/Monday Working Day" then begin
        LtTemp := LtTemp + '1';
      end;
      if GrSetup2."GE/Tuesday Working Day" then begin
        if LtTemp <> '' then
          LtTemp := LtTemp + ';';
        LtTemp := LtTemp + '2';
      end;
      if GrSetup2."GE/Wednesday Working Day" then begin
        if LtTemp <> '' then
          LtTemp := LtTemp + ';';
        LtTemp := LtTemp + '3';
      end;
      if GrSetup2."GE/Thursday Working Day" then begin
        if LtTemp <> '' then
          LtTemp := LtTemp + ';';
        LtTemp := LtTemp + '4';
      end;
      if GrSetup2."GE/Friday Working Day" then begin
        if LtTemp <> '' then
          LtTemp := LtTemp + ';';
        LtTemp := LtTemp + '5';
      end;
      if GrSetup2."GE/Saturday Working Day" then begin
        if LtTemp <> '' then
          LtTemp := LtTemp + ';';
        LtTemp := LtTemp + '6';
      end;
      if GrSetup2."GE/Sunday Working Day" then begin
        if LtTemp <> '' then
          LtTemp := LtTemp + ';';
        LtTemp := LtTemp + '7';
      end;
    end else begin
      LtTemp := '1;2;3;4;5';
    end;
    lStringBuilder.Append(LtTemp + '#');

    LtTemp := '';
    GrCalendar.Reset;
    GrCalendar.SetRange(GrCalendar."State No.",GrSetup."GE/State No.");
    GrCalendar.SetRange(GrCalendar."Current Date",GdDate,GdDate + 30);
    if GrCalendar.Find('-') then begin
      repeat
        if GrCalendar."TA No. Public Holiday" <> '' then begin
          if GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") then begin
            if LtTemp <> '' then
              LtTemp := LtTemp + ';';
            LtTemp := LtTemp + Format(GrCalendar."Current Date");
          end;
        end;
      until GrCalendar.Next = 0;
    end;
    lStringBuilder.Append(LtTemp + '#');

    LtTemp := '';
    GrTimeAcc.Reset;
    GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
    if GrTimeAcc.Find('-') then begin
      repeat
        if LtTemp <> '' then
          LtTemp := LtTemp + ';';
        LtTemp := LtTemp + GrTimeAcc."Description 2" + '$' + Format(GrTimeAcc."Color Value Employee Planning");
      until GrTimeAcc.Next = 0;
    end;
    lStringBuilder.Append(LtTemp + '|');

    lStringBuilder.Append('DATAEMPLOYEE|');
    LtTemp := '';
    if GrEmployee.Find('-') then begin
      repeat
        if LtTemp <> '' then begin
          LtTemp := LtTemp + '#';
          lStringBuilder.Append(LtTemp);
          LtTemp := '';
        end;
        LtTemp := GrEmployee."No." + ';' + GrEmployee.Name;
      until GrEmployee.Next = 0;
      lStringBuilder.Append(LtTemp);
    end;
    lStringBuilder.Append('|');

    lStringBuilder.Append('DATAMATRIX|');
    LtTemp := '';
    if GrEmployee.Find('-') then begin
      repeat
        if LtTemp <> '' then begin
          LtTemp := LtTemp + '#';
          lStringBuilder.Append(LtTemp);
          LtTemp := '';
        end;

        LdDate := GdDate;
        repeat
          if GrTimePlan.Get(GrEmployee."No.",LdDate) then begin
    //YYY Halbe Tage
    {
            IF (GrTimeplan."TA No. Absent Day 1" <> '') AND (GrTimeplan."TA No. Absent Day 2" = '') THEN BEGIN
              IF GrTimeAcc.GET(GrTimeplan."TA No. Absent Day 1") THEN BEGIN
                LtTemp := LtTemp + PADSTR(GrTimeAcc."Description 2",4) + '/-';
              end;
            end else begin
              IF (GrTimeplan."TA No. Absent Day 1" = '') AND (GrTimeplan."TA No. Absent Day 2" <> '') THEN BEGIN
                IF GrTimeAcc.GET(GrTimeplan."TA No. Absent Day 2") THEN BEGIN
                  LtTemp := LtTemp + '-/' + PADSTR(GrTimeAcc."Description 2",4);
                end;
              end else begin
                IF (GrTimeplan."TA No. Absent Day 1" <> '') AND (GrTimeplan."TA No. Absent Day 2" <> '') then begin
                  if (GrTimeplan."TA No. Absent Day 1" = GrTimeplan."TA No. Absent Day 2") then begin
                    LtTemp := LtTemp + GrTimePlan."Absent Day";
                  end else begin
                    IF GrTimeAcc.GET(GrTimeplan."TA No. Absent Day 1") THEN BEGIN
                      LtTemp := LtTemp + PADSTR(GrTimeAcc."Description 2",4) + ' /';
                    end;
                    IF GrTimeAcc.GET(GrTimeplan."TA No. Absent Day 2") THEN BEGIN
                      LtTemp := LtTemp + PADSTR(GrTimeAcc."Description 2",4);
                    end;
                  end;
                end;
              end;
            end;
    }
    {Anonymous
            IF GrTimeAcc.GET(GrTimePlan."TA No. Absent Day 1") THEN BEGIN
              IF GrTimeAcc."Absent Day anonymous Active" THEN BEGIN
                LtTemp := LtTemp + GrTimePlan."Absent Day anonymous";
              END ELSE BEGIN
                LtTemp := LtTemp + GrTimePlan."Absent Day";
              END;
            END;
    }
            LtTemp := LtTemp + GrTimePlan."Absent Day";
          end;
          if LdDate < (GdDate + 30) then begin
            LtTemp := LtTemp + ';';
          end;
          LdDate := LdDate + 1;
        until LdDate > (GdDate + 30);
      until GrEmployee.Next = 0;
      lStringBuilder.Append(LtTemp);
    end;

    Clear(GtSendMessage);
    GtSendMessage.AddText(lStringBuilder.ToString());
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    //MatrixCreate

    EmployeeFilter;
    CurrPage.AddIn.Init();

    LbmWorkdays[1] := true;
    LbmWorkdays[2] := true;
    LbmWorkdays[3] := true;
    LbmWorkdays[4] := true;
    LbmWorkdays[5] := true;
    LbmWorkdays[6] := false;
    LbmWorkdays[7] := false;
    if GrSetup2."GE/Control Working Days" then begin
      LbmWorkdays[1] := GrSetup2."GE/Monday Working Day";
      LbmWorkdays[2] := GrSetup2."GE/Tuesday Working Day";
      LbmWorkdays[3] := GrSetup2."GE/Wednesday Working Day";
      LbmWorkdays[4] := GrSetup2."GE/Thursday Working Day";
      LbmWorkdays[5] := GrSetup2."GE/Friday Working Day";
      LbmWorkdays[6] := GrSetup2."GE/Saturday Working Day";
      LbmWorkdays[7] := GrSetup2."GE/Sunday Working Day";
    end;

    lColumnHelper := lColumnHelper.ColumnHelper();
    lColumnHelper.Add(TgField001, '');
    lColumnHelper.Add(TgField002, '');

    LdDate := GdDate;
    repeat
      LtText := '';
      LiColor := 0;

      LtText := Format(LdDate);
      LiWeekday := GuStdServices.TvWeekDay(LdDate);
      if not LbmWorkdays[LiWeekday] then begin
        LiColor := 8421504;
      end;

      GrCalendar.Reset;
      GrCalendar.SetRange(GrCalendar."State No.",GrSetup."GE/State No.");
      GrCalendar.SetRange(GrCalendar."Current Date",LdDate);
      if GrCalendar.Find('-') then begin
        repeat
          if GrCalendar."TA No. Public Holiday" <> '' then begin
            if GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") then begin
              LtText := TgField003 + ' ' + LtText;
              LiColor := 255;
            end;
          end;
        until GrCalendar.Next = 0;
      end;

      if LiColor > 0 then begin
        lColumnHelper.Add(LtText, GetColor(LiColor));
      end else begin
        lColumnHelper.Add(LtText, '');
      end;

      LdDate := LdDate + 1;
    until LdDate > (GdDate + 30);

    CurrPage.AddIn.CreateColumns(lColumnHelper.Get());

    lRowHelper := lRowHelper.RowHelper();

    if GrEmployee.Find('-') then begin
      repeat
        if GuStdServices.TvUserCheck(GrEmployee,false) then begin
          lRowHelper.NewRow();
          lRowHelper.AddColumn(GrEmployee."No.", '');
          lRowHelper.AddColumn(GrEmployee.Name, '');

          LdDate := GdDate;
          repeat
            LtText := '';
            LiColor := 0;

            if GrTimePlan.Get(GrEmployee."No.",LdDate) then begin
              if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" = '') then begin
                if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                  if OutputAbsentDay(GrTimePlan."TA No. Absent Day 1") then begin
                    if GrTimeAcc."Absent Day anonymous Active" then begin
                      LtText := 'XXX / -';
                    end else begin
                      LtText := GrTimeAcc."Description 2" + ' / -';
                      LiColor := GrTimeAcc."Color Value Employee Planning";
    #130..132
              end else begin
                if (GrTimePlan."TA No. Absent Day 1" = '') and (GrTimePlan."TA No. Absent Day 2" <> '') then begin
                  if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                    if OutputAbsentDay(GrTimePlan."TA No. Absent Day 2") then begin
                      if GrTimeAcc."Absent Day anonymous Active" then begin
                        LtText := '- / XXX';
                      end else begin
                        LtText := '- / ' + GrTimeAcc."Description 2";
                        LiColor := GrTimeAcc."Color Value Employee Planning";
                      end;
                    end;
                  end;
                end else begin
                  if (GrTimePlan."TA No. Absent Day 1" <> '') and (GrTimePlan."TA No. Absent Day 2" <> '') then begin
                    if (GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2") then begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                        if OutputAbsentDay(GrTimePlan."TA No. Absent Day 1") then begin
                          if GrTimeAcc."Absent Day anonymous Active" then begin
                            LtText := 'XXXXXXXXXX';
                          end else begin
                            LtText := GrTimeAcc."Description 2";
                            LiColor := GrTimeAcc."Color Value Employee Planning";
                          end;
                        end;
                      end;
                    end else begin
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                        if OutputAbsentDay(GrTimePlan."TA No. Absent Day 1") then begin
                          if GrTimeAcc."Absent Day anonymous Active" then begin
                            LtText := LtText + 'XXX / ';
                          end else begin
                            LtText := LtText + GrTimeAcc."Description 2" + ' / ';
                            LiColor := GrTimeAcc."Color Value Employee Planning";
                          end;
                        end else begin
                          LtText := ' / ';
                        end;
                      end;
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 2") then begin
                        if OutputAbsentDay(GrTimePlan."TA No. Absent Day 2") then begin
                          if GrTimeAcc."Absent Day anonymous Active" then begin
                            LtText := LtText + ' / XXX';
                          end else begin
                            LtText := LtText + GrTimeAcc."Description 2";
                            LiColor := GrTimeAcc."Color Value Employee Planning";
                          end;
                        end;
                      end;
                    end;
                  end;
                end;
              end;
            end;

            if LiColor > 0 then begin
              lRowHelper.AddColumn(LtText,GetColor(LiColor));
            end else begin
              lRowHelper.AddColumn(LtText,'');
            end;

            LdDate := LdDate + 1;
          until LdDate > (GdDate + 30);
        end;
      until GrEmployee.Next = 0;
    end;

    CurrPage.AddIn.CreateRows(lRowHelper.Get());
    CurrPage.AddIn.CreateTable();
    */
    //end;

    procedure GetColor(PiColor: Integer): Text[7]
    begin
        //GetColor

        case PiColor of
            // rot
            255:
                exit('#E47070');
                // dunkelrot
            128:
                exit('#DA3838');
                // blau
            16711680:
                exit('#70BDE4');
                // dunkelblau
            8388608:
                exit('#3838DA');
                // grn
            65280:
                exit('#70E470');
                // dunkelgrün
            32768:
                exit('#38DA38');
                // gelb
            65535:
                exit('#D8DA38');
                // türkis
            8421376:
                exit('#70E3E4');
                // violett
            16711935:
                exit('#E470E3');
                // lila
            8388736:
                exit('#BD70E4');
                // grau
            8421504:
                exit('#AAAAAA');
                // default
            0:
                exit('');
        end;
    end;

    procedure OutputAbsentDay(PcAbsentDay: Code[10]): Boolean
    begin
        if GtFilterTAGroup <> '' then begin
            GrTAGrLine.Reset;
            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GtFilterTAGroup);
            if GrTAGrLine.Find('-') then begin
                repeat
                    if GrTAGrLine."Time Account No." <> '' then begin
                        if GrTAGrLine."Time Account No." = PcAbsentDay then begin
                            exit(true);
                        end;
                    end;
                until GrTAGrLine.Next = 0;
            end;
        end else begin
            exit(true);
        end;

        exit(false);
    end;

    //Unsupported feature: Deletion (VariableCollection) on "MatrixCreate(PROCEDURE 1113500000).LtTemp(Variable 1113500000)".


    //Unsupported feature: Property Modification (Id) on "MatrixCreate(PROCEDURE 1113500000).LdDate(Variable 1113500001)".

}

