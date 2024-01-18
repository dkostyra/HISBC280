pageextension 50599 HISpageextension50599 extends "Create TC Appl. List/T"
{

    //Unsupported feature: Property Modification (ModifyAllowed) on ""Create TC Appl. List/T"(Page 5056828)".

    layout
    {
        modify("Status Appl. Management")
        {
            ApplicationArea = All;
        }
        modify("Employee No.")
        {
            ApplicationArea = All;
        }
        modify(Name)
        {
            ApplicationArea = All;
        }
        modify("From Date")
        {
            ApplicationArea = All;
        }
        modify("Clocking Type")
        {
            ApplicationArea = All;
        }
        modify("Clocking Function")
        {
            ApplicationArea = All;
        }
        modify("Old Clocking")
        {
            ApplicationArea = All;
        }
        modify("Old Clocking Ref.")
        {
            ApplicationArea = All;
        }
        modify("New Clocking")
        {
            ApplicationArea = All;
        }
        modify("New Clocking Ref.")
        {
            ApplicationArea = All;
        }
        modify(Comment)
        {
            ApplicationArea = All;
        }
        modify("Entry Date")
        {
            ApplicationArea = All;
        }
        modify("Entry Time")
        {
            ApplicationArea = All;
        }
        modify("Created by User No.")
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action1113500022>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(Details)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500005>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Open Applications")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Approved Applications")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500019>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("Canceled Applications")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }

        //Unsupported feature: Code Modification on ""<Action1113500022>"(Action 1000000002).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        for LiI := 1 to 10 do begin
          for LiJ := 1 to 160 do begin
            LzmClocOrig[LiI,LiJ] := 0T;
            LcmBezOrig[LiI,LiJ] := '';
            LcmClocInp[LiI,LiJ] := '';
            LzmClocOrigOld[LiI,LiJ] := 0T;
            LcmBezOrigOld[LiI,LiJ] := '';
            LcmClocInpOld[LiI,LiJ] := '';
            LcmOrderOld[LiI,LiJ] := '';
            LcmTaskOld[LiI,LiJ] := '';
            LcmDim1Old[LiI,LiJ] := '';
        #12..20
        if GfTCApplMake.RunModal <> ACTION::LookupOK then begin
          exit;
        end;
        GfTCApplMake.Back(LdDate,LzmClocOrig,LcmBezOrig,LcmClocInp,
                          LzmClocOrigOld,LcmBezOrigOld,LcmClocInpOld,
                          LtComment,LcSuperiorNo1,LcSuperiorNo2);
        GfTCApplMake.Back1(LcmOrder,LcmTask,LcmDim1,LcmDim2,LcmDim3,LcmDim4,
                           LcmOrderOld,LcmTaskOld,LcmDim1Old,LcmDim2Old,LcmDim3Old,LcmDim4Old);

        for LiI := 1 to 10 do begin
          if (LiI = 1) or (LiI = 2) or (LiI = 3) or (LiI = 5) or (LiI = 8) or (LiI = 9) then begin
            for LiJ := 1 to 160 do begin
              if (LzmClocOrig[LiI,LiJ] <> 0T) and (LzmClocOrigOld[LiI,LiJ] <> 0T) then begin
                if (GuStdServices.TvTimeDiff(LzmClocOrig[LiI,LiJ],LcmBezOrig[LiI,LiJ],
                    LzmClocOrigOld[LiI,LiJ],LcmBezOrigOld[LiI,LiJ]) <> 0) or
                   (LcmClocInp[LiI,LiJ] <> LcmClocInpOld[LiI,LiJ]) or
                   (LcmOrder[LiI,LiJ] <> LcmOrderOld[LiI,LiJ]) or
                   (LcmTask[LiI,LiJ] <> LcmTaskOld[LiI,LiJ]) or
                   (LcmDim1[LiI,LiJ] <> LcmDim1Old[LiI,LiJ]) or
        #40..49
                    LiProcsNr := 1;
                    GrATAppl1.Reset;
                    GrATAppl1.SetCurrentKey(GrATAppl1."Process No.");
                    if GrATAppl1.Find('+') then begin
                      LiProcsNr := GrATAppl1."Process No." + 1;
                    end;

                    LiFzLineNo := 10000;
                    GrATAppl1.Reset;
                    GrATAppl1.SetRange(GrATAppl1."Employee No.",GrATAppl."Employee No.");
                    GrATAppl1.SetRange(GrATAppl1."From Date",GrATAppl."From Date");
                    GrATAppl1.SetRange(GrATAppl1."To Date",GrATAppl."To Date");
                    if GrATAppl1.Find('+') then begin
                      LiFzLineNo := GrATAppl1."Line No." + 10000;
                    end;

                    GrATAppl."Process No." := LiProcsNr;
                    GrATAppl."Line No." := LiFzLineNo;
                    GrATAppl."Division No." := GrEmployee."Division No.";
                    GrATAppl."Status Appl. Management" := GrATAppl."Status Appl. Management"::Open;
                    GrATAppl."Old Clocking" := LzmClocOrigOld[LiI,LiJ];
                    GrATAppl."Old Clocking Ref." := LcmBezOrigOld[LiI,LiJ];
                    GrATAppl."Old Input" := LcmClocInpOld[LiI,LiJ];
                    GrATAppl."New Clocking" := LzmClocOrig[LiI,LiJ];
                    GrATAppl."New Clocking Ref." := LcmBezOrig[LiI,LiJ];
                    GrATAppl."New Input" := LcmClocInp[LiI,LiJ];
                    GrATAppl."Old Order No." := LcmOrderOld[LiI,LiJ];
                    GrATAppl."Old Task No." := LcmTaskOld[LiI,LiJ];
                    GrATAppl."Old Dim.1" := LcmDim1Old[LiI,LiJ];
        #79..105
                    GrATAppl.Insert(true);
                  end else begin
                    if LiI < 9 then begin
                      GuSoftTermServices.AntragSpeichernZK("Employee No.",LiI,LdDate,LzmClocOrigOld[LiI,LiJ],
                        LcmBezOrigOld[LiI,LiJ],LcmClocInpOld[LiI,LiJ],LzmClocOrig[LiI,LiJ],LcmBezOrig[LiI,LiJ],
                        LcmClocInp[LiI,LiJ],2,Comment,UpperCase(UserId),GbError,GtError);
                    end else begin
                      LiLineNumber := 1;
                      GrTransfer.Reset;
                      GrTransfer.SetRange(GrTransfer."Employee No.","Employee No.");
                      if GrTransfer.Find('+') then begin
                        LiLineNumber := GrTransfer."Line No." + 1;
                      end;

        #120..126
                      GrTransfer."User No. of Last Change" := "Employee No.";
                      GrTransfer."M/Clocking Type" := LiI;
                      GrTransfer."Current Date" := LdDate;
                      GrTransfer."M/Old Clocking" := LzmClocOrigOld[LiI,LiJ];
                      GrTransfer."M/Old Clocking Ref." := LcmBezOrigOld[LiI,LiJ];
                      GrTransfer."M/Old Input" := LcmClocInpOld[LiI,LiJ];
                      GrTransfer."M/Old Order No." := LcmOrderOld[LiI,LiJ];
                      GrTransfer."M/Old Task No." := LcmTaskOld[LiI,LiJ];
                      GrTransfer."M/Old Dim.1" := LcmDim1Old[LiI,LiJ];
                      GrTransfer."M/Old Dim.2" := LcmDim2Old[LiI,LiJ];
                      GrTransfer."M/Old Dim.3" := LcmDim3Old[LiI,LiJ];
                      GrTransfer."M/Old Dim.4" := LcmDim4Old[LiI,LiJ];
                      GrTransfer."M/New Clocking" := LzmClocOrig[LiI,LiJ];
                      GrTransfer."M/New Clocking Ref." := LcmBezOrig[LiI,LiJ];
                      GrTransfer."M/New Input" := LcmClocInp[LiI,LiJ];
                      GrTransfer."M/New Order No." := LcmOrder[LiI,LiJ];
                      GrTransfer."M/New Task No." := LcmTask[LiI,LiJ];
                      GrTransfer."M/New Dim.1" := LcmDim1[LiI,LiJ];
        #145..159
                  end;
                end;
              end else begin
                if (LzmClocOrig[LiI,LiJ] <> 0T) then begin
                  if GoLicenseType = GoLicenseType::"Full User" then begin
                    GrATAppl.Reset;
                    GrATAppl.Init;
        #167..170
                    LiProcsNr := 1;
                    GrATAppl1.Reset;
                    GrATAppl1.SetCurrentKey(GrATAppl1."Process No.");
                    if GrATAppl1.Find('+') then begin
                      LiProcsNr := GrATAppl1."Process No." + 1;
                    end;

                    LiFzLineNo := 10000;
                    GrATAppl1.Reset;
                    GrATAppl1.SetRange(GrATAppl1."Employee No.",GrATAppl."Employee No.");
                    GrATAppl1.SetRange(GrATAppl1."From Date",GrATAppl."From Date");
                    GrATAppl1.SetRange(GrATAppl1."To Date",GrATAppl."To Date");
                    if GrATAppl1.Find('+') then begin
                      LiFzLineNo := GrATAppl1."Line No." + 10000;
                    end;

                    GrATAppl."Process No." := LiProcsNr;
                    GrATAppl."Line No." := LiFzLineNo;
                    GrATAppl."Division No." := GrEmployee."Division No.";
                    GrATAppl."Status Appl. Management" := GrATAppl."Status Appl. Management"::Open;
                    GrATAppl."New Clocking" := LzmClocOrig[LiI,LiJ];
                    GrATAppl."New Clocking Ref." := LcmBezOrig[LiI,LiJ];
                    GrATAppl."New Input" := LcmClocInp[LiI,LiJ];
                    GrATAppl."New Order No." := LcmOrder[LiI,LiJ];
                    GrATAppl."New Task No." := LcmTask[LiI,LiJ];
                    GrATAppl."New Dim.1" := LcmDim1[LiI,LiJ];
        #197..217
                    GrATAppl.Insert(true);
                  end else begin
                    if LiI < 8 then begin
                      GuSoftTermServices.AntragSpeichernZK("Employee No.",LiI,LdDate,0T,'','',
                        LzmClocOrig[LiI,LiJ],LcmBezOrig[LiI,LiJ],LcmClocInp[LiI,LiJ],1,Comment,UpperCase(UserId),GbError,GtError);
                    end else begin
                      LiLineNumber := 1;
                      GrTransfer.Reset;
                      GrTransfer.SetRange(GrTransfer."Employee No.","Employee No.");
                      if GrTransfer.Find('+') then begin
                        LiLineNumber := GrTransfer."Line No." + 1;
                      end;

        #231..237
                      GrTransfer."User No. of Last Change" := "Employee No.";
                      GrTransfer."M/Clocking Type" := LiI;
                      GrTransfer."Current Date" := LdDate;
                      GrTransfer."M/New Clocking" := LzmClocOrig[LiI,LiJ];
                      GrTransfer."M/New Clocking Ref." := LcmBezOrig[LiI,LiJ];
                      GrTransfer."M/New Input" := LcmClocInp[LiI,LiJ];
                      GrTransfer."M/New Order No." := LcmOrder[LiI,LiJ];
                      GrTransfer."M/New Task No." := LcmTask[LiI,LiJ];
                      GrTransfer."M/New Dim.1" := LcmDim1[LiI,LiJ];
        #247..260
                    end;
                  end;
                end else begin
                  if (LzmClocOrigOld[LiI,LiJ] <> 0T) then begin
                    if GoLicenseType = GoLicenseType::"Full User" then begin
                      GrATAppl.Reset;
                      GrATAppl.Init;
        #268..271
                      LiProcsNr := 1;
                      GrATAppl1.Reset;
                      GrATAppl1.SetCurrentKey(GrATAppl1."Process No.");
                      if GrATAppl1.Find('+') then begin
                        LiProcsNr := GrATAppl1."Process No." + 1;
                      end;

                      LiFzLineNo := 10000;
                      GrATAppl1.Reset;
                      GrATAppl1.SetRange(GrATAppl1."Employee No.",GrATAppl."Employee No.");
                      GrATAppl1.SetRange(GrATAppl1."From Date",GrATAppl."From Date");
                      GrATAppl1.SetRange(GrATAppl1."To Date",GrATAppl."To Date");
                      if GrATAppl1.Find('+') then begin
                        LiFzLineNo := GrATAppl1."Line No." + 10000;
                      end;

                      GrATAppl."Process No." := LiProcsNr;
                      GrATAppl."Line No." := LiFzLineNo;
                      GrATAppl."Division No." := GrEmployee."Division No.";
                      GrATAppl."Status Appl. Management" := GrATAppl."Status Appl. Management"::Open;
                      GrATAppl."Old Clocking" := LzmClocOrigOld[LiI,LiJ];
                      GrATAppl."Old Clocking Ref." := LcmBezOrigOld[LiI,LiJ];
                      GrATAppl."Old Input" := LcmClocInpOld[LiI,LiJ];
                      GrATAppl."Old Order No." := LcmOrderOld[LiI,LiJ];
                      GrATAppl."Old Task No." := LcmTaskOld[LiI,LiJ];
                      GrATAppl."Old Dim.1" := LcmDim1Old[LiI,LiJ];
        #298..318
                      GrATAppl.Insert(true);
                    end else begin
                      if LiI < 8 then begin
                        GuSoftTermServices.AntragSpeichernZK("Employee No.",LiI,LdDate,LzmClocOrigOld[LiI,LiJ],
                          LcmBezOrigOld[LiI,LiJ],LcmClocInpOld[LiI,LiJ],0T,'','',3,Comment,UpperCase(UserId),GbError,GtError);
                      end else begin
                        LiLineNumber := 1;
                        GrTransfer.Reset;
                        GrTransfer.SetRange(GrTransfer."Employee No.","Employee No.");
                        if GrTransfer.Find('+') then begin
                          LiLineNumber := GrTransfer."Line No." + 1;
                        end;

        #332..338
                        GrTransfer."User No. of Last Change" := "Employee No.";
                        GrTransfer."M/Clocking Type" := LiI;
                        GrTransfer."Current Date" := LdDate;
                        GrTransfer."M/Old Clocking" := LzmClocOrigOld[LiI,LiJ];
                        GrTransfer."M/Old Clocking Ref." := LcmBezOrigOld[LiI,LiJ];
                        GrTransfer."M/Old Input" := LcmClocInpOld[LiI,LiJ];
                        GrTransfer."M/Old Order No." := LcmOrderOld[LiI,LiJ];
                        GrTransfer."M/Old Task No." := LcmTaskOld[LiI,LiJ];
                        GrTransfer."M/Old Dim.1" := LcmDim1Old[LiI,LiJ];
        #348..398
        end;

        SetRange("Status Appl. Management",1);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        for LiI := 1 to 10 do begin
          for LiJ := 1 to 400 do begin
            LzmClockOrig[LiI,LiJ] := 0T;
            LcmBezOrig[LiI,LiJ] := '';
            LcmClockInp[LiI,LiJ] := '';
            LzmClockOrigOld[LiI,LiJ] := 0T;
            LcmBezOrigOld[LiI,LiJ] := '';
            LcmClockInpOld[LiI,LiJ] := '';
        #9..23
        GfTCApplMake.Back(LdDate,LzmClockOrig,LcmBezOrig,LcmClockInp,
                          LzmClockOrigOld,LcmBezOrigOld,LcmClockInpOld,
        #26..31
            for LiJ := 1 to 400 do begin
              if (LzmClockOrig[LiI,LiJ] <> 0T) and (LzmClockOrigOld[LiI,LiJ] <> 0T) then begin
                if (GuStdServices.TvTimeDiff(LzmClockOrig[LiI,LiJ],LcmBezOrig[LiI,LiJ],
                    LzmClockOrigOld[LiI,LiJ],LcmBezOrigOld[LiI,LiJ]) <> 0) or
                   (LcmClockInp[LiI,LiJ] <> LcmClockInpOld[LiI,LiJ]) or
        #37..52
                    if GrATAppl1.FindLast then begin
        #54..61
                    if GrATAppl1.FindLast then begin
        #63..69
                    GrATAppl."Old Clocking" := LzmClockOrigOld[LiI,LiJ];
                    GrATAppl."Old Clocking Ref." := LcmBezOrigOld[LiI,LiJ];
                    GrATAppl."Old Input" := LcmClockInpOld[LiI,LiJ];
                    GrATAppl."New Clocking" := LzmClockOrig[LiI,LiJ];
                    GrATAppl."New Clocking Ref." := LcmBezOrig[LiI,LiJ];
                    GrATAppl."New Input" := LcmClockInp[LiI,LiJ];
        #76..108
                      GuSoftTermServices.TCApplicationSave("Employee No.",LiI,LdDate,LzmClockOrigOld[LiI,LiJ],
                        LcmBezOrigOld[LiI,LiJ],LcmClockInpOld[LiI,LiJ],LzmClockOrig[LiI,LiJ],LcmBezOrig[LiI,LiJ],
                        LcmClockInp[LiI,LiJ],2,Comment,UpperCase(UserId),GbError,GtError);
        #112..115
                      if GrTransfer.FindLast then begin
        #117..129
                      GrTransfer."M/Old Clocking" := LzmClockOrigOld[LiI,LiJ];
                      GrTransfer."M/Old Clocking Ref." := LcmBezOrigOld[LiI,LiJ];
                      GrTransfer."M/Old Input" := LcmClockInpOld[LiI,LiJ];
        #133..138
                      GrTransfer."M/New Clocking" := LzmClockOrig[LiI,LiJ];
                      GrTransfer."M/New Clocking Ref." := LcmBezOrig[LiI,LiJ];
                      GrTransfer."M/New Input" := LcmClockInp[LiI,LiJ];
        #142..162
                if (LzmClockOrig[LiI,LiJ] <> 0T) then begin
        #164..173
                    if GrATAppl1.FindLast then begin
        #175..182
                    if GrATAppl1.FindLast then begin
        #184..190
                    GrATAppl."New Clocking" := LzmClockOrig[LiI,LiJ];
                    GrATAppl."New Clocking Ref." := LcmBezOrig[LiI,LiJ];
                    GrATAppl."New Input" := LcmClockInp[LiI,LiJ];
        #194..220
                      GuSoftTermServices.TCApplicationSave("Employee No.",LiI,LdDate,0T,'','',
                        LzmClockOrig[LiI,LiJ],LcmBezOrig[LiI,LiJ],LcmClockInp[LiI,LiJ],1,Comment,UpperCase(UserId),GbError,GtError);
        #223..226
                      if GrTransfer.FindLast then begin
        #228..240
                      GrTransfer."M/New Clocking" := LzmClockOrig[LiI,LiJ];
                      GrTransfer."M/New Clocking Ref." := LcmBezOrig[LiI,LiJ];
                      GrTransfer."M/New Input" := LcmClockInp[LiI,LiJ];
        #244..263
                  if (LzmClockOrigOld[LiI,LiJ] <> 0T) then begin
        #265..274
                      if GrATAppl1.FindLast then begin
        #276..283
                      if GrATAppl1.FindLast then begin
        #285..291
                      GrATAppl."Old Clocking" := LzmClockOrigOld[LiI,LiJ];
                      GrATAppl."Old Clocking Ref." := LcmBezOrigOld[LiI,LiJ];
                      GrATAppl."Old Input" := LcmClockInpOld[LiI,LiJ];
        #295..321
                        GuSoftTermServices.TCApplicationSave("Employee No.",LiI,LdDate,LzmClockOrigOld[LiI,LiJ],
                          LcmBezOrigOld[LiI,LiJ],LcmClockInpOld[LiI,LiJ],0T,'','',3,Comment,UpperCase(UserId),GbError,GtError);
        #324..327
                        if GrTransfer.FindLast then begin
        #329..341
                        GrTransfer."M/Old Clocking" := LzmClockOrigOld[LiI,LiJ];
                        GrTransfer."M/Old Clocking Ref." := LcmBezOrigOld[LiI,LiJ];
                        GrTransfer."M/Old Input" := LcmClockInpOld[LiI,LiJ];
        #345..401
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action1113500005>"(Action 1113500005).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Confirm(TgText001,false) then begin
          if "Status Appl. Management" = "Status Appl. Management"::Open then begin
            "Status Appl. Management" := "Status Appl. Management"::Cancelled;
        #4..17
                until GrEmplFieldLine.Next = 0;
              end;
            end else begin
              GuSoftTermServices.AntragStornierenZK("Employee No.","Process No.",UpperCase(UserId),GbError,GtError);

              if GtError <> '' then begin
                if GbError then begin
        #25..35
            Message(TgText002);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..20
              GuSoftTermServices.TCApplicationCancel("Employee No.","Process No.",UpperCase(UserId),GbError,GtError);
        #22..38
        */
        //end;
    }


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmBezOrig(Variable 1000000002)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmOrder(Variable 1000000026)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmTask(Variable 1000000025)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmDim1(Variable 1000000024)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmDim2(Variable 1000000023)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmDim3(Variable 1000000022)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmDim4(Variable 1000000021)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmBezOrigOld(Variable 1000000007)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmOrderOld(Variable 1000000020)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmTaskOld(Variable 1000000019)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmDim1Old(Variable 1000000018)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmDim2Old(Variable 1000000017)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmDim3Old(Variable 1000000016)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on ""<Action1113500022>"(Action 1000000002).OnAction.LcmDim4Old(Variable 1000000015)".

    //var
    //>>>> ORIGINAL VALUE:
    //"<Action1113500022>" : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //"<Action1113500022>" : 20,400;
    //Variable type has not been exported.

    var
        LzmClockOrig: array[20, 400] of Time;

    var
        LcmClockInp: array[20, 400] of Code[120];

    var
        LzmClockOrigOld: array[20, 400] of Time;

    var
        LcmClockInpOld: array[20, 400] of Code[120];


        //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1000000007)".

        //var
        //>>>> ORIGINAL VALUE:
        //GrUserLine : "User Line/T";
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //GrUserLine : "User Line Vol.1/T";
        //Variable type has not been exported.


        //Unsupported feature: Property Modification (Id) on "GfTCApplMake(Variable 1113500004)".

        //var
        //>>>> ORIGINAL VALUE:
        //GfTCApplMake : 1113500004;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //GfTCApplMake : 1000000015;
        //Variable type has not been exported.


        //Unsupported feature: Property Modification (Id) on "GfTCApplApprove(Variable 1000000002)".

        //var
        //>>>> ORIGINAL VALUE:
        //GfTCApplApprove : 1000000002;
        //Variable type has not been exported.
        //>>>> MODIFIED VALUE:
        //GfTCApplApprove : 1000000014;
        //Variable type has not been exported.

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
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
        GrSetup.Get('1');
        GrSetup2.Get('1');

        #4..44
        if not Find('-') then begin
          SetRange("Status Appl. Management",5);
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

        #1..47
        */
        //end;
}

