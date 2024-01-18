pageextension 50445 HISpageextension50445 extends "Employee Planning/T .NET"
{

    //Unsupported feature: Property Modification (Name) on ""Employee Planning/T .NET"(Page 5056420)".


    //Unsupported feature: Property Insertion (ApplicationArea) on ""Employee Planning/T .NET"(Page 5056420)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Employee Planning/T .NET"(Page 5056420)".

    layout
    {
        modify("1BTN")
        {
            ApplicationArea = All;
        }
        modify("2BTN")
        {
            ApplicationArea = All;
        }
        modify(GtName)
        {
            ApplicationArea = All;
        }
        modify(GiYear)
        {
            ApplicationArea = All;
        }
        modify(GdFrDatInp)
        {
            ApplicationArea = All;
        }
        modify(GtFrWeekday)
        {
            ApplicationArea = All;
        }
        modify(GdToDatInp)
        {
            ApplicationArea = All;
        }
        modify(GtToWeekday)
        {
            ApplicationArea = All;
        }
        modify(GoSelectFunction)
        {
            ApplicationArea = All;
        }
        modify(GcAbsDay1)
        {
            ApplicationArea = All;
        }
        modify(GcAbsDay2)
        {
            ApplicationArea = All;
        }
        modify(GbCollectClock)
        {
            ApplicationArea = All;
        }
        modify(GnVacEntitle)
        {
            ApplicationArea = All;
        }
        modify(GnRemVacTaken)
        {
            ApplicationArea = All;
        }
        modify(GnRemVacLimited)
        {
            ApplicationArea = All;
        }
        modify(GnRemVacPlanned)
        {
            ApplicationArea = All;
        }
        modify(GnBalTotal)
        {
            ApplicationArea = All;
        }
        modify(GIDOLDBALTEXT)
        {
            ApplicationArea = All;
        }
        modify(GIDOLDBALVAL)
        {
            ApplicationArea = All;
        }
        modify(SendMessage)
        {

            //Unsupported feature: Property Modification (Name) on "SendMessage(Control 1113500018)".


            //Unsupported feature: Property Modification (ControlAddIn) on "SendMessage(Control 1113500018)".

            ApplicationArea = All;
        }
        modify(GcAbsDay3)
        {
            ApplicationArea = All;
        }
        modify(GcAbsDay4)
        {
            ApplicationArea = All;
        }
        modify(GcSpecDay)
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
        modify("GbmContinuation[1,1]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[1,2]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[1,3]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[1,4]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[1,5]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[1,6]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[1,7]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[2,1]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[2,2]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[2,3]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[2,4]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[2,5]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[2,6]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[2,7]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[3,1]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[3,2]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[3,3]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[3,4]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[3,5]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[3,6]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[3,7]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[4,1]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[4,2]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[4,3]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[4,4]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[4,5]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[4,6]")
        {
            ApplicationArea = All;
        }
        modify("GbmContinuation[4,7]")
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "1BTN(Control 19).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not GbDefExclusiv then begin
          LbWork := false;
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
        #13..78
            GcIdentNo := GrEmployee."ID No.";
            GtName := GrEmployee.Name;
            CalculateRemVac;
            VarRecCreate;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
              GvEmployee.DeleteAll;
        #10..81
            CalcAdditionalInfo;
        #82..84
        */
        //end;


        //Unsupported feature: Code Modification on "1BTN(Control 19).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcEmplNo = '' then begin
          exit;
        end;
        #4..38
        GcIdentNo := GrEmployee."ID No.";
        GtName := GrEmployee.Name;
        CalculateRemVac;
        VarRecCreate;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..41
        CalcAdditionalInfo;
        VarRecCreate;
        */
        //end;


        //Unsupported feature: Code Modification on "2BTN(Control 16).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcIdentNo = '' then begin
          exit;
        end;
        #4..41
        GcIdentNo := GrEmployee."ID No.";
        GtName := GrEmployee.Name;
        CalculateRemVac;
        VarRecCreate;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..44
        CalcAdditionalInfo;
        VarRecCreate;
        */
        //end;


        //Unsupported feature: Code Modification on "GcAbsDay1(Control 133).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbDEAAbsDayCreateTM then begin
          GrTimeAcc.SetRange(GrTimeAcc."Time Manager: insert allowed",true);
        end;
        if UpperCase(UserId) <> '' then begin
        #7..16
        end;

        GcAbsDay2 := GcAbsDay1;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbAbsDayInsertTM then begin
        #4..19
        */
        //end;


        //Unsupported feature: Code Modification on "GcAbsDay1(Control 133).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbDEAAbsDayCreateTM then begin
          if GrTimeAcc.Get(GcAbsDay1) then begin
            if not GrTimeAcc."Time Manager: insert allowed" then begin
              GcAbsDay1 := '';
        #5..33
        end;

        GcAbsDay2 := GcAbsDay1;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GbAbsDayInsertTM then begin
        #2..36
        */
        //end;

        //Unsupported feature: Property Deletion (TableRelation) on "GcAbsDay1(Control 133)".



        //Unsupported feature: Code Modification on "GcAbsDay2(Control 134).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbDEAAbsDayCreateTM then begin
          GrTimeAcc.SetRange(GrTimeAcc."Time Manager: insert allowed",true);
        end;
        if UpperCase(UserId) <> '' then begin
        #7..14
        if PAGE.RunModal(5056321,GrTimeAcc) = ACTION::LookupOK then begin
          GcAbsDay2 := GrTimeAcc."No.";
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbAbsDayInsertTM then begin
        #4..17
        */
        //end;


        //Unsupported feature: Code Modification on "GcAbsDay2(Control 134).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbDEAAbsDayCreateTM then begin
          if GrTimeAcc.Get(GcAbsDay2) then begin
            if not GrTimeAcc."Time Manager: insert allowed" then begin
              GcAbsDay2 := '';
        #5..31
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GbAbsDayInsertTM then begin
        #2..34
        */
        //end;

        //Unsupported feature: Property Deletion (TableRelation) on "GcAbsDay2(Control 134)".


        //Unsupported feature: Property Deletion (CaptionML) on "SendMessage(Control 1113500018)".


        //Unsupported feature: Property Deletion (SourceExpr) on "SendMessage(Control 1113500018)".



        //Unsupported feature: Code Modification on "GcAbsDay3(Control 135).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbDEAAbsDayCreateTM then begin
          GrTimeAcc.SetRange(GrTimeAcc."Time Manager: insert allowed",true);
        end;
        if UpperCase(UserId) <> '' then begin
        #7..16
        end;

        GcAbsDay4 := GcAbsDay3;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbAbsDayInsertTM then begin
        #4..19
        */
        //end;


        //Unsupported feature: Code Modification on "GcAbsDay3(Control 135).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbDEAAbsDayCreateTM then begin
          if GrTimeAcc.Get(GcAbsDay3) then begin
            if not GrTimeAcc."Time Manager: insert allowed" then begin
              GcAbsDay3 := '';
        #5..33
        end;

        GcAbsDay4 := GcAbsDay3;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GbAbsDayInsertTM then begin
        #2..36
        */
        //end;

        //Unsupported feature: Property Deletion (TableRelation) on "GcAbsDay3(Control 135)".



        //Unsupported feature: Code Modification on "GcAbsDay4(Control 136).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbDEAAbsDayCreateTM then begin
          GrTimeAcc.SetRange(GrTimeAcc."Time Manager: insert allowed",true);
        end;
        if UpperCase(UserId) <> '' then begin
        #7..14
        if PAGE.RunModal(5056321,GrTimeAcc) = ACTION::LookupOK then begin
          GcAbsDay4 := GrTimeAcc."No.";
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",GrTimeAcc."Class (General)"::"Absent Day");
        if GbAbsDayInsertTM then begin
        #4..17
        */
        //end;


        //Unsupported feature: Code Modification on "GcAbsDay4(Control 136).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbDEAAbsDayCreateTM then begin
          if GrTimeAcc.Get(GcAbsDay4) then begin
            if not GrTimeAcc."Time Manager: insert allowed" then begin
              GcAbsDay4 := '';
        #5..31
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GbAbsDayInsertTM then begin
        #2..34
        */
        //end;

        //Unsupported feature: Property Deletion (TableRelation) on "GcAbsDay4(Control 136)".



        //Unsupported feature: Code Modification on "GcSpecDay(Control 207).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbDEAAbsDayCreateTM then begin
          if GrTimeAcc.Get(GcAbsDay4) then begin
            if not GrTimeAcc."Time Manager: insert allowed" then begin
              GcAbsDay4 := '';
              Error(TgError010);
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GbAbsDayInsertTM then begin
        #2..8
        */
        //end;


        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 39).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GbDefExclusiv = true then begin
          exit;
        end;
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
        #14..47
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..7
            GvEmployee.DeleteAll;
        #11..50
        */
        //end;
        addafter(General)
        {
            group("HISAdditional Information")
            {
                Caption = 'Additional Information';
                Visible = GIDADD1Visible;
                field(HISGIDADD1; GnmAddInfo[1])
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmAddInfo[1];
                    Editable = false;
                    Visible = GIDADD1Visible;
                }
                field(HISGIDADD2; GnmAddInfo[2])
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmAddInfo[2];
                    Editable = false;
                    Visible = GIDADD2Visible;
                }
                field(HISGIDADD3; GnmAddInfo[3])
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmAddInfo[3];
                    Editable = false;
                    Visible = GIDADD3Visible;
                }
                field(HISGIDADD4; GnmAddInfo[4])
                {
                    ApplicationArea = All;
                    CaptionClass = '3,' + GtmAddInfo[4];
                    Editable = false;
                    Visible = GIDADD4Visible;
                }
            }
        }
    }
    actions
    {
        modify("&Employee")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Absence Days Journal")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("42-Da&ys Check")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Planning Lines")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Fehlzeitenantr&äge Übersicht")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action66>")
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
        modify("<Action65>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action62>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Display Absent Day 1")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Di&splay Absent Day 2")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("&Output Special Days")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action10>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Absences Calendar")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Absences Monthly Overview")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Absences Annual Overview")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Absences Comparison")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }


        //Unsupported feature: Code Modification on ""<Action298>"(Action 1113500006).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not GrEmployee.Get(GcEmplNo) then begin
          Error(TgError002);
        end;
        #4..22
        end;
        if GiYear = Date2DMY(GrSetup."GE/Begin of Current Year",3) then begin
          CalculateRemVac;
          GvVarRec.Reset;
          if GvVarRec.Find('-') then begin
            repeat
              GvVarRec.DeleteAll;
            until GvVarRec.Next = 0;
          end;
          GiRecCount := 100001;
          GvVarRec.Init;
          GvVarRec."Code 1" := Format(GiRecCount);
          GvVarRec.Insert;
        end;

        VarRecCreate;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..25
          CalcAdditionalInfo;
          GvVarRec.Reset;
          if GvVarRec.Find('-') then begin
            GvVarRec.DeleteAll;
        #31..38
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action297>"(Action 1113500005).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if not GrEmployee.Get(GcEmplNo) then begin
          Error(TgError002);
        end;
        #4..22
        end;
        if GiYear = Date2DMY(GrSetup."GE/Begin of Current Year",3) then begin
          CalculateRemVac;
          GvVarRec.Reset;
          if GvVarRec.Find('-') then begin
            repeat
              GvVarRec.DeleteAll;
            until GvVarRec.Next = 0;
          end;
          GiRecCount := 100001;
          GvVarRec.Init;
          GvVarRec."Code 1" := Format(GiRecCount);
          GvVarRec.Insert;
        end;

        VarRecCreate;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..25
          CalcAdditionalInfo;
          GvVarRec.Reset;
          if GvVarRec.Find('-') then begin
            GvVarRec.DeleteAll;
        #31..38
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action65>"(Action 1113500004).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrEmployee.Next = 0 then begin
          Message(TgText006);
          GcEmplNo := '';
        #4..24
            GcIdentNo := GrEmployee."ID No.";
            GtName := GrEmployee.Name;
            CalculateRemVac;
            GvVarRec.Reset;
            if GvVarRec.Find('-') then begin
              repeat
                GvVarRec.DeleteAll;
              until GvVarRec.Next = 0;
            end;
            GiRecCount := 100001;
            GvVarRec.Init;
        #36..42
        GcEmplNo := '';
        GcIdentNo := '';
        GtName := '';
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..27
            CalcAdditionalInfo;
            GvVarRec.Reset;
            if GvVarRec.Find('-') then begin
              GvVarRec.DeleteAll;
        #33..45
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action62>"(Action 1113500003).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrEmployee.Next(-1) = 0 then begin
          Message(TgText006);
          GcEmplNo := '';
        #4..24
            GcIdentNo := GrEmployee."ID No.";
            GtName := GrEmployee.Name;
            CalculateRemVac;
            GvVarRec.Reset;
            if GvVarRec.Find('-') then begin
              repeat
                GvVarRec.DeleteAll;
              until GvVarRec.Next = 0;
            end;
            GiRecCount := 100001;
            GvVarRec.Init;
        #36..42
        GcEmplNo := '';
        GcIdentNo := '';
        GtName := '';
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..27
            CalcAdditionalInfo;
            GvVarRec.Reset;
            if GvVarRec.Find('-') then begin
              GvVarRec.DeleteAll;
        #33..45
        */
        //end;
        addafter("Absences Comparison")
        {
            action("HISStandard Time Card")
            {
                ApplicationArea = All;
                Caption = 'Standard Time Card';
                Enabled = GbPermissionEnabled;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    GrEmployee.Reset;
                    GrEmployee.SetFilter(GrEmployee."No.", GcEmplNo);
                    Clear(GpTimeCard);
                    GpTimeCard.SetTableView(GrEmployee);
                    GpTimeCard.RunModal;
                end;
            }
            action("HISTime Card - Individual")
            {
                ApplicationArea = All;
                Caption = 'Time Card - Individual';
                Enabled = GbPermissionEnabled;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    GrEmployee.Reset;
                    GrEmployee.SetFilter(GrEmployee."No.", GcEmplNo);
                    Clear(GpTimeCardIndividual);
                    GpTimeCardIndividual.SetTableView(GrEmployee);
                    GpTimeCardIndividual.RunModal;
                end;
            }
            action("HISTime Card Portrait Format")
            {
                ApplicationArea = All;
                Caption = 'Time Card Portrait Format';
                Enabled = GbPermissionEnabled;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    GrEmployee.Reset;
                    GrEmployee.SetFilter(GrEmployee."No.", GcEmplNo);
                    Clear(GpTimeCardPortrait);
                    GpTimeCardPortrait.SetTableView(GrEmployee);
                    GpTimeCardPortrait.RunModal;
                end;
            }
            action("HISTime Card - Landscape Format")
            {
                ApplicationArea = All;
                Caption = 'Time Card - Landscape Format';
                Enabled = GbPermissionEnabled;
                Promoted = true;
                PromotedCategory = "Report";

                trigger OnAction()
                begin
                    GrEmployee.Reset;
                    GrEmployee.SetFilter(GrEmployee."No.", GcEmplNo);
                    Clear(GpTimeCardLandscape);
                    GpTimeCardLandscape.SetTableView(GrEmployee);
                    GpTimeCardLandscape.RunModal;
                end;
            }
        }
        moveafter("<Action66>"; "<Action297>")
        moveafter("<Action298>"; "<Action62>")
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500106)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Length) on "GtmToolTip(Variable 1000000012)".

    //var
    //>>>> ORIGINAL VALUE:
    //GtmToolTip : 80;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GtmToolTip : 150;
    //Variable type has not been exported.

    var
        GfRemark: Page "Remark/T";
        GpTimeCard: Report "Time Card/T";
        GpTimeCardPortrait: Report "Time Card - Portrait Format/T";
        GpTimeCardIndividual: Report "Time Card - Individual/T";
        GpTimeCardLandscape: Report "Time Card - Landscape Format/T";

    var
        GrTAGrLine: Record "Time Account Group Line/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GbAbsDayCreateTM: Boolean;
        GbAbsDayInsertTM: Boolean;

    var
        [InDataSet]
        GIDADD1Visible: Boolean;
        [InDataSet]
        GIDADD2Visible: Boolean;
        [InDataSet]
        GIDADD3Visible: Boolean;
        [InDataSet]
        GIDADD4Visible: Boolean;
        GcmAddInfo: array[4] of Code[10];
        GtmAddInfo: array[4] of Text[30];
        GnmAddInfo: array[4] of Decimal;

    var
        TgField003: Label 'Comment';
        TgField010: Label 'Absent Day';
        TgField011: Label 'Absent Day 1. Half';
        TgField012: Label 'Absent Day 2. Half';
        TgField013: Label 'Delete';
        TgField014: Label 'Close';

    var
        GbmOutOfEmployment: array[31] of Boolean;
        "*** AddIn ***": Integer;
        lLanguageHelper: DotNet LanguageHelper0;
        lDateBoxHelper: DotNet DateBoxHelper;
        lAbsentDayHelper: DotNet AbsentDayHelper;
        TgError026: Label 'Comment is missing!';
        TgError027: Label 'The selected period contains integrated data!';


        //Unsupported feature: Code Modification on "OnInit".

        //trigger OnInit()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        //XXX ADDIN ->
        GIDOLDBALTEXTVisible := true;
        GIDOLDBALVALVisible := true;
        //XXX ADDIN <-
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GIDOLDBALTEXTVisible := true;
        GIDOLDBALVALVisible := true;
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuStdServices.TvUserAccessCheck('F5056420');

        GrSetup.Get('1');
        GrSetup2.Get('1');

        GiOutputMode := 1;
        GdFrYear := GrSetup."GE/Begin of Current Year";
        LiYear := Date2DMY(GdFrYear,3);
        LiMonth := 1;
        LiDay := 1;
        GdFrYear := DMY2Date(LiDay,LiMonth,LiYear);
        GdToYear := GuStdServices.TvGoYear(GdFrYear,1,false,false) - 1;
        GbCollectClock := false;
        GiYear := Date2DMY(GdFrYear,3);
        GtYear := Format(GiYear);

        GbSaveIntegrated := GrSetup."TP/Save integrated Data";
        GbSavePrevPer := GrSetup."TP/Save Previous Period";
        GbBlockLastPer := GrSetup."TP/Before last Period blocked";
        GbBlockLastYear := GrSetup2."TP/Previous Year blocked";

        if UpperCase(UserId) <> '' then begin
          GrUserLine.Reset;
          GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
          if GrUserLine.Find('-') then begin
            GbDEAAbsDayCreateTM := GrUserLine."EP/Abs.Day Insert Time Manager";
            GbDEASave := GrUserLine."EP/INA/Save";
            GbDEASaveOwnData := GrUserLine."EP/INA/Save own Data";
            GbDEADelete := GrUserLine."EP/INA/Delete";
            GbDEAEmpl := GrUserLine."EP/INA/Employee";
            GbDEAEmplInfo := GrUserLine."EP/INA/Employee Info";
            GbDEAJournal := GrUserLine."EP/INA/Journal";
            GbDEAPlanMatrix := GrUserLine."EP/INA/Planning Matrix";
            GbDEAPlanLine := GrUserLine."EP/INA/Planning Lines";
            GbDEAAbsDayAppl := GrUserLine."EP/INA/Abs. Applications";
            GbDEAVacEvaluate := GrUserLine."EP/INA/Vacation Sync.";
            GbDEA42DayCheck := GrUserLine."EP/INA/42-Day Check";
            GbDEAAbsCauseHistory := GrUserLine."EP/INA/Cause of Absence Hist.";
            GbDEACollectClock := GrUserLine."EP/INA/Collective Clocking";
            if GrUserLine."TP/Save integrated Data" then begin
              GbSaveIntegrated := true;
            end;
            if GrUserLine."TP/Save Previous Period" then begin
              GbSavePrevPer := true;
            end;
            if GrUserLine."TP/Before last Period blocked" then begin
              GbBlockLastPer := true;
            end;
            if GrUserLine."TP/Previous Year blocked" then begin
              GbBlockLastYear := true;
            end;
          end;
        end;

        case GrSetup2."TP/First Field in the Form" of
          GrSetup2."TP/First Field in the Form"::"Employee-No.":
            begin
            end;
          GrSetup2."TP/First Field in the Form"::"ID No.":
            begin
            end;
        end;

        //XXX ADDIN ->
        GIDOLDBALVALVisible := false;
        GIDOLDBALTEXTVisible := false;
        //XXX ADDIN <-

        GtAlternativeBal := '';
        GnAlternativeBal := 0;
        GrTimeAcc.Reset;
        GrTimeAcc.SetFilter(GrTimeAcc."EP/Alternative Balance Output",'=%1',true);
        if GrTimeAcc.Find('-') then begin
          GIDOLDBALVALVisible := true;
          GIDOLDBALTEXTVisible := true;
          GcAlternativeBal := GrTimeAcc."No.";
          GtAlternativeBal := PadStr(GrTimeAcc.Description,30);
          GnAlternativeBal := 0;
        end;

        //XXX ADDIN ->
        lStringBuilder := lStringBuilder.StringBuilder();

        lStringBuilder.Append('<Init>');
        lStringBuilder.Append('<Year>' + Format(GiYear) + '</Year>');
        lStringBuilder.Append('<TimeAccount>');

        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)",8);
        if GbDEAAbsDayCreateTM then begin
          GrTimeAcc.SetRange(GrTimeAcc."Time Manager: insert allowed",true);
        end;
        if UpperCase(UserId) <> '' then begin
          GrUserLine.Reset;
          GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
          if GrUserLine.Find('-') then begin
            if GrUserLine."Filter Time Accounts" <> '' then begin
              GrTimeAcc.SetFilter(GrTimeAcc."No.",GrUserLine."Filter Time Accounts");
            end;
          end;
        end;
        if GrTimeAcc.Find('-') then begin
          repeat
            lStringBuilder.Append('<Record>');
            lStringBuilder.Append('<No>' + GrTimeAcc."No." + '</No>');
            lStringBuilder.Append('<Description>' + '(' + GrTimeAcc.Character + ') ' + GrTimeAcc.Description + '</Description>');
            lStringBuilder.Append('</Record>');
          until GrTimeAcc.Next = 0;
        end;

        lStringBuilder.Append('</TimeAccount>');

        lStringBuilder.Append('</Init>');
        Clear(GtSendMessage);
        GtSendMessage.AddText(lStringBuilder.ToString());
        //XXX ADDIN <-

        if GcEmplNo <> '' then begin
          if GrEmployee.Get(GcEmplNo) then begin
            VarRecCreate;
            CurrPage.Update(false);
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
        #2..25
            GbAbsDayInsertTM := GrUserLine."EP/Abs.Day Insert Time Manager";
        #27..63
        GIDOLDBALVALVisible := false;
        GIDOLDBALTEXTVisible := false;
        #68..80
        FillAdditionalInfo;
        */
        //end;

    trigger ControlAddInReady()
    begin
        ControlAddInReady;
    end;

    trigger CalendarClick(index: Integer; data: Text)
    begin
        CalendarClickAddIn(index, data);
    end;

    trigger MenuItemClick(index: Integer; data: Text)
    begin
        MenuItemClickAddIn(index, data);
    end;


    //Unsupported feature: Code Modification on "Def(PROCEDURE 2)".

    //procedure Def();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GcEmplNo := PcEmplNo;
    GcIdentNo := PcIdentNo;
    GtName := PtName;
    #4..9
    GrSetup2.Get('1');
    GrEmployee.Get(GcEmplNo);
    CalculateRemVac;

    GrDate.Reset;
    GrDate.SetRange(GrDate."Period Type",GrDate."Period Type"::Date);
    GrDate.SetRange(GrDate."Period Start",GdFrDatInp);
    if GrDate.Find('-') then begin
      GtFrWeekday := GrDate."Period Name";
      GtToWeekday := GrDate."Period Name";
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..12
    CalcAdditionalInfo;
    #13..20
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: LbComment) (VariableCollection) on "Save(PROCEDURE 1113500000)".


    //Unsupported feature: Variable Insertion (Variable: LtComment) (VariableCollection) on "Save(PROCEDURE 1113500000)".



    //Unsupported feature: Code Modification on "Save(PROCEDURE 1113500000)".

    //procedure Save();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    if GbDEASave then begin
      Error(TgError008);
    end;
    #4..16
          Error(TgError018);
      end;
    end;
    if GcAbsDay1 <> '' then begin
      if not GrTimeAcc.Get(GcAbsDay1) then begin
        Error(TgError001,GcAbsDay1);
    #23..110

      LbFlag := true;
      if GoSelectFunction = GoSelectFunction::"Einfügen" then begin
        if GrDepartment.Get(GrEmployee."Department No.",0) then begin
          if GrDepartment."Dept.Minimum Capacity" > 0 then begin
            if (GdToDatInp - GdFrDatInp) <= 370 then begin
    #117..123
              GrVarRec.SetRange(GrVarRec."Code 4",'1','10000');
              if GrVarRec.Find('-') then begin
                GrVarRec.DeleteAll;
              end;
            end;
          end;
        end;
    #131..141
              if GrVarRec.Find('-') then begin
                GrVarRec.DeleteAll;
              end;
            end;
          end;
        end;
    #148..212
        end;
        CalculateVacPlus;
        CalculateRemVac;
        if GrSetup2."GE/EP/Auto. 42-Days Check" then begin
          Check42Days(false);
        end;
        VarRecCreate;

        if GoSelectFunction = GoSelectFunction::"Einfügen" then begin
    #222..245
            end;
            CalculateVacPlus;
            CalculateRemVac;
            VarRecCreate;
          end else begin
            GuStdServices.ReadYear(GrEmployee,LdBegActYear,LdEndActYear);
    #252..279
                end;
                CalculateVacPlus;
                CalculateRemVac;
                VarRecCreate;
              end;
            end;
    #286..364
              GrEmployee."Std.Vac.Days Car.Fwd.Prev.Y." := LnRemVac;
              GrEmployee.Modify;
              CalculateRemVac;
            end;
          end;
        end;
    #371..378
              LdFrPeriod := GrPayGroup."Begin current Period";
              LdToPeriod := GrPayGroup."End current Period";
            end;
          end;
        end;

    #385..505
              end;
              CalculateVacPlus;
              CalculateRemVac;
            end;
          until GrEmployee.Next = 0;
          GwWindowPost.Close();
    #512..536
        GbmContinuation[LiI,LiJ] := false;
      end;
    end;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..19
    if (GrSetup."TP/Save integrated Data" = false) then begin
      LbFlag := false;
      GrTimePlan.Reset;
      GrTimePlan.SetRange(GrTimePlan."Employee No.",GcEmplNo);
      GrTimePlan.SetRange(GrTimePlan."Current Date",GdFrDatInp,GdToDatInp);
      if GrTimePlan.Find('-') then begin
        repeat
          if (GrTimePlan."TP/Integration Status" = GrTimePlan."TP/Integration Status"::"Integrated Pay") or
             (GrTimePlan."TP/Integration Status" = GrTimePlan."TP/Integration Status"::"Integrated Pay/FDC") then begin
            LbFlag := true;
          end;
        until (GrTimePlan.Next = 0) or LbFlag;
      end;
      if LbFlag then begin
        Error(TgError027);
      end;
    end;
    #20..113
        LbComment := false;
        LtComment := '';

        if GcAbsDay1 <> '' then begin
          if GrTimeAcc.Get(GcAbsDay1) then begin
            if GrTimeAcc."Absent Day - Insert Comment" then begin
              LbComment := true;
    #128..130
        if GcAbsDay2 <> '' then begin
          if GrTimeAcc.Get(GcAbsDay2) then begin
            if GrTimeAcc."Absent Day - Insert Comment" then begin
              LbComment := true;
    #145..147

        if LbComment then begin
          Clear(GfRemark);

          if GrTimePlan.Get(GrEmployee."No.",GdFrDatInp) then begin
            GfRemark.RemarkDef(GrTimePlan."TP/Remark");

            if GfRemark.RunModal = ACTION::OK then begin
              if GfRemark.RemarkBack <> '' then begin
                LtComment := GfRemark.RemarkBack;
              end else begin
                Error(TgError026);
    #127..130

    #114..215
        CalcAdditionalInfo;
    #216..218

        if LbComment then begin
          GrTimePlan.Reset;
          GrTimePlan.SetRange(GrTimePlan."Employee No.",GrEmployee."No.");
          GrTimePlan.SetRange(GrTimePlan."Current Date",GdFrDatInp,GdToDatInp);
          if GrTimePlan.Find('-') then begin
            repeat
              GrTimePlan."TP/Remark" := LtComment;
              GrTimePlan.Modify;
            until GrTimePlan.Next = 0;
    #382..384
    #219..248
            CalcAdditionalInfo;
    #249..282
                CalcAdditionalInfo;
    #283..367
              CalcAdditionalInfo;
    #368..508
              CalcAdditionalInfo;
    #509..539
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: LtColor1) (VariableCollection) on "VarRecCreate(PROCEDURE 1113500026)".


    //Unsupported feature: Variable Insertion (Variable: LtColor2) (VariableCollection) on "VarRecCreate(PROCEDURE 1113500026)".



    //Unsupported feature: Code Modification on "VarRecCreate(PROCEDURE 1113500026)".

    //procedure VarRecCreate();
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    GtTitle := GcEmplNo + ' ' + GtName;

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

    GbCollectClock := false;

    for GiI := 1 to 12 do begin
      for GiJ := 1 to 31 do begin
        GimWeekday[GiI,GiJ] := 0;
        GdmAbsDay[GiI,GiJ] := 0D;
      end;
    end;

    GdFrDate := GdFrYear;
    GdToDate := GuStdServices.TvGoMonth(GdFrDate,0,false,true);

    GvVarRec.Reset;
    if GvVarRec.Find('-') then begin
      repeat
        GvVarRec.DeleteAll;
      until GvVarRec.Next = 0;
    end;

    GvTimeClock.Reset;
    if GvTimeClock.Find('-') then begin
      repeat
        GvTimeClock.Delete;
      until GvTimeClock.Next = 0;
    end;

    GrTimeClock.Reset;
    GrTimeClock.SetRange(GrTimeClock."Employee No.",GcEmplNo);
    GrTimeClock.SetRange(GrTimeClock."Current Date",DMY2Date(1,1,GiYear),DMY2Date(31,12,GiYear));
    GrTimeClock.SetRange(GrTimeClock."Line No.",1);
    if GrTimeClock.Find('-') then begin
      repeat
        GvTimeClock.Copy(GrTimeClock);
        GvTimeClock.Insert;
      until GrTimeClock.Next = 0;
    end;

    //XXX ADDIN ->
    lStringBuilder := lStringBuilder.StringBuilder();
    lStringBuilder.Append('<Data>');

    lStringBuilder.Append('<Year>' + Format(GiYear) + '</Year>');
    lStringBuilder.Append('<TimeAccount>');
    GrTimeAcc.Reset;
    GrTimeAcc.SetRange(GrTimeAcc."Class (General)",8);
    if GbDEAAbsDayCreateTM then begin
      GrTimeAcc.SetRange(GrTimeAcc."Time Manager: insert allowed",true);
    end;
    if UpperCase(UserId) <> '' then begin
      GrUserLine.Reset;
      GrUserLine.SetRange(GrUserLine."User No.",UpperCase(UserId));
      if GrUserLine.Find('-') then begin
        if GrUserLine."Filter Time Accounts" <> '' then begin
          GrTimeAcc.SetFilter(GrTimeAcc."No.",GrUserLine."Filter Time Accounts");
        end;
      end;
    end;
    if GrTimeAcc.Find('-') then begin
      repeat
        lStringBuilder.Append('<Record>');
        lStringBuilder.Append('<No>' + GrTimeAcc."No." + '</No>');
        lStringBuilder.Append('<Description>' + '(' + GrTimeAcc.Character + ') ' + GrTimeAcc.Description + '</Description>');
        lStringBuilder.Append('</Record>');
      until GrTimeAcc.Next = 0;
    end;
    lStringBuilder.Append('</TimeAccount>');
    //XXX ADDIN <-

    GiRecCount := 100001;
    GvVarRec.Init;
    GvVarRec."Code 1" := Format(GiRecCount);
    GvVarRec.Insert;
    GvVarRec."Shorttext 1" := GtYear;
    GvVarRec."Code 3" := GcEmplNo;
    GvVarRec.Modify;
    repeat
      GiRecCount := GiRecCount + 1;
      GvVarRec.Init;
      GvVarRec."Code 1" := Format(GiRecCount);
      GvVarRec.Insert;
      GrDate.Reset;
      GrDate.SetRange(GrDate."Period Type",GrDate."Period Type"::Month);
      GrDate.SetRange(GrDate."Period No.",GiRecCount - 100001);
      if GrDate.Find('-') then begin
        GvVarRec."Shorttext 1" := GrDate."Period Name";
      end;
      GvVarRec."Code 3" := GcEmplNo;
      GvVarRec."Integer 1" := GiRecCount - 100001;

      for GiI := 1 to 31 do begin
        GtmAbsDay[GiI] := '';
        GcmTimeAcc1[GiI] := '';
        GcmTimeAcc2[GiI] := '';
        GbmHoliday[GiI] := false;
        GbmWeekend[GiI] := false;
        GbmPresent[GiI] := false;
        GtmToolTip[GiI] := '';
      end;

      GiI := 1;
      GdDate := GdFrDate;
      GoRegion := GrSetup."GE/State No.";
      repeat
        GtLeftByte := ' ';
        GtRightByte := ' ';
        GrDate.Reset;
        GrDate.SetRange(GrDate."Period Type",GrDate."Period Type"::Date);
        GrDate.SetRange(GrDate."Period Start",GdDate);
        if GrDate.Find('-') then begin
          GimWeekday[GiRecCount - 100001,GiI] := GrDate."Period No.";
          GdmAbsDay[GiRecCount - 100001,GiI] := GdDate;
          GiDay := Date2DMY(GdDate,1);
          GtmToolTip[GiDay] := Format(GdDate);
          if GrSetup2."GE/Control Working Days" then begin
            case GrDate."Period No." of
              1:
                begin
                  if not GrSetup2."GE/Monday Working Day" then begin
                    GiDay := Date2DMY(GdDate,1);
                    GtmAbsDay[GiDay] := '__';
                    GbmWeekend[GiDay] := true;
                  end;
                end;
              2:
                begin
                  if not GrSetup2."GE/Tuesday Working Day" then begin
                    GiDay := Date2DMY(GdDate,1);
                    GtmAbsDay[GiDay] := '__';
                    GbmWeekend[GiDay] := true;
                  end;
                end;
              3:
                begin
                  if not GrSetup2."GE/Wednesday Working Day" then begin
                    GiDay := Date2DMY(GdDate,1);
                    GtmAbsDay[GiDay] := '__';
                    GbmWeekend[GiDay] := true;
                  end;
                end;
              4:
                begin
                  if not GrSetup2."GE/Thursday Working Day" then begin
                    GiDay := Date2DMY(GdDate,1);
                    GtmAbsDay[GiDay] := '__';
                    GbmWeekend[GiDay] := true;
                  end;
                end;
              5:
                begin
                  if not GrSetup2."GE/Friday Working Day" then begin
                    GiDay := Date2DMY(GdDate,1);
                    GtmAbsDay[GiDay] := '__';
                    GbmWeekend[GiDay] := true;
                  end;
                end;
              6:
                begin
                  if not GrSetup2."GE/Saturday Working Day" then begin
                    GiDay := Date2DMY(GdDate,1);
                    GtmAbsDay[GiDay] := '__';
                    GbmWeekend[GiDay] := true;
                  end;
                end;
              7:
                begin
                  if not GrSetup2."GE/Sunday Working Day" then begin
                    GiDay := Date2DMY(GdDate,1);
                    GtmAbsDay[GiDay] := '__';
                    GbmWeekend[GiDay] := true;
                  end;
                end;
            end;
          end else begin
            if (GrDate."Period No." = 6) or (GrDate."Period No." = 7) then begin
              GiDay := Date2DMY(GdDate,1);
              GtmAbsDay[GiDay] := '__';
              GbmWeekend[GiDay] := true;
            end;
            if GrSetup2."GE/EP/Marked no Target Time" then begin
              if GuStdServices.ReadTarTimeDay(GrEmployee,GdDate) = 0 then begin
                GiDay := Date2DMY(GdDate,1);
                GtmAbsDay[GiDay] := '__';
                GbmWeekend[GiDay] := true;
              end;
            end;
          end;
        end;
        GvTimeClock.Reset;
        GvTimeClock.SetRange(GvTimeClock."Employee No.",GcEmplNo);
        GvTimeClock.SetRange(GvTimeClock."Current Date",GdDate);
        if GvTimeClock.Find('-') then begin
          if ((GvTimeClock."Coming Clocking Original" <> 0T) and (GvTimeClock."Coming Source" <> 2)) or
             ((GvTimeClock."Leaving Clocking Original" <> 0T) and (GvTimeClock."Leaving Source" <> 2)) then begin
            GiDay := Date2DMY(GvTimeClock."Current Date",1);
            GtLeftByte := '.';
            GtRightByte := '.';
            GtmAbsDay[GiDay] := GtLeftByte + GtRightByte;
            GbmPresent[GiDay] := true;
          end;
        end;
        if GrEmployee."State No." > 0 then begin
          GoRegion := GrEmployee."State No.";
        end;
        GrCalendar.Reset;
        GrCalendar.SetRange(GrCalendar."State No.",GoRegion);
        GrCalendar.SetRange(GrCalendar."Current Date",GdDate);
        if GrCalendar.Find('-') then begin
          LbFlag := true;
          if GrCalendar."TA No. Public Holiday" <> '' then begin
            if GrTimeAcc.Get(GrCalendar."TA No. Public Holiday") then begin
              if GrTimeAcc."Pre-Pub. Holiday no Output EP" then begin
                LbFlag := false;
              end;
            end;
          end;
          if LbFlag then begin
            GimWeekday[GiRecCount - 100001,GiI] := 8;
            GrCalendar.CalcFields(GrCalendar."TA Char. Public Holiday");
            GrCalendar.CalcFields(GrCalendar."TA Char. Public Holiday Indiv.");
            GiDay := Date2DMY(GrCalendar."Current Date",1);
            GtLeftByte := ' ';
            if GrCalendar."TA Char. Public Holiday Indiv." <> '' then
              GtLeftByte := GrCalendar."TA Char. Public Holiday Indiv.";
            if GrCalendar."TA Char. Public Holiday" <> '' then
              GtLeftByte := GrCalendar."TA Char. Public Holiday";
            GtmAbsDay[GiDay] := GtLeftByte + GtRightByte;
            GcmTimeAcc1[GiDay] := GrCalendar."TA No. Public Holiday";
            GbmHoliday[GiDay] := true;
            GtmToolTip[GiDay] := Format(GrCalendar."Current Date") + ' - ' + GrCalendar.Holidayname;
          end;
        end;
        GiI := GiI + 1;
        GdDate := GdDate + 1;
      until GdDate > GdToDate;

      GrTimePlan.Reset;
      GrTimePlan.SetRange(GrTimePlan."Employee No.",GcEmplNo);
      GrTimePlan.SetRange(GrTimePlan."Current Date",GdFrDate,GdToDate);
      if GrTimePlan.Find('-') then begin
        repeat
          if GiOutputMode = 1 then begin
            if (GrTimePlan."TA No. Absent Day 1" <> '') or (GrTimePlan."TA No. Absent Day 2" <> '') then begin
              GrTimePlan.CalcFields(GrTimePlan."TA Char. Absent Day 1");
              GrTimePlan.CalcFields(GrTimePlan."TA Char. Absent Day 2");
              GiDay := Date2DMY(GrTimePlan."Current Date",1);
              GtLeftByte := '-';
              GtRightByte := '-';
              if GrTimePlan."TA Char. Absent Day 1" <> '' then
                GtLeftByte := GrTimePlan."TA Char. Absent Day 1";
              if GrTimePlan."TA Char. Absent Day 2" <> '' then
                GtRightByte := GrTimePlan."TA Char. Absent Day 2";
              GtmAbsDay[GiDay] := GtLeftByte + GtRightByte;
              GcmTimeAcc1[GiDay] := GrTimePlan."TA No. Absent Day 1";
              GcmTimeAcc2[GiDay] := GrTimePlan."TA No. Absent Day 2";
              GtmToolTip[GiDay] := Format(GrTimePlan."Current Date") + ' - ' + GrTimePlan."Absent Day";
            end;
          end else begin
            if GiOutputMode = 2 then begin
              if (GrTimePlan."TA No. Absent Day 3" <> '') or (GrTimePlan."TA No. Absent Day 4" <> '') then begin
                GrTimePlan.CalcFields(GrTimePlan."TA Char. Absent Day 3");
                GrTimePlan.CalcFields(GrTimePlan."TA Char. Absent Day 4");
                GiDay := Date2DMY(GrTimePlan."Current Date",1);
                GtLeftByte := '-';
                GtRightByte := '-';
                if GrTimePlan."TA Char. Absent Day 3" <> '' then
                  GtLeftByte := GrTimePlan."TA Char. Absent Day 3";
                if GrTimePlan."TA Char. Absent Day 4" <> '' then
                  GtRightByte := GrTimePlan."TA Char. Absent Day 4";
                GtmAbsDay[GiDay] := GtLeftByte + GtRightByte;
                GcmTimeAcc1[GiDay] := GrTimePlan."TA No. Absent Day 3";
                GcmTimeAcc2[GiDay] := GrTimePlan."TA No. Absent Day 4";
                GtmToolTip[GiDay] := Format(GrTimePlan."Current Date") + ' - ' + GrTimePlan."Absent Day";
              end;
            end else begin
              if GrTimePlan."TA No. Special Day" <> '' then begin
                GrTimePlan.CalcFields(GrTimePlan."TA Char. Special Day");
                GiDay := Date2DMY(GrTimePlan."Current Date",1);
                GtLeftByte := '-';
                GtRightByte := '-';
                if GrTimePlan."TA Char. Special Day" <> '' then
                  GtLeftByte := GrTimePlan."TA Char. Special Day";
                GtmAbsDay[GiDay] := GtLeftByte;
                GcmTimeAcc1[GiDay] := GrTimePlan."TA No. Special Day";
                GtmToolTip[GiDay] := Format(GrTimePlan."Current Date") + ' - ' + GrTimePlan."Absent Day";
              end;
            end;
          end;
        until GrTimePlan.Next = 0;
      end;

      //XXX ADDIN ->
      for GiI := 1 to 31 do begin
        lStringBuilder.Append('<Record>');
        lStringBuilder.Append('<Day>' + Format(GiI) + '</Day>');
        lStringBuilder.Append('<Month>' + Format(GiRecCount - 100001) + '</Month>');
        lStringBuilder.Append('<Year>' + Format(GiYear) + '</Year>');

        GtLeftByte := ' ';
        GtRightByte := ' ';
        if (StrLen(GtmAbsDay[GiI]) = 1) then begin
          GtLeftByte := GtmAbsDay[GiI];
          GtRightByte := ' ';
        end;
        if (StrLen(GtmAbsDay[GiI]) = 2) then begin
          GtLeftByte := CopyStr(GtmAbsDay[GiI],1,1);
          GtRightByte := CopyStr(GtmAbsDay[GiI],2,1);
        end;

        LiColor1 := 0;
        if GcmTimeAcc1[GiI] <> '' then begin
          if GrTimeAcc.Get(GcmTimeAcc1[GiI]) then begin
            LiColor1 := GrTimeAcc."Color Value Employee Planning";
          end;
        end;

        LiColor2 := 0;
        if GcmTimeAcc2[GiI] <> '' then begin
          if GrTimeAcc.Get(GcmTimeAcc2[GiI]) then begin
            LiColor2 := GrTimeAcc."Color Value Employee Planning";
          end;
        end;

        lStringBuilder.Append('<Character1>' + GtLeftByte + '</Character1>');
        lStringBuilder.Append('<Color1>' + Format(LiColor1) + '</Color1>');
        lStringBuilder.Append('<Character2>' + GtRightByte + '</Character2>');
        lStringBuilder.Append('<Color2>' + Format(LiColor2) + '</Color2>');

        if (GbmHoliday[GiI] = true) then begin
          lStringBuilder.Append('<PublicHoliday>true</PublicHoliday>');
        end else begin
          lStringBuilder.Append('<PublicHoliday>false</PublicHoliday>');
        end;

        if (GbmWeekend[GiI] = true) then begin
          lStringBuilder.Append('<Weekend>true</Weekend>');
        end else begin
          lStringBuilder.Append('<Weekend>false</Weekend>');
        end;

        lStringBuilder.Append('<ToolTip>' + GtmToolTip[GiI] + '</ToolTip>');
        lStringBuilder.Append('</Record>');
      end;
      //XXX ADDIN <-

      GvVarRec."Day 1" := GtmAbsDay[1];
      GvVarRec."Day 2" := GtmAbsDay[2];
      GvVarRec."Day 3" := GtmAbsDay[3];
      GvVarRec."Day 4" := GtmAbsDay[4];
      GvVarRec."Day 5" := GtmAbsDay[5];
      GvVarRec."Day 6" := GtmAbsDay[6];
      GvVarRec."Day 7" := GtmAbsDay[7];
      GvVarRec."Day 8" := GtmAbsDay[8];
      GvVarRec."Day 9" := GtmAbsDay[9];
      GvVarRec."Day 10" := GtmAbsDay[10];
      GvVarRec."Day 11" := GtmAbsDay[11];
      GvVarRec."Day 12" := GtmAbsDay[12];
      GvVarRec."Day 13" := GtmAbsDay[13];
      GvVarRec."Day 14" := GtmAbsDay[14];
      GvVarRec."Day 15" := GtmAbsDay[15];
      GvVarRec."Day 16" := GtmAbsDay[16];
      GvVarRec."Day 17" := GtmAbsDay[17];
      GvVarRec."Day 18" := GtmAbsDay[18];
      GvVarRec."Day 19" := GtmAbsDay[19];
      GvVarRec."Day 20" := GtmAbsDay[20];
      GvVarRec."Day 21" := GtmAbsDay[21];
      GvVarRec."Day 22" := GtmAbsDay[22];
      GvVarRec."Day 23" := GtmAbsDay[23];
      GvVarRec."Day 24" := GtmAbsDay[24];
      GvVarRec."Day 25" := GtmAbsDay[25];
      GvVarRec."Day 26" := GtmAbsDay[26];
      GvVarRec."Day 27" := GtmAbsDay[27];
      GvVarRec."Day 28" := GtmAbsDay[28];
      GvVarRec."Day 29" := GtmAbsDay[29];
      GvVarRec."Day 30" := GtmAbsDay[30];
      GvVarRec."Day 31" := GtmAbsDay[31];

      GvVarRec.Modify;

      GdFrDate := GdToDate + 1;
      GdToDate := GuStdServices.TvGoMonth(GdFrDate,0,false,true);

    until GiRecCount = 100013;
    GvVarRec.Find('-');

    //XXX ADDIN ->
    lStringBuilder.Append('</Data>');
    Clear(GtSendMessage);
    GtSendMessage.AddText(lStringBuilder.ToString());
    //XXX ADDIN <-
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..38
      GvVarRec.DeleteAll;
    #42..45
      GvTimeClock.DeleteAll;
    #49..62
    InitAddIn;
    lDateBoxHelper := lDateBoxHelper.DateBoxHelper();
    #91..121
        GbmOutOfEmployment[GiI] := false;
    #122..197
    #203..208
            end else begin
              if (GrDate."Period No." = 6) or (GrDate."Period No." = 7) then begin
                GiDay := Date2DMY(GdDate,1);
                GtmAbsDay[GiDay] := '__';
                GbmWeekend[GiDay] := true;
    #237..239
    #211..255
        if (GrEmployee."Employment Date" <> 0D) then begin
          if (GrEmployee."Employment Date" > GdDate) then begin
            GiDay := Date2DMY(GdDate,1);
            GbmOutOfEmployment[GiDay] := true;
          end;
        end;
        if (GrEmployee."Leaving Date" <> 0D) then begin
          if (GrEmployee."Leaving Date" < GdDate) then begin
            GiDay := Date2DMY(GdDate,1);
            GbmOutOfEmployment[GiDay] := true;
    #337..339
    #256..311

          if GrTimePlan."TP/Remark" <> '' then begin
            GiDay := Date2DMY(GrTimePlan."Current Date",1);
            GtmToolTip[GiDay] := GtmToolTip[GiDay] + ' - ' + TgField003 + ': ' + GrTimePlan."TP/Remark";
          end;
    #312..316
    #322..332
        LtColor1 := '';
        if GcmTimeAcc1[GiI] <> '' then begin
          if GrTimeAcc.Get(GcmTimeAcc1[GiI]) then begin
            LtColor1 := GetColor(GrTimeAcc."Color Value Employee Planning");
    #344..346
        LtColor2 := '';
        if GcmTimeAcc2[GiI] <> '' then begin
          if GrTimeAcc.Get(GcmTimeAcc2[GiI]) then begin
            LtColor2 := GetColor(GrTimeAcc."Color Value Employee Planning");
          end;
        end;

        if GbmHoliday[GiI] = true then begin
          LtColor1 := '#8DA0D2';
          LtColor2 := '#8DA0D2';
        end;

        if GbmWeekend[GiI] = true then begin
          LtColor1 := '#8DA0D2';
          LtColor2 := '#8DA0D2';
        end;

        lDateBoxHelper.Add(GiRecCount - 100001,GiI,GtLeftByte,LtColor1,GtRightByte,LtColor2,GtmToolTip[GiI],GbmOutOfEmployment[GiI]);
    #366..404
    #406..409
    CurrPage.AddIn.FillDateBoxList(lDateBoxHelper.Get());
    //XXX ADDIN <-

    CurrPage.Update(false);
    */
    //end;

    procedure FillAdditionalInfo()
    var
        LiI: Integer;
    begin
        GIDADD1Visible := false;
        GIDADD2Visible := false;
        GIDADD3Visible := false;
        GIDADD4Visible := false;

        for LiI := 1 to 4 do begin
            GcmAddInfo[LiI] := '';
            GtmAddInfo[LiI] := '';
            GnmAddInfo[LiI] := 0;
        end;

        LiI := 0;

        if GrSetup."GE/EP/TA-Group Additional Info" <> '' then begin
            GrTAGrLine.Reset;
            GrTAGrLine.SetRange(GrTAGrLine."Time Account Group No.", GrSetup."GE/EP/TA-Group Additional Info");
            if GrTAGrLine.Find('-') then begin
                repeat
                    LiI := LiI + 1;

                    GrTimeAcc.Reset;
                    GrTimeAcc.SetRange(GrTimeAcc."No.", GrTAGrLine."Time Account No.");
                    if GrTimeAcc.Find('-') then begin
                        GcmAddInfo[LiI] := GrTimeAcc."No.";
                        GtmAddInfo[LiI] := PadStr(GrTimeAcc.Description, 30);
                        GnmAddInfo[LiI] := 0;

                        case LiI of
                            1:
                                begin
                                    GIDADD1Visible := true;
                                end;
                            2:
                                begin
                                    GIDADD2Visible := true;
                                end;
                            3:
                                begin
                                    GIDADD3Visible := true;
                                end;
                            4:
                                begin
                                    GIDADD4Visible := true;
                                end;
                        end;
                    end;

                until (GrTAGrLine.Next = 0) or (LiI >= 4);
            end;
        end;
    end;

    procedure CalcAdditionalInfo()
    var
        LiI: Integer;
        LdBegActYear: Date;
        LdEndActYear: Date;
    begin
        GuStdServices.ReadYear(GrEmployee, LdBegActYear, LdEndActYear);

        for LiI := 1 to 4 do begin
            if GcmAddInfo[LiI] <> '' then begin
                GrEmployee.SetRange(GrEmployee."Date Filter", LdBegActYear, LdEndActYear);
                GrEmployee.SetRange(GrEmployee."Time Account Filter 1", GcmAddInfo[LiI]);
                GrEmployee.CalcFields(GrEmployee."Time Account direct 1");
                GnmAddInfo[LiI] := GrEmployee."Time Account direct 1";
            end;
        end;
    end;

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
                // grün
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

    procedure InitAddIn()
    begin
        //InitAddIn

        CurrPage.AddIn.Init(GiYear);

        lLanguageHelper := lLanguageHelper.LanguageHelper();
        lLanguageHelper.Add('lblMonth1', Format(DMY2Date(1, 1, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('lblMonth2', Format(DMY2Date(1, 2, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('lblMonth3', Format(DMY2Date(1, 3, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('lblMonth4', Format(DMY2Date(1, 4, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('lblMonth5', Format(DMY2Date(1, 5, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('lblMonth6', Format(DMY2Date(1, 6, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('lblMonth7', Format(DMY2Date(1, 7, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('lblMonth8', Format(DMY2Date(1, 8, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('lblMonth9', Format(DMY2Date(1, 9, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('lblMonth10', Format(DMY2Date(1, 10, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('lblMonth11', Format(DMY2Date(1, 11, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('lblMonth12', Format(DMY2Date(1, 12, GiYear), 0, '<Month Text>'));
        lLanguageHelper.Add('mnuAbsentDay', TgField010);
        lLanguageHelper.Add('mnuAbsentDay1', TgField011);
        lLanguageHelper.Add('mnuAbsentDay2', TgField012);
        lLanguageHelper.Add('mnuDelete', TgField013);
        lLanguageHelper.Add('mnuClose', TgField014);
        CurrPage.AddIn.SetLanguage(lLanguageHelper.Get());

        CurrPage.AddIn.CreateRows();
        CurrPage.AddIn.CreateColumns();
        CurrPage.AddIn.CreateDateBoxes();

        lAbsentDayHelper := lAbsentDayHelper.AbsentDayHelper();
        GrTimeAcc.Reset;
        GrTimeAcc.SetRange(GrTimeAcc."Class (General)", 8);
        if GbAbsDayInsertTM then begin
            GrTimeAcc.SetRange(GrTimeAcc."Time Manager: insert allowed", true);
        end;
        if UpperCase(UserId) <> '' then begin
            GrUserLine.Reset;
            GrUserLine.SetRange(GrUserLine."User No.", UpperCase(UserId));
            if GrUserLine.Find('-') then begin
                if GrUserLine."Filter Time Accounts" <> '' then begin
                    GrTimeAcc.SetFilter(GrTimeAcc."No.", GrUserLine."Filter Time Accounts");
                end;
            end;
        end;
        if GrTimeAcc.Find('-') then begin
            repeat
                lAbsentDayHelper.Add(GrTimeAcc."No.", '(' + GrTimeAcc.Character + ') ' + GrTimeAcc.Description);
            until GrTimeAcc.Next = 0;
        end;
        CurrPage.AddIn.CreateContextMenu(lAbsentDayHelper.Get());
    end;

    procedure ControlAddInReady()
    begin
        //ControlAddInReady

        if GcEmplNo <> '' then begin
            if GrEmployee.Get(GcEmplNo) then begin
                VarRecCreate;
            end;
        end else begin
            InitAddIn;
        end;
    end;

    procedure CalendarClickAddIn(index: Integer; data: Text)
    var
        LiID: Integer;
        LdDate: Date;
    begin
        //CalendarClickAddIn

        //XXX ADDIN ->
        case index of
            0:
                begin
                    Error(Format(data));
                end;
            1:
                begin
                    if Evaluate(LiID, Format(data)) then begin
                        LdDate := DMY2Date(1, 1, GiYear);
                        LdDate := LdDate + LiID - 1;
                        GdFrDatInp := LdDate;
                        GdFrDatInpOnValidate;
                    end;
                end;
            2:
                begin
                    if Evaluate(LiID, Format(data)) then begin
                        LdDate := DMY2Date(1, 1, GiYear);
                        LdDate := LdDate + LiID - 1;
                        GdToDatInp := LdDate;
                        GdToDatInpOnValidate;
                    end;
                end;
        end;
        //XXX ADDIN <-
    end;

    procedure MenuItemClickAddIn(index: Integer; data: Text)
    var
        LiOption: Integer;
    begin
        //MenuItemClickAddIn

        //XXX ADDIN ->
        case index of
            0:
                begin
                    Error(Format(data));
                end;
            10:
                begin
                    if Evaluate(LiOption, Format(data)) then begin
                        GoSelectFunction := LiOption;
                    end;
                end;
            11:
                begin
                    GcAbsDay1 := Format(data);
                end;
            12:
                begin
                    GcAbsDay2 := Format(data);
                end;
            100:
                begin
                    Save;
                end;
        end;
        //XXX ADDIN <-
    end;

    //Unsupported feature: Deletion (VariableCollection) on "VarRecCreate(PROCEDURE 1113500026).LiColor1(Variable 1113500002)".


    //Unsupported feature: Deletion (VariableCollection) on "VarRecCreate(PROCEDURE 1113500026).LiColor2(Variable 1113500001)".

}

