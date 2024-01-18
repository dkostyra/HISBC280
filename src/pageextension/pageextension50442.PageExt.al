pageextension 50442 HISpageextension50442 extends "TP.Orders/T"
{

    //Unsupported feature: Property Modification (PageType) on ""TP.Orders/T"(Page 5056411)".

    layout
    {
        modify(GcOrd)
        {
            ApplicationArea = All;
        }
        modify(GcTask)
        {
            ApplicationArea = All;
        }
        modify(GcDim1)
        {
            ApplicationArea = All;
        }
        modify(GcDim2)
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrig[1,1]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrig[1,1]"(Control 1113500015)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrig[1,1]"(Control 1113500015)".

            ApplicationArea = All;
        }
        modify("GcmBezOrig[1,1]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrig[1,2]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrig[1,2]"(Control 1113500013)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrig[1,2]"(Control 1113500013)".

            ApplicationArea = All;
        }
        modify("GcmBezOrig[1,2]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrig[1,3]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrig[1,3]"(Control 1113500011)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrig[1,3]"(Control 1113500011)".

            ApplicationArea = All;
        }
        modify("GcmBezOrig[1,3]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrig[1,4]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrig[1,4]"(Control 1113500009)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrig[1,4]"(Control 1113500009)".

            ApplicationArea = All;
        }
        modify("GcmBezOrig[1,4]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrig[2,1]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrig[2,1]"(Control 1113500007)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrig[2,1]"(Control 1113500007)".

            ApplicationArea = All;
        }
        modify("GcmBezOrig[2,1]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrig[2,2]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrig[2,2]"(Control 1113500005)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrig[2,2]"(Control 1113500005)".

            ApplicationArea = All;
        }
        modify("GcmBezOrig[2,2]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrig[2,3]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrig[2,3]"(Control 1113500003)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrig[2,3]"(Control 1113500003)".

            ApplicationArea = All;
        }
        modify("GcmBezOrig[2,3]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocOrig[2,4]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocOrig[2,4]"(Control 1113500001)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocOrig[2,4]"(Control 1113500001)".

            ApplicationArea = All;
        }
        modify("GcmBezOrig[2,4]")
        {
            ApplicationArea = All;
        }
        modify(GIDOPTION)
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
        modify(GIDHOURS)
        {
            ApplicationArea = All;
        }
        modify(GIDORDER)
        {
            ApplicationArea = All;
        }
        modify(GIDTASK)
        {
            ApplicationArea = All;
        }
        modify(GIDDIMENSION1)
        {
            ApplicationArea = All;
        }
        modify(GIDDIMENSION2)
        {
            ApplicationArea = All;
        }
        modify(GIDDIMENSION3)
        {
            ApplicationArea = All;
        }
        modify(GIDDIMENSION4)
        {
            ApplicationArea = All;
        }
        modify(GIDERR)
        {
            ApplicationArea = All;
        }
        modify(GIDQUANTITY)
        {
            ApplicationArea = All;
        }
        modify(GIDSCRAP)
        {
            ApplicationArea = All;
        }
        modify(GIDSCRAPCODE)
        {
            ApplicationArea = All;
        }
        modify(GIDFINISHED)
        {
            ApplicationArea = All;
        }
        modify(GIDSERIAL)
        {
            ApplicationArea = All;
        }
        modify(GIDLOT)
        {
            ApplicationArea = All;
        }
        modify(GIDSERIALLOTQUANTITY)
        {
            ApplicationArea = All;
        }
        modify(GIDTIMEACC)
        {
            ApplicationArea = All;
        }
        modify("Boolean 1")
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on "GIDORDER(Control 12).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if xRec."TP.Orders Code 1" <> Rec."TP.Orders Code 1" then begin
          "TP.Orders Code 2" := '';
          "TP.Orders Code 3" := '';
        #4..46
        end;
        if GoOrderForm = 2 then begin
          if "Order-Option" = "Order-Option"::"End" then begin
            for LiI := 1 to 160 do begin
              if "TP.Orders Code 1" = 'C' + Format(LiI) then begin
                LbFlag := true;
                if GrSetup."TP/FDC Key Length Task No." > 0 then begin
        #54..78
        end;

        LineUpdate(Rec."Integer 1");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..49
            for LiI := 1 to 400 do begin
        #51..81
        */
        //end;


        //Unsupported feature: Code Modification on "GIDTASK(Control 17).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if xRec."TP.Orders Code 2" <> Rec."TP.Orders Code 2" then begin
          "TP.Orders Code 3" := '';
          "TP.Orders Code 4" := '';
        #4..13
        end;
        if GoOrderForm = 2 then begin
          if "Order-Option" = "Order-Option"::"End" then begin
            for LiI := 1 to 160 do begin
              if "TP.Orders Code 2" = 'C' + Format(LiI) then begin
                LbFlag := true;
                if GrSetup."TP/FDC Key Length Order No." > 0 then begin
        #21..78
        end;

        LineUpdate(Rec."Integer 1");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
            for LiI := 1 to 400 do begin
        #18..81
        */
        //end;


        //Unsupported feature: Code Modification on "GIDDIMENSION1(Control 19).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if xRec."TP.Orders Code 3" <> Rec."TP.Orders Code 3" then begin
          "TP.Orders Code 4" := '';
          "TP.Orders Code 5" := '';
        #4..13
          end;
          if GoOrderForm = 2 then begin
            if "Order-Option" = "Order-Option"::"End" then begin
              for LiI := 1 to 160 do begin
                if "TP.Orders Code 3" = 'C' + Format(LiI) then begin
                  LbFlag := true;
                  if GrSetup."TP/FDC Key Length Order No." > 0 then begin
        #21..84
        end;

        LineUpdate(Rec."Integer 1");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..16
              for LiI := 1 to 400 do begin
        #18..87
        */
        //end;


        //Unsupported feature: Code Modification on "GIDDIMENSION2(Control 21).OnLookup".

        //trigger OnLookup(var Text: Text): Boolean
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrSetup2."CC/ST FDC Item/Line-No" > 0 then begin
          if GrSetup2."CC/ST FDC Work Center" > 0 then begin
            if GrSetup2."CC/ST FDC Work Center" = GrSetup2."CC/ST FDC Work Center"::"Work Center" then begin
        #4..22
            end;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..25

        LineUpdate(Rec."Integer 1");
        */
        //end;


        //Unsupported feature: Code Modification on "GIDQUANTITY(Control 41).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec."Decimal 2" > 0 then begin
          if Rec."Clocking 1" = 0T then begin
            Rec."Clocking 1" := GzmInpClocOrdSplit[1];
            Rec."Reference 1" := GcmInpBezOrdSplit[1];
          end;
        end;
        LineUpdate(Rec."Integer 1");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Rec."Decimal 2" > 0 then begin
          if Rec."Clocking 1" = 0T then begin
            Rec."Clocking 1" := GzmInpClockOrdSplit[1];
        #4..6

        LineUpdate(Rec."Integer 1");
        */
        //end;


        //Unsupported feature: Code Modification on "GIDSCRAP(Control 43).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec."Decimal 3" > 0 then begin
          if Rec."Clocking 1" = 0T then begin
            Rec."Clocking 1" := GzmInpClocOrdSplit[1];
            Rec."Reference 1" := GcmInpBezOrdSplit[1];
          end;
        end;
        LineUpdate(Rec."Integer 1");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Rec."Decimal 3" > 0 then begin
          if Rec."Clocking 1" = 0T then begin
            Rec."Clocking 1" := GzmInpClockOrdSplit[1];
        #4..6

        LineUpdate(Rec."Integer 1");
        */
        //end;


        //Unsupported feature: Code Modification on "GIDSCRAPCODE(Control 47).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec."Code 9" <> '' then begin
          if Rec."Clocking 1" = 0T then begin
            Rec."Clocking 1" := GzmInpClocOrdSplit[1];
            Rec."Reference 1" := GcmInpBezOrdSplit[1];
          end;
          GrTimeAcc.Reset;
        #7..11
        end;

        LineUpdate(Rec."Integer 1");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Rec."Code 9" <> '' then begin
          if Rec."Clocking 1" = 0T then begin
            Rec."Clocking 1" := GzmInpClockOrdSplit[1];
        #4..14
        */
        //end;


        //Unsupported feature: Code Modification on "GIDFINISHED(Control 53).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec."Code 10" <> '' then begin
          if (Rec."Code 10" <> TgText002) and (Rec."Code 10" <> TgText003) then begin
            Rec."Code 10" := '';
            Error(TgError001);
          end;
          if Rec."Clocking 1" = 0T then begin
            Rec."Clocking 1" := GzmInpClocOrdSplit[1];
            Rec."Reference 1" := GcmInpBezOrdSplit[1];
          end;
        end;
        LineUpdate(Rec."Integer 1");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
            Rec."Clocking 1" := GzmInpClockOrdSplit[1];
        #8..10

        LineUpdate(Rec."Integer 1");
        */
        //end;


        //Unsupported feature: Code Modification on "GIDSERIAL(Control 37).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec."Code 7" <> '' then begin
          if Rec."Clocking 1" = 0T then begin
            Rec."Clocking 1" := GzmInpClocOrdSplit[1];
            Rec."Reference 1" := GcmInpBezOrdSplit[1];
          end;
        end;
        LineUpdate(Rec."Integer 1");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Rec."Code 7" <> '' then begin
          if Rec."Clocking 1" = 0T then begin
            Rec."Clocking 1" := GzmInpClockOrdSplit[1];
        #4..6

        LineUpdate(Rec."Integer 1");
        */
        //end;


        //Unsupported feature: Code Modification on "GIDLOT(Control 39).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if Rec."Code 8" <> '' then begin
          if Rec."Clocking 1" = 0T then begin
            Rec."Clocking 1" := GzmInpClocOrdSplit[1];
            Rec."Reference 1" := GcmInpBezOrdSplit[1];
          end;
        end;
        LineUpdate(Rec."Integer 1");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Rec."Code 8" <> '' then begin
          if Rec."Clocking 1" = 0T then begin
            Rec."Clocking 1" := GzmInpClockOrdSplit[1];
        #4..6

        LineUpdate(Rec."Integer 1");
        */
        //end;


        //Unsupported feature: Code Modification on "GIDTIMEACC(Control 13).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrTimeAcc.Get(Rec."TP.Time Account") then begin
          if not GrTimeAcc."FDC/Dept. Progwork protected" then begin
            Error(TgError002);
          end;
        end;
        LineUpdate(Rec."Integer 1");
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5

        LineUpdate(Rec."Integer 1");
        */
        //end;
    }
    actions
    {
        modify("<Action55>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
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
        if Confirm(TgText004,false) then begin
          for LiI := 1 to 160 do begin
            GzmInpClocOrdSplit[LiI] := 0T;
            GcmInpBezOrdSplit[LiI] := '';
            GcmInpOrdSplit[LiI] := '';
            GcmInpTaskSplit[LiI] := '';
        #7..20
          end;
          VarRecCreate;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if Confirm(TgText004,false) then begin
          for LiI := 1 to 400 do begin
            GzmInpClockOrdSplit[LiI] := 0T;
        #4..23
        */
        //end;
    }


    //Unsupported feature: Property Modification (Dimensions) on "GomInpOptSplit(Variable 1113500032)".

    //var
    //>>>> ORIGINAL VALUE:
    //GomInpOptSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GomInpOptSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpBezOrdSplit(Variable 1113500034)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpBezOrdSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpBezOrdSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpOrdSplit(Variable 1113500035)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpOrdSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpOrdSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpTaskSplit(Variable 1113500036)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpTaskSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpTaskSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpDim1Split(Variable 1113500037)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpDim1Split : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpDim1Split : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpDim2Split(Variable 1113500038)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpDim2Split : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpDim2Split : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpDim3Split(Variable 1113500039)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpDim3Split : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpDim3Split : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpDim4Split(Variable 1113500040)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpDim4Split : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpDim4Split : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GnmInpValOrdSplit(Variable 1113500041)".

    //var
    //>>>> ORIGINAL VALUE:
    //GnmInpValOrdSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GnmInpValOrdSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GbmInpDelOrdSplit(Variable 1113500042)".

    //var
    //>>>> ORIGINAL VALUE:
    //GbmInpDelOrdSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GbmInpDelOrdSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GnmInpQuantSplit(Variable 1113500043)".

    //var
    //>>>> ORIGINAL VALUE:
    //GnmInpQuantSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GnmInpQuantSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GnmInpScrapSplit(Variable 1113500044)".

    //var
    //>>>> ORIGINAL VALUE:
    //GnmInpScrapSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GnmInpScrapSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpScrapCodeSplit(Variable 1113500045)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpScrapCodeSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpScrapCodeSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpFinishSplit(Variable 1113500046)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpFinishSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpFinishSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpSerieSplit(Variable 1113500047)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpSerieSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpSerieSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpChargeSplit(Variable 1113500048)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpChargeSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpChargeSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GnmInpSerieChargeSplit(Variable 1113500049)".

    //var
    //>>>> ORIGINAL VALUE:
    //GnmInpSerieChargeSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GnmInpSerieChargeSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpTimeAccSplit(Variable 1113500050)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpTimeAccSplit : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpTimeAccSplit : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GomInpOptSplitOld(Variable 1113500057)".

    //var
    //>>>> ORIGINAL VALUE:
    //GomInpOptSplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GomInpOptSplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpBezOrdSplitOld(Variable 1113500059)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpBezOrdSplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpBezOrdSplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpOrdSplitOld(Variable 1113500060)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpOrdSplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpOrdSplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpTaskSplitOld(Variable 1113500061)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpTaskSplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpTaskSplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpDim1SplitOld(Variable 1113500062)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpDim1SplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpDim1SplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpDim2SplitOld(Variable 1113500063)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpDim2SplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpDim2SplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpDim3SplitOld(Variable 1113500064)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpDim3SplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpDim3SplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmInpDim4SplitOld(Variable 1113500065)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmInpDim4SplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmInpDim4SplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GnmInpValOrdSplitOld(Variable 1113500066)".

    //var
    //>>>> ORIGINAL VALUE:
    //GnmInpValOrdSplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GnmInpValOrdSplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GbmInpDelOrdSplitOld(Variable 1113500067)".

    //var
    //>>>> ORIGINAL VALUE:
    //GbmInpDelOrdSplitOld : 160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GbmInpDelOrdSplitOld : 400;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Dimensions) on "GcmBezOrig(Variable 1113500069)".

    //var
    //>>>> ORIGINAL VALUE:
    //GcmBezOrig : 20,160;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GcmBezOrig : 20,400;
    //Variable type has not been exported.

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GzmInpClockOrdSplit: array[400] of Time;

    var
        GzmInpClockOrdSplitOld: array[400] of Time;

    var
        GzmClockOrig: array[20, 400] of Time;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup.Get('1');
        GrSetup2.Get('1');
        GtFDCTitle1 := TgField001;
        #4..137
        end;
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

        #1..140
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
        #4..22
          if GcDim4 <> GcDim4Old then begin
            LbFlag := true;
          end;
          for LiI := 1 to 160 do begin
            if GomInpOptSplit[LiI] <> GomInpOptSplitOld[LiI] then begin
              LbFlag := true;
            end;
            if GzmInpClocOrdSplit[LiI] <> GzmInpClocOrdSplitOld[LiI] then begin
              LbFlag := true;
            end;
            if GcmInpBezOrdSplit[LiI] <> GcmInpBezOrdSplitOld[LiI] then begin
        #34..64
          end;
        end;
        exit(true);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..25
          for LiI := 1 to 400 do begin
        #27..29
            if GzmInpClockOrdSplit[LiI] <> GzmInpClockOrdSplitOld[LiI] then begin
        #31..67
        */
        //end;


        //Unsupported feature: Code Modification on "Def(PROCEDURE 1)".

        //procedure Def();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GcOrd := PcOrd;
        GcTask := PcTask;
        GcDim1 := PcDim1;
        GcDim2 := PcDim2;
        GcDim3 := PcDim3;
        GcDim4 := PcDim4;
        for LiI := 1 to 160 do begin
          GomInpOptSplit[LiI] := PomInpOptSplit[LiI];
          GzmInpClocOrdSplit[LiI] := PzmInpClocOrdSplit[LiI];
          GcmInpBezOrdSplit[LiI] := PcmInpBezOrdSplit[LiI];
          GcmInpOrdSplit[LiI] := PcmInpOrdSplit[LiI];
          GcmInpTaskSplit[LiI] := PcmInpTaskSplit[LiI];
        #13..17
          GbmInpDelOrdSplit[LiI] := PbmInpDelOrdSplit[LiI];
        end;
        for LiI := 1 to 20 do begin
          for LiJ := 1 to 160 do begin
            GzmClocOrig[LiI,LiJ] := PzmClocOrig[LiI,LiJ];
            GcmBezOrig[LiI,LiJ] := PcmBezOrig[LiI,LiJ];
          end;
        end;
        if GzmInpClocOrdSplit[1] = 0T then begin
          GzmInpClocOrdSplit[1] := GzmClocOrig[1,1];
        end;

        GcOrdOld := GcOrd;
        GcTaskOld := GcTask;
        GcDim1Old := GcDim1;
        GcDim2Old := GcDim2;
        GcDim3Old := GcDim3;
        GcDim4Old := GcDim4;
        for LiI := 1 to 160 do begin
          GomInpOptSplitOld[LiI] := GomInpOptSplit[LiI];
          GzmInpClocOrdSplitOld[LiI] := GzmInpClocOrdSplit[LiI];
          GcmInpBezOrdSplitOld[LiI] := GcmInpBezOrdSplit[LiI];
          GcmInpOrdSplitOld[LiI] := GcmInpOrdSplit[LiI];
          GcmInpTaskSplitOld[LiI] := GcmInpTaskSplit[LiI];
        #42..45
          GnmInpValOrdSplitOld[LiI] := GnmInpValOrdSplit[LiI];
          GbmInpDelOrdSplitOld[LiI] := GbmInpDelOrdSplit[LiI];
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
        for LiI := 1 to 400 do begin
          GomInpOptSplit[LiI] := PomInpOptSplit[LiI];
          GzmInpClockOrdSplit[LiI] := PzmInpClockOrdSplit[LiI];
        #10..20
          for LiJ := 1 to 400 do begin
            GzmClockOrig[LiI,LiJ] := PzmClockOrig[LiI,LiJ];
        #23..25
        if GzmInpClockOrdSplit[1] = 0T then begin
          GzmInpClockOrdSplit[1] := GzmClockOrig[1,1];
        #28..35
        for LiI := 1 to 400 do begin
          GomInpOptSplitOld[LiI] := GomInpOptSplit[LiI];
          GzmInpClockOrdSplitOld[LiI] := GzmInpClockOrdSplit[LiI];
        #39..48
        */
        //end;


        //Unsupported feature: Code Modification on "Def1(PROCEDURE 4)".

        //procedure Def1();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GvBreakObj1 := PvBreakObj1;
        GvBreakObj2 := PvBreakObj2;
        GvBreakObj3 := PvBreakObj3;
        GvBreakObj4 := PvBreakObj4;
        GoOrderForm := PoOrderForm;
        for LiI := 1 to 160 do begin
          GnmInpQuantSplit[LiI] := PnmInpQuantSplit[LiI];
          GnmInpScrapSplit[LiI] := PnmInpScrapSplit[LiI];
          GcmInpScrapCodeSplit[LiI] := PcmInpScrapCodeSplit[LiI];
        #10..12
          GnmInpSerieChargeSplit[LiI] := PnmInpSerieChargeSplit[LiI];
          GcmInpTimeAccSplit[LiI] := PcmInpTimeAccSplit[LiI];
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
        for LiI := 1 to 400 do begin
        #7..15
        */
        //end;


        //Unsupported feature: Code Modification on "Back(PROCEDURE 2)".

        //procedure Back();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        BcOrd := GcOrd;
        BcTask := GcTask;
        BcDim1 := GcDim1;
        BcDim2 := GcDim2;
        BcDim3 := GcDim3;
        BcDim4 := GcDim4;
        for LiI := 1 to 160 do begin
          BomInpOptSplit[LiI] := GomInpOptSplit[LiI];
          BzmInpClocOrdSplit[LiI] := GzmInpClocOrdSplit[LiI];
          BcmInpBezOrdSplit[LiI] := GcmInpBezOrdSplit[LiI];
          BcmInpOrdSplit[LiI] := GcmInpOrdSplit[LiI];
          BcmInpTaskSplit[LiI] := GcmInpTaskSplit[LiI];
        #13..17
          BbmInpDelOrdSplit[LiI] := GbmInpDelOrdSplit[LiI];
        end;
        for LiI := 1 to 20 do begin
          for LiJ := 1 to 160 do begin
            BzmClocOrig[LiI,LiJ] := GzmClocOrig[LiI,LiJ];
            BcmBezOrig[LiI,LiJ] := GcmBezOrig[LiI,LiJ];
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..6
        for LiI := 1 to 400 do begin
          BomInpOptSplit[LiI] := GomInpOptSplit[LiI];
          BzmInpClockOrdSplit[LiI] := GzmInpClockOrdSplit[LiI];
        #10..20
          for LiJ := 1 to 400 do begin
            BzmClockOrig[LiI,LiJ] := GzmClockOrig[LiI,LiJ];
        #23..25
        */
        //end;


        //Unsupported feature: Code Modification on "Back1(PROCEDURE 9)".

        //procedure Back1();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        for LiI := 1 to 160 do begin
          BnmInpQuantSplit[LiI] := GnmInpQuantSplit[LiI];
          BnmInpScrapSplit[LiI] := GnmInpScrapSplit[LiI];
          BcmInpScrapCodeSplit[LiI] := GcmInpScrapCodeSplit[LiI];
        #5..7
          BnmInpSerieChargeSplit[LiI] := GnmInpSerieChargeSplit[LiI];
          BcmInpTimeAccSplit[LiI] := GcmInpTimeAccSplit[LiI];
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        for LiI := 1 to 400 do begin
        #2..10
        */
        //end;


        //Unsupported feature: Code Modification on "PostProposal(PROCEDURE 5)".

        //procedure PostProposal();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GrSetup2."TP/Dept.Entry/Order incl.Bre." then begin
          if (GnmInpValOrdSplit[PiPosition] > 0) and
             (GzmInpClocOrdSplit[PiPosition] <> 0T) and (PiPosition < 160) then begin
            LiTim := GuStdServices.TvTimeAbs(GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition]) +
              Round((GnmInpValOrdSplit[PiPosition] * 60),1);
            LiBreak := 0;
            LzClock := GuStdServices.TvAbsTime(LiTim);
            LcRef := GuStdServices.TvAbsRef(LiTim);
            if (GvBreakObj1."Break Begin Clocking" <> 0T) and (GvBreakObj1."Break End Clocking" <> 0T) and
               (GvBreakObj1."Break Minutes" > 0) then begin
              if GuStdServices.TvTimeDiff(GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],
                 GvBreakObj1."Break End Clocking",GvBreakObj1."Break End Reference") <> 0 then begin
                if (GuStdServices.TvTimeInner(LzClock,LcRef,
                   GvBreakObj1."Break Begin Clocking",GvBreakObj1."Break Begin Reference",
                   GvBreakObj1."Break End Clocking",GvBreakObj1."Break End Reference")) or
                   (GuStdServices.TvTimeInner(GvBreakObj1."Break Begin Clocking",GvBreakObj1."Break Begin Reference",
                   GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) or
                   (GuStdServices.TvTimeInner(GvBreakObj1."Break End Clocking",GvBreakObj1."Break End Reference",
                   GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) then begin
                  LiBreak := LiBreak + GvBreakObj1."Break Minutes";
                end;
              end;
            end;
            if (GvBreakObj2."Break Begin Clocking" <> 0T) and (GvBreakObj2."Break End Clocking" <> 0T) and
               (GvBreakObj2."Break Minutes" > 0) then begin
              if GuStdServices.TvTimeDiff(GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],
                 GvBreakObj2."Break End Clocking",GvBreakObj2."Break End Reference") <> 0 then begin
                if (GuStdServices.TvTimeInner(LzClock,LcRef,
                   GvBreakObj2."Break Begin Clocking",GvBreakObj2."Break Begin Reference",
                   GvBreakObj2."Break End Clocking",GvBreakObj2."Break End Reference")) or
                   (GuStdServices.TvTimeInner(GvBreakObj2."Break Begin Clocking",GvBreakObj2."Break Begin Reference",
                   GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) or
                   (GuStdServices.TvTimeInner(GvBreakObj2."Break End Clocking",GvBreakObj2."Break End Reference",
                   GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) then begin
                  LiBreak := LiBreak + GvBreakObj2."Break Minutes";
                end;
              end;
            end;
            if (GvBreakObj3."Break Begin Clocking" <> 0T) and (GvBreakObj3."Break End Clocking" <> 0T) and
               (GvBreakObj3."Break Minutes" > 0) then begin
              if GuStdServices.TvTimeDiff(GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],
                 GvBreakObj3."Break End Clocking",GvBreakObj3."Break End Reference") <> 0 then begin
                if (GuStdServices.TvTimeInner(LzClock,LcRef,
                   GvBreakObj3."Break Begin Clocking",GvBreakObj3."Break Begin Reference",
                   GvBreakObj3."Break End Clocking",GvBreakObj3."Break End Reference")) or
                   (GuStdServices.TvTimeInner(GvBreakObj3."Break Begin Clocking",GvBreakObj3."Break Begin Reference",
                   GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) or
                   (GuStdServices.TvTimeInner(GvBreakObj3."Break End Clocking",GvBreakObj3."Break End Reference",
                   GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) then begin
                  LiBreak := LiBreak + GvBreakObj3."Break Minutes";
                end;
              end;
            end;
            if (GvBreakObj4."Break Begin Clocking" <> 0T) and (GvBreakObj4."Break End Clocking" <> 0T) and
               (GvBreakObj4."Break Minutes" > 0) then begin
              if GuStdServices.TvTimeDiff(GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],
                 GvBreakObj4."Break End Clocking",GvBreakObj4."Break End Reference") <> 0 then begin
                if (GuStdServices.TvTimeInner(LzClock,LcRef,
                   GvBreakObj4."Break Begin Clocking",GvBreakObj4."Break Begin Reference",
                   GvBreakObj4."Break End Clocking",GvBreakObj4."Break End Reference")) or
                   (GuStdServices.TvTimeInner(GvBreakObj4."Break Begin Clocking",GvBreakObj4."Break Begin Reference",
                   GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) or
                   (GuStdServices.TvTimeInner(GvBreakObj4."Break End Clocking",GvBreakObj4."Break End Reference",
                   GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) then begin
                  LiBreak := LiBreak + GvBreakObj4."Break Minutes";
                end;
              end;
            end;
            LiTim := LiTim + LiBreak;
            GzmInpClocOrdSplit[PiPosition + 1] := GuStdServices.TvAbsTime(LiTim);
            GcmInpBezOrdSplit[PiPosition + 1] := GuStdServices.TvAbsRef(LiTim);
          end;
        end else begin
          if (GnmInpValOrdSplit[PiPosition] > 0) and
             (GzmInpClocOrdSplit[PiPosition] <> 0T) and (PiPosition < 160) then begin
            LiTim := GuStdServices.TvTimeAbs(GzmInpClocOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition]);
            LiTim := LiTim + Round((GnmInpValOrdSplit[PiPosition] * 60),1);
            GzmInpClocOrdSplit[PiPosition + 1] := GuStdServices.TvAbsTime(LiTim);
            GcmInpBezOrdSplit[PiPosition + 1] := GuStdServices.TvAbsRef(LiTim);
          end;
        end;
        #82..84
        Rec.Reset;
        Rec.SetCurrentKey(Rec."Integer 1");
        Rec.SetRange(Rec."Code 3",GcUserID);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if GrSetup2."TP/Dept.Entry/Order incl.Bre." then begin
          if (GnmInpValOrdSplit[PiPosition] > 0) and
             (GzmInpClockOrdSplit[PiPosition] <> 0T) and (PiPosition < 400) then begin
            LiTim := GuStdServices.TvTimeAbs(GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition]) +
        #5..10
              if GuStdServices.TvTimeDiff(GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],
        #12..16
                   GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) or
                   (GuStdServices.TvTimeInner(GvBreakObj1."Break End Clocking",GvBreakObj1."Break End Reference",
                   GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) then begin
        #20..25
              if GuStdServices.TvTimeDiff(GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],
        #27..31
                   GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) or
                   (GuStdServices.TvTimeInner(GvBreakObj2."Break End Clocking",GvBreakObj2."Break End Reference",
                   GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) then begin
        #35..40
              if GuStdServices.TvTimeDiff(GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],
        #42..46
                   GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) or
                   (GuStdServices.TvTimeInner(GvBreakObj3."Break End Clocking",GvBreakObj3."Break End Reference",
                   GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) then begin
        #50..55
              if GuStdServices.TvTimeDiff(GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],
        #57..61
                   GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) or
                   (GuStdServices.TvTimeInner(GvBreakObj4."Break End Clocking",GvBreakObj4."Break End Reference",
                   GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition],LzClock,LcRef)) then begin
        #65..69
            GzmInpClockOrdSplit[PiPosition + 1] := GuStdServices.TvAbsTime(LiTim);
        #71..74
             (GzmInpClockOrdSplit[PiPosition] <> 0T) and (PiPosition < 400) then begin
            LiTim := GuStdServices.TvTimeAbs(GzmInpClockOrdSplit[PiPosition],GcmInpBezOrdSplit[PiPosition]);
            LiTim := LiTim + Round((GnmInpValOrdSplit[PiPosition] * 60),1);
            GzmInpClockOrdSplit[PiPosition + 1] := GuStdServices.TvAbsTime(LiTim);
        #79..87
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
        DeleteAll;
        FilterGroup(0);

        for LiI := 1 to 160 do begin
          Rec.Init;
          Rec."Code 1" := PadStr((GcUserID+'..................................................'),50)+Format(LiI);
          Rec.Insert;
          Rec."Code 3" := GcUserID;
          Rec."Integer 1" := LiI;
          Rec."Order-Option" := GomInpOptSplit[LiI];
          Rec."Clocking 1" := GzmInpClocOrdSplit[LiI];
          Rec."Reference 1" := GcmInpBezOrdSplit[LiI];
          Rec."TP.Orders Code 1" := GcmInpOrdSplit[LiI];
          Rec."TP.Orders Code 2" := GcmInpTaskSplit[LiI];
        #22..52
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
        #12..17
          Rec."Clocking 1" := GzmInpClockOrdSplit[LiI];
        #19..55
        */
        //end;


        //Unsupported feature: Code Modification on "VarRecUpdate(PROCEDURE 8)".

        //procedure VarRecUpdate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        Rec.Reset;
        Rec.SetRange(Rec."Code 3",GcUserID);
        Rec.SetRange(Rec."Integer 1",PiPosition);
        if Rec.Find('-') then begin
          Rec."Order-Option" := GomInpOptSplit[PiPosition];
          Rec."Clocking 1" := GzmInpClocOrdSplit[PiPosition];
          Rec."Reference 1" := GcmInpBezOrdSplit[PiPosition];
          Rec."TP.Orders Code 1" := GcmInpOrdSplit[PiPosition];
          Rec."TP.Orders Code 2" := GcmInpTaskSplit[PiPosition];
        #10..34
          end;
          Rec.Modify;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..5
          Rec."Clocking 1" := GzmInpClockOrdSplit[PiPosition];
        #7..37
        */
        //end;


        //Unsupported feature: Code Modification on "LineUpdate(PROCEDURE 7)".

        //procedure LineUpdate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GomInpOptSplit[PiPosition] := Rec."Order-Option";
        GzmInpClocOrdSplit[PiPosition] := Rec."Clocking 1";
        GcmInpBezOrdSplit[PiPosition] := Rec."Reference 1";
        GcmInpOrdSplit[PiPosition] := Rec."TP.Orders Code 1";
        GcmInpTaskSplit[PiPosition] := Rec."TP.Orders Code 2";
        #6..23
            GcmInpDim3Split[PiPosition],GcmInpDim4Split[PiPosition]);
          Rec.Modify;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GomInpOptSplit[PiPosition] := Rec."Order-Option";
        GzmInpClockOrdSplit[PiPosition] := Rec."Clocking 1";
        #3..26
        */
        //end;

        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PomInpOptSplit(Parameter 1113500006)".


        //Unsupported feature: Property Modification (Name) on "Def(PROCEDURE 1).PzmInpClocOrdSplit(Parameter 1113500007)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PzmInpClocOrdSplit(Parameter 1113500007)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmInpBezOrdSplit(Parameter 1113500008)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmInpOrdSplit(Parameter 1113500009)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmInpTaskSplit(Parameter 1113500010)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmInpDim1Split(Parameter 1113500011)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmInpDim2Split(Parameter 1113500012)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmInpDim3Split(Parameter 1113500013)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmInpDim4Split(Parameter 1113500014)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PnmInpValOrdSplit(Parameter 1113500015)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PbmInpDelOrdSplit(Parameter 1113500016)".


        //Unsupported feature: Property Modification (Name) on "Def(PROCEDURE 1).PzmClocOrig(Parameter 1113500017)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PzmClocOrig(Parameter 1113500017)".


        //Unsupported feature: Property Modification (Dimensions) on "Def(PROCEDURE 1).PcmBezOrig(Parameter 1113500018)".


        //Unsupported feature: Property Modification (Dimensions) on "Def1(PROCEDURE 4).PnmInpQuantSplit(Parameter 1113500005)".


        //Unsupported feature: Property Modification (Dimensions) on "Def1(PROCEDURE 4).PnmInpScrapSplit(Parameter 1113500006)".


        //Unsupported feature: Property Modification (Dimensions) on "Def1(PROCEDURE 4).PcmInpScrapCodeSplit(Parameter 1113500007)".


        //Unsupported feature: Property Modification (Dimensions) on "Def1(PROCEDURE 4).PcmInpFinishSplit(Parameter 1113500008)".


        //Unsupported feature: Property Modification (Dimensions) on "Def1(PROCEDURE 4).PcmInpSerieSplit(Parameter 1113500009)".


        //Unsupported feature: Property Modification (Dimensions) on "Def1(PROCEDURE 4).PcmInpChargeSplit(Parameter 1113500010)".


        //Unsupported feature: Property Modification (Dimensions) on "Def1(PROCEDURE 4).PnmInpSerieChargeSplit(Parameter 1113500011)".


        //Unsupported feature: Property Modification (Dimensions) on "Def1(PROCEDURE 4).PcmInpTimeAccSplit(Parameter 1113500012)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BomInpOptSplit(Parameter 1113500006)".


        //Unsupported feature: Property Modification (Name) on "Back(PROCEDURE 2).BzmInpClocOrdSplit(Parameter 1113500007)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BzmInpClocOrdSplit(Parameter 1113500007)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmInpBezOrdSplit(Parameter 1113500008)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmInpOrdSplit(Parameter 1113500009)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmInpTaskSplit(Parameter 1113500010)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmInpDim1Split(Parameter 1113500011)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmInpDim2Split(Parameter 1113500012)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmInpDim3Split(Parameter 1113500013)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmInpDim4Split(Parameter 1113500014)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BnmInpValOrdSplit(Parameter 1113500015)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BbmInpDelOrdSplit(Parameter 1113500016)".


        //Unsupported feature: Property Modification (Name) on "Back(PROCEDURE 2).BzmClocOrig(Parameter 1113500017)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BzmClocOrig(Parameter 1113500017)".


        //Unsupported feature: Property Modification (Dimensions) on "Back(PROCEDURE 2).BcmBezOrig(Parameter 1113500018)".


        //Unsupported feature: Property Modification (Dimensions) on "Back1(PROCEDURE 9).BnmInpQuantSplit(Parameter 1113500000)".


        //Unsupported feature: Property Modification (Dimensions) on "Back1(PROCEDURE 9).BnmInpScrapSplit(Parameter 1113500001)".


        //Unsupported feature: Property Modification (Dimensions) on "Back1(PROCEDURE 9).BcmInpScrapCodeSplit(Parameter 1113500002)".


        //Unsupported feature: Property Modification (Dimensions) on "Back1(PROCEDURE 9).BcmInpFinishSplit(Parameter 1113500003)".


        //Unsupported feature: Property Modification (Dimensions) on "Back1(PROCEDURE 9).BcmInpSerieSplit(Parameter 1113500004)".


        //Unsupported feature: Property Modification (Dimensions) on "Back1(PROCEDURE 9).BcmInpChargeSplit(Parameter 1113500005)".


        //Unsupported feature: Property Modification (Dimensions) on "Back1(PROCEDURE 9).BnmInpSerieChargeSplit(Parameter 1113500006)".


        //Unsupported feature: Property Modification (Dimensions) on "Back1(PROCEDURE 9).BcmInpTimeAccSplit(Parameter 1113500007)".

}

