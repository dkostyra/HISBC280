pageextension 50438 HISpageextension50438 extends "TP.Roundings/T"
{

    //Unsupported feature: Property Modification (PageType) on ""TP.Roundings/T"(Page 5056407)".

    layout
    {
        modify(GcRoundGroup)
        {
            ApplicationArea = All;
        }
        modify(GcRObjDea1)
        {
            ApplicationArea = All;
        }
        modify(GcRObjDea2)
        {
            ApplicationArea = All;
        }
        modify(GcRObjDea3)
        {
            ApplicationArea = All;
        }
        modify(GcRObjDea4)
        {
            ApplicationArea = All;
        }
        modify(GbRObjActiv)
        {
            ApplicationArea = All;
        }
        modify(GcRObjActiv1)
        {
            ApplicationArea = All;
        }
        modify(GcRObjActiv2)
        {
            ApplicationArea = All;
        }
        modify(GcRObjActiv3)
        {
            ApplicationArea = All;
        }
        modify(GcRObjActiv4)
        {
            ApplicationArea = All;
        }
        modify(GcRObjActiv5)
        {
            ApplicationArea = All;
        }
        modify(GcRObjActiv6)
        {
            ApplicationArea = All;
        }
        modify(GcRObjActiv7)
        {
            ApplicationArea = All;
        }
        modify(GcRObjActiv8)
        {
            ApplicationArea = All;
        }
        modify(GcRObjActiv9)
        {
            ApplicationArea = All;
        }
        modify(GcRObjActiv10)
        {
            ApplicationArea = All;
        }
        modify(GcDObjRoundgroup)
        {
            ApplicationArea = All;
        }
        modify(GcRoundGroupActiv)
        {
            ApplicationArea = All;
        }
        modify("GcmRoundObj[1]")
        {
            ApplicationArea = All;
        }
        modify("GcmRoundObj[2]")
        {
            ApplicationArea = All;
        }
        modify("GcmRoundObj[3]")
        {
            ApplicationArea = All;
        }
        modify("GcmRoundObj[4]")
        {
            ApplicationArea = All;
        }
        modify("GcmRoundObj[5]")
        {
            ApplicationArea = All;
        }
        modify("GcmRoundObj[6]")
        {
            ApplicationArea = All;
        }
        modify("GcmRoundObj[7]")
        {
            ApplicationArea = All;
        }
        modify("GcmRoundObj[8]")
        {
            ApplicationArea = All;
        }
        modify("GcmRoundObj[9]")
        {
            ApplicationArea = All;
        }
        modify("GcmRoundObj[10]")
        {
            ApplicationArea = All;
        }
        addfirst(General)
        {
            field("<GbTotalRoundDea>"; GbTotalRoundDea)
            {
                ApplicationArea = All;
                Caption = 'Total Rounding Inactive';
            }
        }
    }

    var
        GbTotalRoundDea: Boolean;

        //Unsupported feature: Parameter Insertion (Parameter: PbTotalRoundDea) (ParameterCollection) on "Def(PROCEDURE 1)".



        //Unsupported feature: Code Modification on "Def(PROCEDURE 1)".

        //procedure Def();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GcRoundGroup := PcRoundGroup;
        GcDObjRoundgroup := PcDObjRoundGroup;
        GcRoundGroupActiv := PcRoundGroupActiv;
        #4..7
        GcRObjDea2 := PcRObjDea2;
        GcRObjDea3 := PcRObjDea3;
        GcRObjDea4 := PcRObjDea4;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GbTotalRoundDea := PbTotalRoundDea;
        #1..10
        */
        //end;

        //Unsupported feature: Parameter Insertion (Parameter: BbTotalRoundDea) (ParameterCollection) on "Back(PROCEDURE 2)".



        //Unsupported feature: Code Modification on "Back(PROCEDURE 2)".

        //procedure Back();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        BcRoundGroup := GcRoundGroup;
        BcDObjRoundGroup := GcDObjRoundgroup;
        BcRoundGroupActiv := GcRoundGroupActiv;
        #4..7
        BcRObjDea2 := GcRObjDea2;
        BcRObjDea3 := GcRObjDea3;
        BcRObjDea4 := GcRObjDea4;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        BbTotalRoundDea := GbTotalRoundDea;
        #1..10
        */
        //end;
}

