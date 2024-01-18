pageextension 50468 HISpageextension50468 extends "Presence Times Board/T .NET"
{

    //Unsupported feature: Property Modification (Name) on ""Presence Times Board/T .NET"(Page 5056512)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""Presence Times Board/T .NET"(Page 5056512)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Presence Times Board/T .NET"(Page 5056512)".

    layout
    {
        modify("<GdDate>")
        {
            ApplicationArea = All;
        }
        modify(GtWeekday)
        {
            ApplicationArea = All;
        }
        modify(SendMessage)
        {

            //Unsupported feature: Property Modification (Name) on "SendMessage(Control 1113500018)".


            //Unsupported feature: Property Modification (ControlAddIn) on "SendMessage(Control 1113500018)".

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
        modify(GoProcTypeDept)
        {
            ApplicationArea = All;
        }
        modify(GoSelectOutput)
        {
            ApplicationArea = All;
        }
        modify(GbSortEmpl)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Property Deletion (CaptionML) on "SendMessage(Control 1113500018)".


        //Unsupported feature: Property Deletion (SourceExpr) on "SendMessage(Control 1113500018)".


        //Unsupported feature: Property Deletion (ImplicitType) on "SendMessage(Control 1113500018)".


        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 39).OnLookup".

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
    }
    actions
    {
        modify("<Action23>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action298>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action297>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        moveafter("<Action23>"; "<Action297>")
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500045)".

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
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GzInfoClock: Time;
        GtInfoInput: Text[50];

    var
        GbAbsent: Boolean;

    var
        TgField010: Label 'Present';
        TgField011: Label 'Absent';
        TgField012: Label 'On Errand';
        TgField013: Label 'In Break';
        TgField014: Label 'Without Target Time';

    var
        lLanguageHelper: DotNet LanguageHelper3;
        lHeaderHelper: DotNet HeaderHelper;
        lEmployeeBoxHelper: DotNet EmployeeBoxHelper;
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
        GuStdServices.TvUserAccessCheck('F5056427');

        GrSetup.Get('1');
        GrSetup2.Get('1');
        #5..16
            end;
          end;
        end;

        Clear(GtSendMessage);
        GtSendMessage.AddText('INIT|',999999);
        TableauCreate;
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

    trigger ControlAddInReady()
    begin
        InitAddIn;
    end;


    //Unsupported feature: Code Modification on "DateValidate(PROCEDURE 1113500001)".

    //procedure DateValidate();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GtWeekday := '';

    GrDate.Reset;
    GrDate.SetRange(GrDate."Period Type",GrDate."Period Type"::Date);
    GrDate.SetRange(GrDate."Period Start",GdDate);
    if GrDate.Find('-') then begin
      GtWeekday := GrDate."Period Name";
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    //DateValidate

    #1..8
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: LtColor) (VariableCollection) on "TableauCreate(PROCEDURE 3)".


    //Unsupported feature: Variable Insertion (Variable: LtColorAbsent) (VariableCollection) on "TableauCreate(PROCEDURE 3)".


    //Unsupported feature: Variable Insertion (Variable: LtText1) (VariableCollection) on "TableauCreate(PROCEDURE 3)".


    //Unsupported feature: Variable Insertion (Variable: LtText2) (VariableCollection) on "TableauCreate(PROCEDURE 3)".


    //Unsupported feature: Variable Insertion (Variable: LtText3) (VariableCollection) on "TableauCreate(PROCEDURE 3)".


    //Unsupported feature: Variable Insertion (Variable: LtText4) (VariableCollection) on "TableauCreate(PROCEDURE 3)".



    //Unsupported feature: Code Modification on "TableauCreate(PROCEDURE 3)".

    //procedure TableauCreate();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GiDeptCount := 0;
    for LiI := 1 to 150 do begin
      GtmName[LiI] := '';
      GtmStatusRed[LiI] := '';
      GtmStatusGreen[LiI] := '';
      GtmStatusBlue[LiI] := '';
      GtmStatusYellow[LiI] := '';
    end;

    GvEmployee.Reset;
    if GvEmployee.Find('-') then begin
      repeat
        GvEmployee.DeleteAll;
      until GvEmployee.Next = 0;
    end;
    if (GoProcTypeDept = GoProcTypeDept::Bewegungsdaten) and (GtFilterDepartment <> '') then begin
      GiDeptCount := 0;
      GrDepartment.Reset;
      GrDepartment.SetRange(GrDepartment."Org-Form Type",0);
      GrDepartment.SetFilter(GrDepartment."Org-Form Code",GtFilterDepartment);
      if GrDepartment.Find('-') then begin
        repeat
          if GiDeptCount < 1000 then begin
            GiDeptCount := GiDeptCount + 1;
            GcmDepartment[GiDeptCount] := GrDepartment."Org-Form Code";
          end;
        until GrDepartment.Next = 0;
      end;
      GrEmployee.Reset;
      if GrEmployee.Find('-') then begin
        repeat
          GzLeaveClock := 0T;
          GzErrandClock := 0T;
          GzBreakClock := 0T;
          GzDepartmentClock := 0T;
          GcDepartmentInput := '';
          GrTimeClock.Reset;
          GrTimeClock.SetRange(GrTimeClock."Employee No.",GrEmployee."No.");
          GrTimeClock.SetRange(GrTimeClock."Current Date",GdDate);
          if GrTimeClock.Find('-') then begin
            repeat
              if (GrTimeClock."Leaving Clocking Original" <> 0T) and
                 (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                GzLeaveClock := GrTimeClock."Leaving Clocking Original";
              end;
              if (GrTimeClock."Errand Clocking Original" <> 0T) and
                 (GrTimeClock."Errand Source" <> GrTimeClock."Errand Source"::"Deleted Clocking") then begin
                GzErrandClock := GrTimeClock."Errand Clocking Original";
              end;
              if (GrTimeClock."Break Clocking Original" <> 0T) and
                 (GrTimeClock."Break Source" <> GrTimeClock."Break Source"::"Deleted Clocking") then begin
                GzBreakClock := GrTimeClock."Break Clocking Original";
              end;
              if (GrTimeClock."Department Clocking Original" <> 0T) and
                 (GrTimeClock."Department Source" <> GrTimeClock."Department Source"::"Deleted Clocking") then begin
                GzDepartmentClock := GrTimeClock."Department Clocking Original";
                GcDepartmentInput := GrTimeClock."Department Entry";
              end;
            until GrTimeClock.Next = 0;
          end;
          LbFlag := false;
          for LiI := 1 to GiDeptCount do begin
            if GrEmployee."Department No." = GcmDepartment[LiI] then begin
              LbFlag := true;
            end;
          end;
          if LbFlag then begin
            if (GzDepartmentClock <> 0T) and (GcDepartmentInput <> '') then begin
              if GrEmployee."Department No." <> GcDepartmentInput then begin
                LbFlag := false;
              end;
            end;
          end else begin
            if (GzDepartmentClock <> 0T) and (GcDepartmentInput <> '') then begin
              for LiI := 1 to GiDeptCount do begin
                if GcDepartmentInput = GcmDepartment[LiI] then begin
                  LbFlag := true;
                end;
              end;
            end;
          end;
          if LbFlag then begin
            if (GzLeaveClock <> 0T) and (GzDepartmentClock <> 0T) then begin
              if GuStdServices.TvTimeDiff(GzDepartmentClock,'',GzLeaveClock,'') >= 0 then begin
                LbFlag := false;
              end;
            end;
            if (GzErrandClock <> 0T) and (GzDepartmentClock <> 0T) then begin
              if GuStdServices.TvTimeDiff(GzDepartmentClock,'',GzErrandClock,'') >= 0 then begin
                LbFlag := false;
              end;
            end;
            if (GzBreakClock <> 0T) and (GzDepartmentClock <> 0T) then begin
              if GuStdServices.TvTimeDiff(GzDepartmentClock,'',GzBreakClock,'') >= 0 then begin
                LbFlag := false;
              end;
            end;
            if LbFlag then begin
              LbLoop := false;
              if GoSelectOutput > 0 then begin
                LbLoop := true;
                if GuStdServices.StatusEmployeePresent(GrEmployee,GdDate,false) = GoSelectOutput then begin
                  LbLoop := false;
                end;
              end;
              if not LbLoop then begin
                GvEmployee.Copy(GrEmployee);
                GvEmployee.Insert;
              end;
            end;
          end;
        until GrEmployee.Next = 0;
      end;
    end else begin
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
      if GrEmployee.Find('-') then begin
        repeat
          LbLoop := false;
          if GoSelectOutput > 0 then begin
            LbLoop := true;
            if GuStdServices.StatusEmployeePresent(GrEmployee,GdDate,false) = GoSelectOutput then begin
              LbLoop := false;
            end;
          end;
          if not LbLoop then begin
            GvEmployee.Copy(GrEmployee);
            GvEmployee.Insert;
          end;
        until GrEmployee.Next = 0;
      end;
    end;

    Clear(GtSendMessage);
    GtSendMessage.AddText('DATA|',99999999);

    if GbSortEmpl then begin
      GvEmployee.SetCurrentKey(GvEmployee."No.");
    end else begin
      GvEmployee.SetCurrentKey(GvEmployee.Name);
    end;
    if GvEmployee.Find('-') then begin
      repeat
        LbLoop := false;
        if GrSetup."GE/Present with TP/Inactive" then begin
          if not GbPreTableAccessAll then begin
            if (UpperCase(UserId) <> '') and (GuStdServices.TvUserCheck(GvEmployee,false) = false) then begin
              LbLoop := true;
            end;
          end;
          if (GvEmployee."All Modules Inactive" = true) or
             ((GvEmployee."Employment Date" <> 0D) and (GvEmployee."Employment Date" > GdDate)) or
             ((GvEmployee."Leaving Date" <> 0D) and (GvEmployee."Leaving Date" < GdDate)) then begin
            LbLoop := true;
          end;
        end else begin
          if not GbPreTableAccessAll then begin
            if (UpperCase(UserId) <> '') and (GuStdServices.TvUserCheck(GvEmployee,false) = false) then begin
              LbLoop := true;
            end;
          end;
          if (GvEmployee."All Modules Inactive" = true) or  (GvEmployee."Time Processing Inactive" = true) or
             ((GvEmployee."Employment Date" <> 0D) and (GvEmployee."Employment Date" > GdDate)) or
             ((GvEmployee."Leaving Date" <> 0D) and (GvEmployee."Leaving Date" < GdDate)) then begin
            LbLoop := true;
          end;
        end;
        if GvEmployee.Name = '' then begin
          LbLoop := true;
        end;
        if not LbLoop then begin
          GzComeClock := 0T;
          GzLeaveClock := 0T;
          GzErrandClock := 0T;
          GzBreakClock := 0T;
          GtByte1 := '-';
          GtByte2 := '-';
          GbBoolean1 := false;
          GbBoolean2 := false;
          GbErrand := false;
          GbBreak := false;
          GrTimeClock.Reset;
          GrTimeClock.SetRange(GrTimeClock."Employee No.",GvEmployee."No.");
          GrTimeClock.SetRange(GrTimeClock."Current Date",GdDate);
          if GrTimeClock.Find('-') then begin
            repeat
              if (GrTimeClock."Coming Clocking Original" <> 0T) and
                 (GrTimeClock."Coming Source" <> GrTimeClock."Coming Source"::"Deleted Clocking") then begin
                GzComeClock := GrTimeClock."Coming Clocking Original";
              end;
              if (GrTimeClock."Leaving Clocking Original" <> 0T) and
                 (GrTimeClock."Leaving Source" <> GrTimeClock."Leaving Source"::"Deleted Clocking") then begin
                GzLeaveClock := GrTimeClock."Leaving Clocking Original";
              end;
              if (GrTimeClock."Errand Clocking Original" <> 0T) and
                 (GrTimeClock."Errand Source" <> GrTimeClock."Errand Source"::"Deleted Clocking") then begin
                GzErrandClock := GrTimeClock."Errand Clocking Original";
                if not GbErrand then begin
                  GbErrand := true;
                end else begin
                  GbErrand := false;
                end;
              end;
              if (GzErrandClock <> 0T) and (GzLeaveClock <> 0T) and (GzErrandClock <= GzLeaveClock) and
                 (GbErrand = true) then begin
                GbErrand := false;
              end;
              if (GzErrandClock <> 0T) and (GzLeaveClock <> 0T) and (GzComeClock <> 0T)
                 and (GzErrandClock < GzComeClock) and (GbErrand = true)
                  and (GzComeClock > GzLeaveClock) then begin
                GbErrand := false;
              end;
              if (GrTimeClock."Break Clocking Original" <> 0T) and
                 (GrTimeClock."Break Source" <> GrTimeClock."Break Source"::"Deleted Clocking") then begin
                GzBreakClock := GrTimeClock."Break Clocking Original";
                if not GbBreak then begin
                  GbBreak := true;
                end else begin
                  GbBreak := false;
                end;
              end;
              if (GzBreakClock <> 0T) and (GzLeaveClock <> 0T) and (GzBreakClock < GzLeaveClock) and
                 (GbBreak = true) then begin
                GbBreak := false;
              end;
              if (GzBreakClock <> 0T) and (GzLeaveClock <> 0T) and (GzComeClock <> 0T) and (GzBreakClock < GzComeClock)
                 and (GbBreak = true) and (GzComeClock > GzLeaveClock) then begin
                GbBreak := false;
              end;
            until GrTimeClock.Next = 0;
            if not GbErrand then begin
              GzErrandClock := 0T;
            end;
            if not GbBreak then begin
              GzBreakClock := 0T;
            end;
          end;
          GbBoolean1 := false;
          if GuStdServices.StatusEmployeePresent(GvEmployee,GdDate,false) = 1 then begin
            GbBoolean1 := true;
          end;
          if GbBoolean1 then begin
            GbErrand := false;
            GbBreak := false;
          end;
          case GrSetup."GE/Board with Cause of Absence" of
            GrSetup."GE/Board with Cause of Absence"::"Cause of Absence Description":
              begin
                GrTimePlan.Reset;
                if GrTimePlan.Get(GvEmployee."No.",GdDate) then begin
                  if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                    GrTimePlan.CalcFields(GrTimePlan."TA Descr. Absent Day 1");
                    GtByte1 := GrTimePlan."TA Descr. Absent Day 1";
                  end;
                  if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                    GrTimePlan.CalcFields(GrTimePlan."TA Descr. Absent Day 2");
                    GtByte2 := GrTimePlan."TA Descr. Absent Day 2";
                  end;
                end;
              end;
            GrSetup."GE/Board with Cause of Absence"::"Cause of Absence Anonymous":
              begin
                GrTimePlan.Reset;
                if GrTimePlan.Get(GvEmployee."No.",GdDate) then begin
                  if GrTimePlan."TA No. Absent Day 1" <> '' then begin
                    GrTimePlan.CalcFields(GrTimePlan."TA Char. Absent Day 1");
                    GtByte1 := 'X';
                  end;
                  if GrTimePlan."TA No. Absent Day 2" <> '' then begin
                    GrTimePlan.CalcFields(GrTimePlan."TA Char. Absent Day 2");
                    GtByte2 := 'X';
                  end;
                end;
              end;
          end;

          GtByte := '';
          if (GtByte1 = '-') and (GtByte2 = '-') then begin
            GtByte1 := '';
            GtByte2 := '';
          end else begin
            if GtByte1 = GtByte2 then begin
              GtByte := GtByte1;
            end else begin
              GtByte := GtByte1 + ' / ' + GtByte2;
            end;

            if GtByte1 <> 'X' then begin
              GuStdServices.CalculateAbsTimeRange(GvEmployee,GdDate,LdDate);
              if LdDate <> 0D then begin
                GtByte := GtByte + ' (' + Format(LdDate) + ')';
              end;
            end;
          end;

          GtSendMessage.AddText(Format(GvEmployee."No.") + ';',99999999);
          GtSendMessage.AddText(Format(GvEmployee.Name) + ';',99999999);
          if GbErrand then begin
            GtSendMessage.AddText(Format(3) + ';',99999999);
            GtByte := Format(GzErrandClock,0,'<Hours24>:<Minutes,2>');
            //CurrForm.GidStatusYellow1.VISIBLE(TRUE);
          end else begin
            if GbBreak then begin
              GtSendMessage.AddText(Format(4) + ';',99999999);
              GtByte := Format(GzBreakClock,0,'<Hours24>:<Minutes,2>');
              //CurrForm.GidStatusBlue1.VISIBLE(TRUE);
            end else begin
              if GbBoolean1 then begin
                GtSendMessage.AddText(Format(1) + ';',99999999);
                GtByte := Format(GzComeClock,0,'<Hours24>:<Minutes,2>');
                //CurrForm.GidStatusGreen1.VISIBLE(TRUE);
              end else begin
                if GrTimePlan.Get(GvEmployee."No.",GdDate) then begin
                  if GrTimePlan."Day Object No. - Planned" <> '' then begin
                    if GrDayObj.Get(GrTimePlan."Day Object No. - Planned") then begin
                      if GrTargetObj.Get(GrDayObj."No.") then begin
                        if GrTargetObj."Target Time Hrs." = 0 then begin
                          GbBoolean2 := true;
                        end;
                      end;
                    end;
                  end else begin
                    LnTarTime1 := GuStdServices.ReadTarTimeDay(GvEmployee,GdDate);
                    if LnTarTime1 > 0 then begin
                      GbBoolean2 := false;
                    end;
                  end;
                end else begin
                  GbBoolean2 := true;
                end;

                if (GtByte = '') and (GzLeaveClock <> 0T) then begin
                  GbBoolean2 := false;
                end;

                if not GbBoolean2 then begin
                  GtSendMessage.AddText(Format(2) + ';',99999999);
                  if (GtByte = '') and (GzLeaveClock <> 0T) then begin
                    GtByte := Format(GzLeaveClock,0,'<Hours24>:<Minutes,2>');
                  end;
                  //CurrForm.GidStatusRed1.VISIBLE(TRUE);
                end else begin
                  GtSendMessage.AddText(Format(5) + ';',99999999);
                end;
              end;
            end;
          end;
          GtSendMessage.AddText(GtByte + '|',99999999);
        end;
      until GvEmployee.Next = 0;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    //TableauCreate

    #1..11
      GvEmployee.DeleteAll;
    #15..152
    //XXX ADDIN ->
    CurrPage.AddIn.InitContainer();
    CurrPage.AddIn.CreateHeader();
    lEmployeeBoxHelper := lEmployeeBoxHelper.EmployeeBoxHelper();
    //XXX ADDIN <-
    #155..194
          GzInfoClock := 0T;
          GtInfoInput := '';
    #195..200
          GbAbsent := false;
          LtColorAbsent := '';

    #201..256

          GrTimeAcc.Reset;
          GrTimeAcc.SetRange(GrTimeAcc."Presence Times Board Active",true);
          if GrTimeAcc.Find('-') then begin
            repeat
              GrTimeClock.Reset;
              GrTimeClock.SetRange(GrTimeClock."Employee No.",GvEmployee."No.");
              GrTimeClock.SetRange(GrTimeClock."Current Date",GdDate);
              GrTimeClock.SetRange(GrTimeClock."Info Entry",GrTimeAcc."No.");
              if GrTimeClock.Find('-') then begin
                repeat
                  if (GrTimeClock."Info Clocking Original" <> 0T) and
                     (GrTimeClock."Info Source" <> GrTimeClock."Info Source"::"Deleted Clocking") then begin
                    GzInfoClock := GrTimeClock."Info Clocking Original";
                    GtInfoInput := GrTimeAcc.Description;
                    LtColorAbsent := GuStdServices.Dec2Hex(GrTimeAcc."Color Value Pres. Times Board",true,75);
                    if not GbAbsent then begin
                      GbAbsent := true;
                    end else begin
                      GbAbsent := false;
                    end;
                  end;
                  if (GzInfoClock <> 0T) and (GzLeaveClock <> 0T) and (GzInfoClock < GzLeaveClock) and
                     (GbAbsent = true) then begin
                    GbAbsent := false;
                  end;
                  if (GzInfoClock <> 0T) and (GzLeaveClock <> 0T) and (GzComeClock <> 0T) and (GzInfoClock < GzComeClock)
                     and (GbAbsent = true) and (GzComeClock > GzLeaveClock) then begin
                    GbAbsent := false;
                  end;
                until GrTimeClock.Next = 0;
              end;
            until GrTimeAcc.Next = 0;
          end;

          if not GbAbsent then begin
            GzInfoClock := 0T;
            GtInfoInput := '';
            LtColorAbsent := '';
          end;

    #257..272

                    if GrTimePlan."TA No. Absent Day 1" = GrTimePlan."TA No. Absent Day 2" then begin
                      GrTimeAcc.Reset;
                      if GrTimeAcc.Get(GrTimePlan."TA No. Absent Day 1") then begin
                        if GrTimeAcc."Presence Times Board Active" then begin
                          LtColorAbsent := GuStdServices.Dec2Hex(GrTimeAcc."Color Value Pres. Times Board",true,75);
    #338..340
    #273..281
                LtColorAbsent := '';

    #282..314
          LtColor := '';
          if GbErrand then begin
            LtColor := '#D8DA38';
            GtByte := Format(GzErrandClock,0,'<Hours24>:<Minutes,2>');
          end else begin
            if GbBreak then begin
              LtColor := '#38A3DA';
              GtByte := Format(GzBreakClock,0,'<Hours24>:<Minutes,2>');
            end else begin
              if GbAbsent then begin
                LtColor := LtColorAbsent;
                GtByte := Format(GzInfoClock,0,'<Hours24>:<Minutes,2>') + ' - ' + GtInfoInput;
              end else begin
              if GbBoolean1 then begin
                LtColor := '#38DA38';
                GtByte := Format(GzComeClock,0,'<Hours24>:<Minutes,2>');
    #331..355
                  LtColor := '#DA3838';
                  if (GtByte = '') and (GzLeaveClock <> 0T) then begin
                    GtByte := Format(GzLeaveClock,0,'<Hours24>:<Minutes,2>');
                    end else begin
                      if LtColorAbsent <> '' then begin
                        LtColor := LtColorAbsent;
                      end;
                  end;
                end else begin
                  LtColor := '#898989';
    #363..366
          end;
          LtText1 := GvEmployee.Name;
          LtText2 := GtByte;
          LtText3 := '';
          LtText4 := '';

          //XXX ADDIN ->
          lEmployeeBoxHelper.Add(LtColor,LtText1,LtText2,LtText3,LtText4);
          //XXX ADDIN <-
    #368..370

    //XXX ADDIN ->
    CurrPage.AddIn.FillEmployeeBoxList(lEmployeeBoxHelper.Get());
    CurrPage.AddIn.CreateEmployeeBoxes();
    //XXX ADDIN <-
    */
    //end;

    procedure InitAddIn()
    begin
        //InitAddIn

        CurrPage.AddIn.Init();

        lHeaderHelper := lHeaderHelper.HeaderHelper();
        lHeaderHelper.Add('#38DA38', TgField010);
        lHeaderHelper.Add('#DA3838', TgField011);
        lHeaderHelper.Add('#D8DA38', TgField012);
        lHeaderHelper.Add('#38A3DA', TgField013);
        lHeaderHelper.Add('#898989', TgField014);

        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Presence Times Board Active", true);
        if GrTimeAcc.Find('-') then begin
            repeat
                lHeaderHelper.Add(GuStdServices.Dec2Hex(GrTimeAcc."Color Value Pres. Times Board", true, 75), GrTimeAcc.Description);
            until GrTimeAcc.Next = 0;
        end;

        CurrPage.AddIn.FillHeaderList(lHeaderHelper.Get());

        TableauCreate;
    end;
}

