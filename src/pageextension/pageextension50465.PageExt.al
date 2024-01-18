pageextension 50465 HISpageextension50465 extends "TP.Clockings List/T"
{
    layout
    {
        modify(GzTarBegCloc)
        {
            ApplicationArea = All;
        }
        modify(GcTarBegBez)
        {
            ApplicationArea = All;
        }
        modify(GzTarEndCloc)
        {
            ApplicationArea = All;
        }
        modify(GcTarEndBez)
        {
            ApplicationArea = All;
        }
        modify("GzmBreTarBegCloc[1]")
        {
            ApplicationArea = All;
        }
        modify("GcmBreTarBegBez[1]")
        {
            ApplicationArea = All;
        }
        modify("GzmBreTarEndCloc[1]")
        {
            ApplicationArea = All;
        }
        modify("GcmBreTarEndBez[1]")
        {
            ApplicationArea = All;
        }
        modify("GzmBreTarBegCloc[2]")
        {
            ApplicationArea = All;
        }
        modify("GcmBreTarBegBez[2]")
        {
            ApplicationArea = All;
        }
        modify("GzmBreTarEndCloc[2]")
        {
            ApplicationArea = All;
        }
        modify("GcmBreTarEndBez[2]")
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
        modify("Clocking 2")
        {
            ApplicationArea = All;
        }
        modify("Reference 2")
        {
            ApplicationArea = All;
        }
        modify("Clocking 3")
        {
            ApplicationArea = All;
        }
        modify("Reference 3")
        {
            ApplicationArea = All;
        }
        modify("Clocking 4")
        {
            ApplicationArea = All;
        }
        modify("Reference 4")
        {
            ApplicationArea = All;
        }
        modify("Clocking 5")
        {
            ApplicationArea = All;
        }
        modify("Reference 5")
        {
            ApplicationArea = All;
        }
        modify("TP.Time Account")
        {
            ApplicationArea = All;
        }
        modify("Shorttext 1")
        {
            ApplicationArea = All;
        }
        addfirst(General)
        {
            field("<GbOverRoundRelease>"; GbOverRoundRelease)
            {
                ApplicationArea = All;
                Caption = 'Overtime and Rounding release';
            }
        }
    }
    actions
    {
        modify("<Action63>")
        {
            ApplicationArea = All;
        }


        //Unsupported feature: Code Modification on ""<Action63>"(Action 63).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Confirm(TgText002,false) then begin
          for LiI := 1 to 10 do begin
            for LiJ := 1 to 160 do begin
              GzmClocOrig[LiI,LiJ] := 0T;
              GcmBezOrig[LiI,LiJ] := '';
              GcmClocInp[LiI,LiJ] := '';
            end;
          end;
          VarRecCreate;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Confirm(TgText002,false) then begin
          for LiI := 1 to 10 do begin
            for LiJ := 1 to 400 do begin
              GzmClockOrig[LiI,LiJ] := 0T;
              GcmBezOrig[LiI,LiJ] := '';
              GcmClockInp[LiI,LiJ] := '';
        #7..10
        */
        //end;
    }


    //Unsupported feature: Property Modification (Dimensions) on "GcmBezOrig(Variable 1113500013)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmBezOrig : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmBezOrig : 20,400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmBezOrigOld(Variable 1113500010)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmBezOrigOld : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmBezOrigOld : 20,400;
    //Variable type has not been exported.

    var
        GzmClockOrig: array[20, 400] of Time;

    var
        GcmClockInp: array[20, 400] of Code[120];
        GzmClockOrigOld: array[20, 400] of Time;

    var
        GcmClockInpOld: array[20, 400] of Code[120];
        GbOverRoundRelease: Boolean;


        //Unsupported feature: Code Modification on "OnQueryClosePage".

        //trigger OnQueryClosePage(CloseAction: Action): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if CloseAction in [ACTION::OK,ACTION::LookupOK] then
          OKOnPush;
        if GbOK then begin
          exit(true);
        end;
        if GrSetup."TP/Save Query" then begin
          LbFlag := false;
          for LiI := 1 to 20 do begin
            for LiJ := 1 to 160 do begin
              if GzmClocOrig[LiI,LiJ] <> GzmClocOrigOld[LiI,LiJ] then begin
                LbFlag := true;
              end;
              if GcmBezOrig[LiI,LiJ] <> GcmBezOrigOld[LiI,LiJ] then begin
                LbFlag := true;
              end;
              if GcmClocInp[LiI,LiJ] <> GcmClocInpOld[LiI,LiJ] then begin
                LbFlag := true;
              end;
            end;
        #20..24
          end;
        end;
        exit(true);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
            for LiJ := 1 to 400 do begin
              if GzmClockOrig[LiI,LiJ] <> GzmClockOrigOld[LiI,LiJ] then begin
        #11..15
              if GcmClockInp[LiI,LiJ] <> GcmClockInpOld[LiI,LiJ] then begin
        #17..27
        */
        //end;

        //Unsupported feature: Parameter Insertion (Parameter: PbOverRoundRelease) (ParameterCollection) on "Def(PROCEDURE 1)".



        //Unsupported feature: Code Modification on "Def(PROCEDURE 1)".

        //procedure Def();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        for LiI := 1 to 10 do begin
          for LiJ := 1 to 160 do begin
            GzmClocOrig[LiI,LiJ] := PzmClocOrig[LiI,LiJ];
            GcmBezOrig[LiI,LiJ] := PcmBezOrig[LiI,LiJ];
            GcmClocInp[LiI,LiJ] := PcmClocInp[LiI,LiJ];
            GzmClocOrigOld[LiI,LiJ] := PzmClocOrig[LiI,LiJ];
            GcmBezOrigOld[LiI,LiJ] := PcmBezOrig[LiI,LiJ];
            GcmClocInpOld[LiI,LiJ] := PcmClocInp[LiI,LiJ];
          end;
        end;
        GzTarBegCloc := PzTarBegCloc;
        GcTarBegBez := PcTarBegBez;
        GzTarEndCloc := PzTarEndCloc;
        GcTarEndBez := PcTarEndBez;
        GzmBreTarBegCloc[1] := PzmBreTarBegCloc[1];
        GcmBreTarBegBez[1] := PcmBreTarBegBez[1];
        GzmBreTarEndCloc[1] := PzmBreTarEndCloc[1];
        GcmBreTarEndBez[1] := PcmBreTarEndBez[1];
        GzmBreTarBegCloc[2] := PzmBreTarBegCloc[2];
        GcmBreTarBegBez[2] := PcmBreTarBegBez[2];
        GzmBreTarEndCloc[2] := PzmBreTarEndCloc[2];
        GcmBreTarEndBez[2] := PcmBreTarEndBez[2];
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        for LiI := 1 to 10 do begin
          for LiJ := 1 to 400 do begin
            GzmClockOrig[LiI,LiJ] := PzmClockOrig[LiI,LiJ];
            GcmBezOrig[LiI,LiJ] := PcmBezOrig[LiI,LiJ];
            GcmClockInp[LiI,LiJ] := PcmClockInp[LiI,LiJ];
            GzmClockOrigOld[LiI,LiJ] := PzmClockOrig[LiI,LiJ];
            GcmBezOrigOld[LiI,LiJ] := PcmBezOrig[LiI,LiJ];
            GcmClockInpOld[LiI,LiJ] := PcmClockInp[LiI,LiJ];
          end;
        end;
        GbOverRoundRelease := PbOverRoundRelease;
        #11..22
        */
        //end;

        //Unsupported feature: Parameter Insertion (Parameter: BbOverRoundRelease) (ParameterCollection) on "Back(PROCEDURE 2)".



        //Unsupported feature: Code Modification on "Back(PROCEDURE 2)".

        //procedure Back();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        for LiI := 1 to 10 do begin
          for LiJ := 1 to 160 do begin
            BzmClocOrig[LiI,LiJ] := GzmClocOrig[LiI,LiJ];
            BcmBezOrig[LiI,LiJ] := GcmBezOrig[LiI,LiJ];
            BcmClockInp[LiI,LiJ] := GcmClocInp[LiI,LiJ];
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        for LiI := 1 to 10 do begin
          for LiJ := 1 to 400 do begin
            BzmClockOrig[LiI,LiJ] := GzmClockOrig[LiI,LiJ];
            BcmBezOrig[LiI,LiJ] := GcmBezOrig[LiI,LiJ];
            BcmClockInp[LiI,LiJ] := GcmClockInp[LiI,LiJ];
          end;
        end;
        BbOverRoundRelease := GbOverRoundRelease;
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

        Rec.Reset;
        Rec.FilterGroup(2);
        Rec.SetRange(Rec."Code 3",GcUserID);
        DeleteAll;
        FilterGroup(0);

        for LiI := 1 to 160 do begin
          Rec.Init;
          Rec."Code 1" := PadStr((GcUserID+'..................................................'),50)+Format(LiI);
          Rec.Insert;
          Rec."Code 3" := GcUserID;
          Rec."Integer 1" := LiI;
          Rec."Clocking 1" := GzmClocOrig[1,LiI];
          Rec."Reference 1" := GcmBezOrig[1,LiI];
          Rec."Clocking 2" := GzmClocOrig[2,LiI];
          Rec."Reference 2" := GcmBezOrig[2,LiI];
          Rec."Clocking 3" := GzmClocOrig[3,LiI];
          Rec."Reference 3" := GcmBezOrig[3,LiI];
          Rec."Clocking 4" := GzmClocOrig[5,LiI];
          Rec."Reference 4" := GcmBezOrig[5,LiI];
          Rec."Clocking 5" := GzmClocOrig[8,LiI];
          Rec."Reference 5" := GcmBezOrig[8,LiI];
          Rec."TP.Time Account" := PadStr(GcmClocInp[8,LiI],10);
          if GrTimeAcc.Get(Rec."TP.Time Account") then begin
            Rec."Shorttext 1" := GrTimeAcc."Description 2";
          end;
          Rec.Modify;
        end;
        Rec.Reset;
        Rec.FilterGroup(2);
        Rec.SetCurrentKey(Rec."Integer 1");
        Rec.SetRange(Rec."Code 3",GcUserID);
        Rec.Find('-');
        Rec.FilterGroup(0);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
        for LiI := 1 to 400 do begin
        #12..16
          Rec."Clocking 1" := GzmClockOrig[1,LiI];
          Rec."Reference 1" := GcmBezOrig[1,LiI];
          Rec."Clocking 2" := GzmClockOrig[2,LiI];
          Rec."Reference 2" := GcmBezOrig[2,LiI];
          Rec."Clocking 3" := GzmClockOrig[3,LiI];
          Rec."Reference 3" := GcmBezOrig[3,LiI];
          Rec."Clocking 4" := GzmClockOrig[5,LiI];
          Rec."Reference 4" := GcmBezOrig[5,LiI];
          Rec."Clocking 5" := GzmClockOrig[8,LiI];
          Rec."Reference 5" := GcmBezOrig[8,LiI];
          Rec."TP.Time Account" := PadStr(GcmClockInp[8,LiI],10);
        #28..38
        */
        //end;


        //Unsupported feature: Code Modification on "LineUpdate(PROCEDURE 7)".

        //procedure LineUpdate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GzmClocOrig[1,PiPosition] := Rec."Clocking 1";
        GcmBezOrig[1,PiPosition] := Rec."Reference 1";
        GzmClocOrig[2,PiPosition] := Rec."Clocking 2";
        GcmBezOrig[2,PiPosition] := Rec."Reference 2";
        GzmClocOrig[3,PiPosition] := Rec."Clocking 3";
        GcmBezOrig[3,PiPosition] := Rec."Reference 3";
        GzmClocOrig[5,PiPosition] := Rec."Clocking 4";
        GcmBezOrig[5,PiPosition] := Rec."Reference 4";
        GzmClocOrig[8,PiPosition] := Rec."Clocking 5";
        GcmBezOrig[8,PiPosition] := Rec."Reference 5";
        GcmClocInp[8,PiPosition] := Rec."TP.Time Account";
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GzmClockOrig[1,PiPosition] := Rec."Clocking 1";
        GcmBezOrig[1,PiPosition] := Rec."Reference 1";
        GzmClockOrig[2,PiPosition] := Rec."Clocking 2";
        GcmBezOrig[2,PiPosition] := Rec."Reference 2";
        GzmClockOrig[3,PiPosition] := Rec."Clocking 3";
        GcmBezOrig[3,PiPosition] := Rec."Reference 3";
        GzmClockOrig[5,PiPosition] := Rec."Clocking 4";
        GcmBezOrig[5,PiPosition] := Rec."Reference 4";
        GzmClockOrig[8,PiPosition] := Rec."Clocking 5";
        GcmBezOrig[8,PiPosition] := Rec."Reference 5";
        GcmClockInp[8,PiPosition] := Rec."TP.Time Account";
        */
        //end;

        //Unsupported feature: Property Modification (Name) on "Def(PROCEDURE 1).PzmClocOrig(Parameter 1140002)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PzmClocOrig(Parameter 1140002)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmBezOrig(Parameter 1140001)".


        //Unsupported feature: Property Modification (Name) on "Def(PROCEDURE 1).PcmClocInp(Parameter 1140000)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmClocInp(Parameter 1140000)".


        //Unsupported feature: Property Modification (Name) on "Back(PROCEDURE 2).BzmClocOrig(Parameter 1140002)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BzmClocOrig(Parameter 1140002)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmBezOrig(Parameter 1140001)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmClockInp(Parameter 1140000)".

}

