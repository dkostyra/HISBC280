pageextension 50488 HISpageextension50488 extends "Soft-Terminal List Sub/T"
{
    layout
    {
        modify("Current Date")
        {
            ApplicationArea = All;
        }
        modify(Weekday)
        {

            //Unsupported feature: Property Modification (ImplicitType) on "Weekday(Control 1113500055)".

            ApplicationArea = All;
        }
        modify("Coming Clocking Original")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[1];
        }
        modify("Coming Clocking Actual")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[2];
        }
        modify("Coming Source")
        {
            ApplicationArea = All;
        }
        modify("Leaving Clocking Original")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[3];
        }
        modify("Leaving Clocking Actual")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[4];
        }
        modify("Leaving Source")
        {
            ApplicationArea = All;
        }
        modify("Errand Clocking Original")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[5];
        }
        modify("Errand Source")
        {
            ApplicationArea = All;
        }
        modify("Department Clocking Original")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[6];
        }
        modify("Department Source")
        {
            ApplicationArea = All;
        }
        modify("Department Entry")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[7];
        }
        modify("Break Clocking Original")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[8];
        }
        modify("Break Source")
        {
            ApplicationArea = All;
        }
        modify("Access Clocking Original")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[9];
        }
        modify("Access Source")
        {
            ApplicationArea = All;
        }
        modify("Info Clocking Original")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[10];
        }
        modify("Info Source")
        {
            ApplicationArea = All;
        }
        modify("Info Entry")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[11];
        }
        modify("TA Descr. Info Entry")
        {
            ApplicationArea = All;
        }
        modify("Order Begin Clock. Orig.")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[12];
        }
        modify("Order Begin Entry")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[13];
        }
        modify("Task Begin Entry")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[14];
        }
        modify("Dimension 1 Begin Entry")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[15];
        }
        modify("Dimension 2 Begin Entry")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[16];
        }
        modify("Dimension 3 Begin Entry")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[17];
        }
        modify("Dimension 4 Begin Entry")
        {
            ApplicationArea = All;
            CaptionClass = '3,' + GtmCodeCaption[18];
        }
        modify("Order Begin Clock. Orig. PAR")
        {
            ApplicationArea = All;
        }
        modify("Order Begin Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Task Begin Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Dimension 1 Begin Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Dimension 2 Begin Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Dimension 3 Begin Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Dimension 4 Begin Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Order End Clock. Orig. PAR")
        {
            ApplicationArea = All;
        }
        modify("Order End Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Task End Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Dimension 1 End Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Dimension 2 End Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Dimension 3 End Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Dimension 4 End Entry PAR")
        {
            ApplicationArea = All;
        }
        modify("Order Quantity Entry")
        {
            ApplicationArea = All;
        }
        modify("Task Quantity Entry")
        {
            ApplicationArea = All;
        }
        modify("Dimension 1 Quantity Entry")
        {
            ApplicationArea = All;
        }
        modify("Dimension 2 Quantity Entry")
        {
            ApplicationArea = All;
        }
        modify("Dimension 3 Quantity Entry")
        {
            ApplicationArea = All;
        }
        modify("Dimension 4 Quantity Entry")
        {
            ApplicationArea = All;
        }
        modify(Quantity)
        {
            ApplicationArea = All;
        }
        modify("Target Time")
        {
            ApplicationArea = All;
        }
        modify(Present)
        {
            ApplicationArea = All;
        }
        modify(Balance)
        {
            ApplicationArea = All;
        }
        modify("Absent Day")
        {
            ApplicationArea = All;
        }
        modify("Value Car. Fwd.")
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500001)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GtmCodeCaption: array[18] of Text[50];


        //Unsupported feature: Code Modification on "OnInit".

        //trigger OnInit()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GbComOrigVisible := true;
        GbComActVisible := true;
        GbComSourVisible := true;
        #4..65
          GbD3EndInpPARVisible := false;
          GbD4EndInpPARVisible := false;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        TitleInit;
        #1..68
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup.Get('1');
        GrSetup2.Get('1');
        GbComOrigVisible := true;
        GbComActVisible := true;
        GbComSourVisible := true;
        #6..380
          end;
        end;

        if Find('+') then;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrSetup.Get('1');
        GrSetup2.Get('1');
        TitleDefault;
        #3..383
        if FindLast then;
        */
        //end;

    procedure TitleInit()
    var
        LiI: Integer;
    begin
        for LiI := 1 to ArrayLen(GtmCodeCaption) do begin
            GtmCodeCaption[LiI] := SetColumnCaption('.');
        end;
    end;

    procedure TitleDefault()
    begin
        if GrSetup2."TP/Default Text Com. Orig" <> '' then begin
            GtmCodeCaption[1] := SetColumnCaption(GrSetup2."TP/Default Text Com. Orig");
        end else begin
            GtmCodeCaption[1] := SetColumnCaption(Rec.FieldCaption(Rec."Coming Clocking Original"));
        end;
        if GrSetup2."TP/Default Text Com. Act." <> '' then begin
            GtmCodeCaption[2] := SetColumnCaption(GrSetup2."TP/Default Text Com. Act.");
        end else begin
            GtmCodeCaption[2] := SetColumnCaption(Rec.FieldCaption(Rec."Coming Clocking Actual"));
        end;
        if GrSetup2."TP/Default Text Leav. Orig" <> '' then begin
            GtmCodeCaption[3] := SetColumnCaption(GrSetup2."TP/Default Text Leav. Orig");
        end else begin
            GtmCodeCaption[3] := SetColumnCaption(Rec.FieldCaption(Rec."Leaving Clocking Original"));
        end;
        if GrSetup2."TP/Default Text Leav. Act." <> '' then begin
            GtmCodeCaption[4] := SetColumnCaption(GrSetup2."TP/Default Text Leav. Act.");
        end else begin
            GtmCodeCaption[4] := SetColumnCaption(Rec.FieldCaption(Rec."Leaving Clocking Actual"));
        end;
        if GrSetup2."TP/Default Text Err. Orig" <> '' then begin
            GtmCodeCaption[5] := SetColumnCaption(GrSetup2."TP/Default Text Err. Orig");
        end else begin
            GtmCodeCaption[5] := SetColumnCaption(Rec.FieldCaption(Rec."Errand Clocking Original"));
        end;
        if GrSetup2."TP/Default Text Dep. Orig" <> '' then begin
            GtmCodeCaption[6] := SetColumnCaption(GrSetup2."TP/Default Text Dep. Orig");
        end else begin
            GtmCodeCaption[6] := SetColumnCaption(Rec.FieldCaption(Rec."Department Clocking Original"));
        end;
        if GrSetup2."TP/Default Text Dep. Entry" <> '' then begin
            GtmCodeCaption[7] := SetColumnCaption(GrSetup2."TP/Default Text Dep. Entry");
        end else begin
            GtmCodeCaption[7] := SetColumnCaption(Rec.FieldCaption(Rec."Department Entry"));
        end;
        if GrSetup2."TP/Default Text Bre. Orig" <> '' then begin
            GtmCodeCaption[8] := SetColumnCaption(GrSetup2."TP/Default Text Bre. Orig");
        end else begin
            GtmCodeCaption[8] := SetColumnCaption(Rec.FieldCaption(Rec."Break Clocking Original"));
        end;
        if GrSetup2."TP/Default Text Acc. Orig" <> '' then begin
            GtmCodeCaption[9] := SetColumnCaption(GrSetup2."TP/Default Text Acc. Orig");
        end else begin
            GtmCodeCaption[9] := SetColumnCaption(Rec.FieldCaption(Rec."Access Clocking Original"));
        end;
        if GrSetup2."TP/Default Text Inf. Orig" <> '' then begin
            GtmCodeCaption[10] := SetColumnCaption(GrSetup2."TP/Default Text Inf. Orig");
        end else begin
            GtmCodeCaption[10] := SetColumnCaption(Rec.FieldCaption(Rec."Info Clocking Original"));
        end;
        if GrSetup2."TP/Default Text Inf. Entry" <> '' then begin
            GtmCodeCaption[11] := SetColumnCaption(GrSetup2."TP/Default Text Inf. Entry");
        end else begin
            GtmCodeCaption[11] := SetColumnCaption(Rec.FieldCaption(Rec."TA Descr. Info Entry"));
        end;
        if GrSetup2."TP/Default Text Ord. Orig" <> '' then begin
            GtmCodeCaption[12] := SetColumnCaption(GrSetup2."TP/Default Text Ord. Orig");
        end else begin
            GtmCodeCaption[12] := SetColumnCaption(Rec.FieldCaption(Rec."Order Begin Clock. Orig."));
        end;
        if GrSetup2."TP/Default Text Order" <> '' then begin
            GtmCodeCaption[13] := SetColumnCaption(GrSetup2."TP/Default Text Order");
        end else begin
            GtmCodeCaption[13] := SetColumnCaption(Rec.FieldCaption(Rec."Order Begin Entry"));
        end;
        if GrSetup2."TP/Default Text Task" <> '' then begin
            GtmCodeCaption[14] := SetColumnCaption(GrSetup2."TP/Default Text Task");
        end else begin
            GtmCodeCaption[14] := SetColumnCaption(Rec.FieldCaption(Rec."Task Begin Entry"));
        end;
        if GrSetup2."TP/Default Text Dim.1" <> '' then begin
            GtmCodeCaption[15] := SetColumnCaption(GrSetup2."TP/Default Text Dim.1");
        end else begin
            GtmCodeCaption[15] := SetColumnCaption(Rec.FieldCaption(Rec."Dimension 1 Begin Entry"));
        end;
        if GrSetup2."TP/Default Text Dim.2" <> '' then begin
            GtmCodeCaption[16] := SetColumnCaption(GrSetup2."TP/Default Text Dim.2");
        end else begin
            GtmCodeCaption[16] := SetColumnCaption(Rec.FieldCaption(Rec."Dimension 2 Begin Entry"));
        end;
        if GrSetup2."TP/Default Text Dim.3" <> '' then begin
            GtmCodeCaption[17] := SetColumnCaption(GrSetup2."TP/Default Text Dim.3");
        end else begin
            GtmCodeCaption[17] := SetColumnCaption(Rec.FieldCaption(Rec."Dimension 3 Begin Entry"));
        end;
        if GrSetup2."TP/Default Text Dim.4" <> '' then begin
            GtmCodeCaption[18] := SetColumnCaption(GrSetup2."TP/Default Text Dim.4");
        end else begin
            GtmCodeCaption[18] := SetColumnCaption(Rec.FieldCaption(Rec."Dimension 4 Begin Entry"));
        end;
    end;

    procedure SetColumnCaption(PtText: Text[50]): Text[50]
    begin
        if PtText = '' then begin
            PtText := '.';
        end;

        exit(PtText);
    end;
}

