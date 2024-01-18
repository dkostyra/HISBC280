pageextension 50441 HISpageextension50441 extends "TP.Departments/T"
{

    //Unsupported feature: Property Modification (PageType) on ""TP.Departments/T"(Page 5056410)".

    layout
    {
        modify(GcDepartment)
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrigAct[1,1]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrigAct[1,1]"(Control 1113500016)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrigAct[1,1]"(Control 1113500016)".

            ApplicationArea = All;
        }
        modify("GcmBezOrigAct[1,1]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrigAct[1,2]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrigAct[1,2]"(Control 1113500014)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrigAct[1,2]"(Control 1113500014)".

            ApplicationArea = All;
        }
        modify("GcmBezOrigAct[1,2]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrigAct[1,3]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrigAct[1,3]"(Control 1113500012)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrigAct[1,3]"(Control 1113500012)".

            ApplicationArea = All;
        }
        modify("GcmBezOrigAct[1,3]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrigAct[1,4]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrigAct[1,4]"(Control 1113500010)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrigAct[1,4]"(Control 1113500010)".

            ApplicationArea = All;
        }
        modify("GcmBezOrigAct[1,4]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrigAct[2,1]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrigAct[2,1]"(Control 1113500008)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrigAct[2,1]"(Control 1113500008)".

            ApplicationArea = All;
        }
        modify("GcmBezOrigAct[2,1]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrigAct[2,2]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrigAct[2,2]"(Control 1113500006)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrigAct[2,2]"(Control 1113500006)".

            ApplicationArea = All;
        }
        modify("GcmBezOrigAct[2,2]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrigAct[2,3]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrigAct[2,3]"(Control 1113500004)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrigAct[2,3]"(Control 1113500004)".

            ApplicationArea = All;
        }
        modify("GcmBezOrigAct[2,3]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrigAct[2,4]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrigAct[2,4]"(Control 1113500002)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrigAct[2,4]"(Control 1113500002)".

            ApplicationArea = All;
        }
        modify("GcmBezOrigAct[2,4]")
        {
            ApplicationArea = All;
        }
        modify("Clocking 1")
        {
            ApplicationArea = All;
        }
        modify("Reference 1")
        {
            ApplicationArea = All;
        }
        modify("TP.Departments Code")
        {
            ApplicationArea = All;
        }
        modify("Decimal 1")
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action63>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }

        //Unsupported feature: Code Modification on ""<Action63>"(Action 63).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Confirm(TgText002,false) then begin
          for LiI := 1 to 160 do begin
            GzmInpClocDeptSplit[LiI] := 0T;
            GcmInpBezDeptSplit[LiI] := '';
            GcmInpDeptSplit[LiI] := '';
            GnmInpValDeptSplit[LiI] := 0;
          end;
          VarRecCreate;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Confirm(TgText002,false) then begin
          for LiI := 1 to 400 do begin
            GzmInpClockDeptSplit[LiI] := 0T;
        #4..9
        */
        //end;
    }


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpBezDeptSplit(Variable 1113500009)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpBezDeptSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpBezDeptSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpDeptSplit(Variable 1113500010)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpDeptSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpDeptSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GnmInpValDeptSplit(Variable 1113500011)".

    //var
    //>>>> ORIGINAL VALUE:
    //GnmInpValDeptSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GnmInpValDeptSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpBezDeptSplitOld(Variable 1113500014)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpBezDeptSplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpBezDeptSplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpDeptSplitOld(Variable 1113500015)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpDeptSplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpDeptSplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GnmInpValDeptSplitOld(Variable 1113500016)".

    //var
    //>>>> ORIGINAL VALUE:
    //GnmInpValDeptSplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GnmInpValDeptSplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmBezOrigAct(Variable 1113500018)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmBezOrigAct : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmBezOrigAct : 20,400;
    //Variable type has not been exported.

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GzmInpClockDeptSplit: array[400] of Time;

    var
        GzmInpClockDeptSplitOld: array[400] of Time;

    var
        GzmClockOrigAct: array[20, 400] of Time;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup.Get('1');
        GrSetup2.Get('1');
        GbOK := false;
        VarRecCreate;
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

        #1..4
        */
        //end;


        //Unsupported feature: Code Modification on "OnQueryClosePage".

        //trigger OnQueryClosePage(CloseAction: Action): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if CloseAction in [ACTION::OK,ACTION::LookupOK] then
          OKOnPush;
        if GbOK then begin
        #4..7
          if GcDepartment <> GcDepartmentOld then begin
            LbFlag := true;
          end;
          for LiI := 1 to 160 do begin
            if GzmInpClocDeptSplit[LiI] <> GzmInpClocDeptSplitOld[LiI] then begin
              LbFlag := true;
            end;
            if GcmInpBezDeptSplit[LiI] <> GcmInpBezDeptSplitOld[LiI] then begin
        #16..28
          end;
        end;
        exit(true);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
          for LiI := 1 to 400 do begin
            if GzmInpClockDeptSplit[LiI] <> GzmInpClockDeptSplitOld[LiI] then begin
        #13..31
        */
        //end;


        //Unsupported feature: Code Modification on "Def(PROCEDURE 1)".

        //procedure Def();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup2.Get('1');
        GcDepartment := PcDepartment;
        for LiI := 1 to 160 do begin
          GzmInpClocDeptSplit[LiI] := PzmInpClocDeptSplit[LiI];
          GcmInpBezDeptSplit[LiI] := PcmInpBezDeptSplit[LiI];
          GcmInpDeptSplit[LiI] := PcmInpDeptSplit[LiI];
          GnmInpValDeptSplit[LiI] := PnmInpValDeptSplit[LiI];
        end;
        if GrSetup2."TP/Dept.Entry/Order incl.Bre." then begin
          for LiI := 1 to 20 do begin
            for LiJ := 1 to 160 do begin
              GzmClocOrigAct[LiI,LiJ] := PzmClocAct[LiI,LiJ];
              GcmBezOrigAct[LiI,LiJ] := PcmBezAct[LiI,LiJ];
            end;
          end;
        end else begin
          for LiI := 1 to 20 do begin
            for LiJ := 1 to 160 do begin
              GzmClocOrigAct[LiI,LiJ] := PzmClocOrig[LiI,LiJ];
              GcmBezOrigAct[LiI,LiJ] := PcmBezOrig[LiI,LiJ];
            end;
          end;
        end;
        if GzmInpClocDeptSplit[1] = 0T then begin
          GzmInpClocDeptSplit[1] := GzmClocOrigAct[1,1];
        end;

        GcDepartmentOld := PcDepartment;
        for LiI := 1 to 160 do begin
          GzmInpClocDeptSplitOld[LiI] := PzmInpClocDeptSplit[LiI];
          GcmInpBezDeptSplitOld[LiI] := PcmInpBezDeptSplit[LiI];
          GcmInpDeptSplitOld[LiI] := PcmInpDeptSplit[LiI];
          GnmInpValDeptSplitOld[LiI] := PnmInpValDeptSplit[LiI];
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrSetup2.Get('1');
        GcDepartment := PcDepartment;
        for LiI := 1 to 400 do begin
          GzmInpClockDeptSplit[LiI] := PzmInpClockDeptSplit[LiI];
        #5..10
            for LiJ := 1 to 400 do begin
              GzmClockOrigAct[LiI,LiJ] := PzmClockAct[LiI,LiJ];
        #13..17
            for LiJ := 1 to 400 do begin
              GzmClockOrigAct[LiI,LiJ] := PzmClockOrig[LiI,LiJ];
        #20..23
        if GzmInpClockDeptSplit[1] = 0T then begin
          GzmInpClockDeptSplit[1] := GzmClockOrigAct[1,1];
        #26..28
        for LiI := 1 to 400 do begin
          GzmInpClockDeptSplitOld[LiI] := PzmInpClockDeptSplit[LiI];
        #31..34
        */
        //end;


        //Unsupported feature: Code Modification on "Back(PROCEDURE 2)".

        //procedure Back();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        BcDepartment := GcDepartment;
        for LiI := 1 to 160 do begin
          BzmInpClocDeptSplit[LiI] := GzmInpClocDeptSplit[LiI];
          BcmInpBezDeptSplit[LiI] := GcmInpBezDeptSplit[LiI];
          BcmInpDeptSplit[LiI] := GcmInpDeptSplit[LiI];
          BnmInpValDeptSplit[LiI] := GnmInpValDeptSplit[LiI];
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        BcDepartment := GcDepartment;
        for LiI := 1 to 400 do begin
          BzmInpClockDeptSplit[LiI] := GzmInpClockDeptSplit[LiI];
        #4..7
        */
        //end;


        //Unsupported feature: Code Modification on "PostProposal(PROCEDURE 5)".

        //procedure PostProposal();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrSetup2."TP/Dept.Entry/Order incl.Bre." then begin
          if (GnmInpValDeptSplit[PiPosition] > 0) and (GzmInpClocDeptSplit[PiPosition] <> 0T) and (PiPosition < 160) then begin
            LiTim := GuStdServices.TvTimeAbs(GzmInpClocDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition]) +
              Round((GnmInpValDeptSplit[PiPosition] * 60),1);
            LiBreak := 0;
            LzClock := GuStdServices.TvAbsTime(LiTim);
        #7..10
                 GvBreakObj1."Break Begin Clocking",GvBreakObj1."Break Begin Reference",
                 GvBreakObj1."Break End Clocking",GvBreakObj1."Break End Reference")) or
                 (GuStdServices.TvTimeInner(GvBreakObj1."Break Begin Clocking",GvBreakObj1."Break Begin Reference",
                 GzmInpClocDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) or
                 (GuStdServices.TvTimeInner(GvBreakObj1."Break End Clocking",GvBreakObj1."Break End Reference",
                 GzmInpClocDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) then begin
                LiBreak := LiBreak + GvBreakObj1."Break Minutes";
              end;
            end;
        #20..22
                 GvBreakObj2."Break Begin Clocking",GvBreakObj2."Break Begin Reference",
                 GvBreakObj2."Break End Clocking",GvBreakObj2."Break End Reference")) or
                 (GuStdServices.TvTimeInner(GvBreakObj2."Break Begin Clocking",GvBreakObj2."Break Begin Reference",
                 GzmInpClocDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) or
                 (GuStdServices.TvTimeInner(GvBreakObj2."Break End Clocking",GvBreakObj2."Break End Reference",
                 GzmInpClocDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) then begin
                LiBreak := LiBreak + GvBreakObj2."Break Minutes";
              end;
            end;
        #32..34
                 GvBreakObj3."Break Begin Clocking",GvBreakObj3."Break Begin Reference",
                 GvBreakObj3."Break End Clocking",GvBreakObj3."Break End Reference")) or
                 (GuStdServices.TvTimeInner(GvBreakObj3."Break Begin Clocking",GvBreakObj3."Break Begin Reference",
                 GzmInpClocDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) or
                 (GuStdServices.TvTimeInner(GvBreakObj3."Break End Clocking",GvBreakObj3."Break End Reference",
                 GzmInpClocDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) then begin
                LiBreak := LiBreak + GvBreakObj3."Break Minutes";
              end;
            end;
        #44..46
                 GvBreakObj4."Break Begin Clocking",GvBreakObj4."Break Begin Reference",
                 GvBreakObj4."Break End Clocking",GvBreakObj4."Break End Reference")) or
                 (GuStdServices.TvTimeInner(GvBreakObj4."Break Begin Clocking",GvBreakObj4."Break Begin Reference",
                 GzmInpClocDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) or
                 (GuStdServices.TvTimeInner(GvBreakObj4."Break End Clocking",GvBreakObj4."Break End Reference",
                 GzmInpClocDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) then begin
                LiBreak := LiBreak + GvBreakObj4."Break Minutes";
              end;
            end;
            LiTim := LiTim + LiBreak;
            GzmInpClocDeptSplit[PiPosition + 1] := GuStdServices.TvAbsTime(LiTim);
            GcmInpBezDeptSplit[PiPosition + 1] := GuStdServices.TvAbsRef(LiTim);
          end;
        end else begin
          if (GnmInpValDeptSplit[PiPosition] > 0) and (GzmInpClocDeptSplit[PiPosition] <> 0T) and (PiPosition < 160) then begin
            LiTim := GuStdServices.TvTimeAbs(GzmInpClocDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition]);
            LiTim := LiTim + Round((GnmInpValDeptSplit[PiPosition] * 60),1);
            GzmInpClocDeptSplit[PiPosition + 1] := GuStdServices.TvAbsTime(LiTim);
            GcmInpBezDeptSplit[PiPosition + 1] := GuStdServices.TvAbsRef(LiTim);
          end;
        end;
        VarRecCreate;
        Rec.SetRange(Rec."Integer 1",PiPosition);
        Rec.Find('-');
        Rec.Reset;
        Rec.SetCurrentKey(Rec."Integer 1");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GrSetup2."TP/Dept.Entry/Order incl.Bre." then begin
          if (GnmInpValDeptSplit[PiPosition] > 0) and (GzmInpClockDeptSplit[PiPosition] <> 0T) and (PiPosition < 400) then begin
            LiTim := GuStdServices.TvTimeAbs(GzmInpClockDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition]) +
        #4..13
                 GzmInpClockDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) or
                 (GuStdServices.TvTimeInner(GvBreakObj1."Break End Clocking",GvBreakObj1."Break End Reference",
                 GzmInpClockDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) then begin
        #17..25
                 GzmInpClockDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) or
                 (GuStdServices.TvTimeInner(GvBreakObj2."Break End Clocking",GvBreakObj2."Break End Reference",
                 GzmInpClockDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) then begin
        #29..37
                 GzmInpClockDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) or
                 (GuStdServices.TvTimeInner(GvBreakObj3."Break End Clocking",GvBreakObj3."Break End Reference",
                 GzmInpClockDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) then begin
        #41..49
                 GzmInpClockDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) or
                 (GuStdServices.TvTimeInner(GvBreakObj4."Break End Clocking",GvBreakObj4."Break End Reference",
                 GzmInpClockDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition],LzClock,LcRef)) then begin
        #53..56
            GzmInpClockDeptSplit[PiPosition + 1] := GuStdServices.TvAbsTime(LiTim);
        #58..60
          if (GnmInpValDeptSplit[PiPosition] > 0) and (GzmInpClockDeptSplit[PiPosition] <> 0T) and (PiPosition < 400) then begin
            LiTim := GuStdServices.TvTimeAbs(GzmInpClockDeptSplit[PiPosition],GcmInpBezDeptSplit[PiPosition]);
            LiTim := LiTim + Round((GnmInpValDeptSplit[PiPosition] * 60),1);
            GzmInpClockDeptSplit[PiPosition + 1] := GuStdServices.TvAbsTime(LiTim);
        #65..72
        */
        //end;


        //Unsupported feature: Code Modification on "VarRecCreate(PROCEDURE 6)".

        //procedure VarRecCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GcUserID := UpperCase(UserId);
        if GcUserID = '' then
          GcUserID := '4711';
        #4..7
        FilterGroup(0);
        DeleteAll;

        for LiI := 1 to 160 do begin
          Rec.Init;
          Rec."Code 1" := PadStr((GcUserID+'..................................................'),50)+Format(LiI);
          Rec.Insert;
          Rec."Code 3" := GcUserID;
          Rec."Integer 1" := LiI;
          Rec."Clocking 1" := GzmInpClocDeptSplit[LiI];
          Rec."Reference 1" := GcmInpBezDeptSplit[LiI];
          Rec."TP.Departments Code" := GcmInpDeptSplit[LiI];
          Rec."Decimal 1" := GnmInpValDeptSplit[LiI];
          Rec.Modify;
        end;
        Rec.SetCurrentKey(Rec."Integer 1");
        Rec.Find('-');
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
        for LiI := 1 to 400 do begin
        #12..16
          Rec."Clocking 1" := GzmInpClockDeptSplit[LiI];
        #18..24
        */
        //end;


        //Unsupported feature: Code Modification on "VarRecUpdate(PROCEDURE 8)".

        //procedure VarRecUpdate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Rec.Reset;
        Rec.SetRange(Rec."Integer 1",PiPosition);
        if Rec.Find('-') then begin
          Rec."Clocking 1" := GzmInpClocDeptSplit[PiPosition];
          Rec."Reference 1" := GcmInpBezDeptSplit[PiPosition];
          Rec."TP.Departments Code" := GcmInpDeptSplit[PiPosition];
          Rec."Decimal 1" := GnmInpValDeptSplit[PiPosition];
          Rec.Modify;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
          Rec."Clocking 1" := GzmInpClockDeptSplit[PiPosition];
        #5..9
        */
        //end;


        //Unsupported feature: Code Modification on "LineUpdate(PROCEDURE 7)".

        //procedure LineUpdate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GzmInpClocDeptSplit[PiPosition] := Rec."Clocking 1";
        GcmInpBezDeptSplit[PiPosition] := Rec."Reference 1";
        GcmInpDeptSplit[PiPosition] := Rec."TP.Departments Code";
        GnmInpValDeptSplit[PiPosition] := Rec."Decimal 1";
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GzmInpClockDeptSplit[PiPosition] := Rec."Clocking 1";
        #2..4
        */
        //end;

        //Unsupported feature: Property Modification (Name) on "Def(PROCEDURE 1).PzmInpClocDeptSplit(Parameter 1113500001)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PzmInpClocDeptSplit(Parameter 1113500001)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmInpBezDeptSplit(Parameter 1113500002)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmInpDeptSplit(Parameter 1113500003)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PnmInpValDeptSplit(Parameter 1113500004)".


        //Unsupported feature: Property Modification (Name) on "Def(PROCEDURE 1).PzmClocOrig(Parameter 1113500005)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PzmClocOrig(Parameter 1113500005)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmBezOrig(Parameter 1113500006)".


        //Unsupported feature: Property Modification (Name) on "Def(PROCEDURE 1).PzmClocAct(Parameter 1113500007)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PzmClocAct(Parameter 1113500007)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmBezAct(Parameter 1113500008)".


        //Unsupported feature: Property Modification (Name) on "Back(PROCEDURE 2).BzmInpClocDeptSplit(Parameter 1113500001)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BzmInpClocDeptSplit(Parameter 1113500001)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmInpBezDeptSplit(Parameter 1113500002)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmInpDeptSplit(Parameter 1113500003)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BnmInpValDeptSplit(Parameter 1113500004)".

}

