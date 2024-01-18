pageextension 50437 HISpageextension50437 extends "TP.Breaks/T"
{

    //Unsupported feature: Property Modification (PageType) on ""TP.Breaks/T"(Page 5056406)".

    layout
    {
        modify(GbBreakThrou1)
        {
            ApplicationArea = All;
        }
        modify(GbBreakThrou2)
        {
            ApplicationArea = All;
        }
        modify(GbBreakThrou3)
        {
            ApplicationArea = All;
        }
        modify(GbBreakThrou4)
        {
            ApplicationArea = All;
        }
        modify(GcBreakObj1)
        {
            ApplicationArea = All;
        }
        modify(GcBreakObj2)
        {
            ApplicationArea = All;
        }
        modify(GcBreakObj3)
        {
            ApplicationArea = All;
        }
        modify(GcBreakObj4)
        {
            ApplicationArea = All;
        }
        modify(GbBreakDea1)
        {
            ApplicationArea = All;
        }
        modify(GbBreakDea2)
        {
            ApplicationArea = All;
        }
        modify(GbBreakDea3)
        {
            ApplicationArea = All;
        }
        modify(GbBreakDea4)
        {
            ApplicationArea = All;
        }
        modify(GbBreBalDea)
        {
            ApplicationArea = All;
        }
        modify("GzmClocBreFr[1]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocBreFr[1]"(Control 32)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocBreFr[1]"(Control 32)".

            ApplicationArea = All;
        }
        modify("GcmBezBreFr[1]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocBreTo[1]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocBreTo[1]"(Control 44)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocBreTo[1]"(Control 44)".

            ApplicationArea = All;
        }
        modify("GcmBezBreTo[1]")
        {
            ApplicationArea = All;
        }
        modify("GimValBre[1]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocBreFr[2]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocBreFr[2]"(Control 31)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocBreFr[2]"(Control 31)".

            ApplicationArea = All;
        }
        modify("GcmBezBreFr[2]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocBreTo[2]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocBreTo[2]"(Control 43)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocBreTo[2]"(Control 43)".

            ApplicationArea = All;
        }
        modify("GcmBezBreTo[2]")
        {
            ApplicationArea = All;
        }
        modify("GimValBre[2]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocBreFr[3]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocBreFr[3]"(Control 30)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocBreFr[3]"(Control 30)".

            ApplicationArea = All;
        }
        modify("GcmBezBreFr[3]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocBreTo[3]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocBreTo[3]"(Control 42)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocBreTo[3]"(Control 42)".

            ApplicationArea = All;
        }
        modify("GcmBezBreTo[3]")
        {
            ApplicationArea = All;
        }
        modify("GimValBre[3]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocBreFr[4]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocBreFr[4]"(Control 29)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocBreFr[4]"(Control 29)".

            ApplicationArea = All;
        }
        modify("GcmBezBreFr[4]")
        {
            ApplicationArea = All;
        }
        modify("GzmClocBreTo[4]")
        {

            //Unsupported feature: Property Modification (Name) on ""GzmClocBreTo[4]"(Control 41)".


            //Unsupported feature: Property Modification (SourceExpr) on ""GzmClocBreTo[4]"(Control 41)".

            ApplicationArea = All;
        }
        modify("GcmBezBreTo[4]")
        {
            ApplicationArea = All;
        }
        modify("GimValBre[4]")
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Code Modification on ""GzmClocBreTo[1]"(Control 44).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GzmClocBreFr[1] <> 0T) and (GzmClocBreTo[1] <> 0T) then begin
          GimValBre[1] := GuStdServices.TvTimeDiff(GzmClocBreFr[1],GcmBezBreFr[1],
            GzmClocBreTo[1],GcmBezBreTo[1]);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GzmClockBreFr[1] <> 0T) and (GzmClockBreTo[1] <> 0T) then begin
          GimValBre[1] := GuStdServices.TvTimeDiff(GzmClockBreFr[1],GcmBezBreFr[1],
            GzmClockBreTo[1],GcmBezBreTo[1]);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on ""GcmBezBreTo[1]"(Control 48).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GzmClocBreFr[1] <> 0T) and (GzmClocBreTo[1] <> 0T) then begin
          GimValBre[1] := GuStdServices.TvTimeDiff(GzmClocBreFr[1],GcmBezBreFr[1],
            GzmClocBreTo[1],GcmBezBreTo[1]);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GzmClockBreFr[1] <> 0T) and (GzmClockBreTo[1] <> 0T) then begin
          GimValBre[1] := GuStdServices.TvTimeDiff(GzmClockBreFr[1],GcmBezBreFr[1],
            GzmClockBreTo[1],GcmBezBreTo[1]);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on ""GzmClocBreTo[2]"(Control 43).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GzmClocBreFr[2] <> 0T) and (GzmClocBreTo[2] <> 0T) then begin
          GimValBre[2] := GuStdServices.TvTimeDiff(GzmClocBreFr[2],GcmBezBreFr[2],
            GzmClocBreTo[2],GcmBezBreTo[2]);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GzmClockBreFr[2] <> 0T) and (GzmClockBreTo[2] <> 0T) then begin
          GimValBre[2] := GuStdServices.TvTimeDiff(GzmClockBreFr[2],GcmBezBreFr[2],
            GzmClockBreTo[2],GcmBezBreTo[2]);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on ""GcmBezBreTo[2]"(Control 47).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GzmClocBreFr[2] <> 0T) and (GzmClocBreTo[2] <> 0T) then begin
          GimValBre[2] := GuStdServices.TvTimeDiff(GzmClocBreFr[2],GcmBezBreFr[2],
            GzmClocBreTo[2],GcmBezBreTo[2]);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GzmClockBreFr[2] <> 0T) and (GzmClockBreTo[2] <> 0T) then begin
          GimValBre[2] := GuStdServices.TvTimeDiff(GzmClockBreFr[2],GcmBezBreFr[2],
            GzmClockBreTo[2],GcmBezBreTo[2]);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on ""GzmClocBreTo[3]"(Control 42).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GzmClocBreFr[3] <> 0T) and (GzmClocBreTo[3] <> 0T) then begin
          GimValBre[3] := GuStdServices.TvTimeDiff(GzmClocBreFr[3],GcmBezBreFr[3],
            GzmClocBreTo[3],GcmBezBreTo[3]);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GzmClockBreFr[3] <> 0T) and (GzmClockBreTo[3] <> 0T) then begin
          GimValBre[3] := GuStdServices.TvTimeDiff(GzmClockBreFr[3],GcmBezBreFr[3],
            GzmClockBreTo[3],GcmBezBreTo[3]);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on ""GcmBezBreTo[3]"(Control 46).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GzmClocBreFr[3] <> 0T) and (GzmClocBreTo[3] <> 0T) then begin
          GimValBre[3] := GuStdServices.TvTimeDiff(GzmClocBreFr[3],GcmBezBreFr[3],
            GzmClocBreTo[3],GcmBezBreTo[3]);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GzmClockBreFr[3] <> 0T) and (GzmClockBreTo[3] <> 0T) then begin
          GimValBre[3] := GuStdServices.TvTimeDiff(GzmClockBreFr[3],GcmBezBreFr[3],
            GzmClockBreTo[3],GcmBezBreTo[3]);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on ""GzmClocBreTo[4]"(Control 41).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GzmClocBreFr[4] <> 0T) and (GzmClocBreTo[4] <> 0T) then begin
          GimValBre[4] := GuStdServices.TvTimeDiff(GzmClocBreFr[4],GcmBezBreFr[4],
            GzmClocBreTo[4],GcmBezBreTo[4]);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GzmClockBreFr[4] <> 0T) and (GzmClockBreTo[4] <> 0T) then begin
          GimValBre[4] := GuStdServices.TvTimeDiff(GzmClockBreFr[4],GcmBezBreFr[4],
            GzmClockBreTo[4],GcmBezBreTo[4]);
        end;
        */
        //end;


        //Unsupported feature: Code Modification on ""GcmBezBreTo[4]"(Control 45).OnValidate".

        //trigger OnValidate()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if (GzmClocBreFr[4] <> 0T) and (GzmClocBreTo[4] <> 0T) then begin
          GimValBre[4] := GuStdServices.TvTimeDiff(GzmClocBreFr[4],GcmBezBreFr[4],
            GzmClocBreTo[4],GcmBezBreTo[4]);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GzmClockBreFr[4] <> 0T) and (GzmClockBreTo[4] <> 0T) then begin
          GimValBre[4] := GuStdServices.TvTimeDiff(GzmClockBreFr[4],GcmBezBreFr[4],
            GzmClockBreTo[4],GcmBezBreTo[4]);
        end;
        */
        //end;
    }

    var
        GzmClockBreFr: array[4] of Time;

    var
        GzmClockBreTo: array[4] of Time;


        //Unsupported feature: Code Modification on "Def(PROCEDURE 1)".

        //procedure Def();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GcBreakObj1 := PcBreakObj1;
        GcBreakObj2 := PcBreakObj2;
        GcBreakObj3 := PcBreakObj3;
        #4..11
        GbBreakThrou4 := PbBreakDurch4;
        GbBreBalDea := PbBreSalDea;
        for LiI := 1 to 4 do begin
          GzmClocBreFr[LiI] := PzmClocBreFr[LiI];
          GcmBezBreFr[LiI] := PcmBezBreFr[LiI];
          GzmClocBreTo[LiI] := PzmClocBreTo[LiI];
          GcmBezBreTo[LiI] := PcmBezBreTo[LiI];
          GimValBre[LiI] := PimValBre[LiI];
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14
          GzmClockBreFr[LiI] := PzmClockBreFr[LiI];
          GcmBezBreFr[LiI] := PcmBezBreFr[LiI];
          GzmClockBreTo[LiI] := PzmClockBreTo[LiI];
        #18..20
        */
        //end;


        //Unsupported feature: Code Modification on "Back(PROCEDURE 2)".

        //procedure Back();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        BcBreakObj1 := GcBreakObj1;
        BcBreakObj2 := GcBreakObj2;
        BcBreakObj3 := GcBreakObj3;
        #4..11
        BbBreakThrou4 := GbBreakThrou4;
        BbBreBalDea := GbBreBalDea;
        for LiI := 1 to 4 do begin
          BzmClocBreFr[LiI] := GzmClocBreFr[LiI];
          BcmBezBreFr[LiI] := GcmBezBreFr[LiI];
          BzmClocBreTo[LiI] := GzmClocBreTo[LiI];
          BcmBezBreTo[LiI] := GcmBezBreTo[LiI];
          BimValBre[LiI] := GimValBre[LiI];
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14
          BzmClockBreFr[LiI] := GzmClockBreFr[LiI];
          BcmBezBreFr[LiI] := GcmBezBreFr[LiI];
          BzmClockBreTo[LiI] := GzmClockBreTo[LiI];
        #18..20
        */
        //end;

        //Unsupported feature: Property Modification (Name) on "Def(PROCEDURE 1).PzmClocBreFr(Parameter 1113500013)".


        //Unsupported feature: Property Modification (Name) on "Def(PROCEDURE 1).PzmClocBreTo(Parameter 1113500015)".


        //Unsupported feature: Property Modification (Name) on "Back(PROCEDURE 2).BzmClocBreFr(Parameter 1113500013)".


        //Unsupported feature: Property Modification (Name) on "Back(PROCEDURE 2).BzmClocBreTo(Parameter 1113500015)".

}

