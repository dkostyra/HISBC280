pageextension 50443 HISpageextension50443 extends "TP.Preprocessing/T"
{

    //Unsupported feature: Property Modification (PageType) on ""TP.Preprocessing/T"(Page 5056412)".

    layout
    {
        modify(GdDatLastPP)
        {
            ApplicationArea = All;
        }
        modify(GdDvStdFrDat)
        {
            ApplicationArea = All;
        }
        modify(GdDvStdToDat)
        {
            ApplicationArea = All;
        }
        modify(GbPPunfinished)
        {
            ApplicationArea = All;
        }
        modify(GbPPdeviating)
        {
            ApplicationArea = All;
        }
        modify(GbPPOK)
        {
            ApplicationArea = All;
        }
        modify(GbPPprocessed)
        {
            ApplicationArea = All;
        }
        modify(GbPPmanual)
        {
            ApplicationArea = All;
        }
        modify(GbPPwoUpdate)
        {
            ApplicationArea = All;
        }
        modify(GbTerminalClock)
        {
            ApplicationArea = All;
        }
        modify(GbProcessingToday)
        {
            ApplicationArea = All;
        }
        modify(GidResBuchBlatt)
        {

            //Unsupported feature: Property Modification (Name) on "GidResBuchBlatt(Control 7)".

            Caption = 'Processing Services Fasttrack';

            //Unsupported feature: Property Modification (SourceExpr) on "GidResBuchBlatt(Control 7)".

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
        modify(GbFilterMon)
        {
            ApplicationArea = All;
        }
        modify(GbFilterTues)
        {
            ApplicationArea = All;
        }
        modify(GbFilterWednes)
        {
            ApplicationArea = All;
        }
        modify(GbFilterThurs)
        {
            ApplicationArea = All;
        }
        modify(GbFilterFri)
        {
            ApplicationArea = All;
        }
        modify(GbFilterSatur)
        {
            ApplicationArea = All;
        }
        modify(GbFilterSun)
        {
            ApplicationArea = All;
        }
        modify(GidResBuchBlatt)
        {
            Visible = false;
        }

        //Unsupported feature: Property Deletion (Visible) on "GidResBuchBlatt(Control 7)".


        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 1113500017).OnLookup".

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


        //Unsupported feature: Code Modification on "GbFilterMon(Control 1113500006).OnLookup".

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

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GbPPFasttrack: Boolean;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup.Get('1');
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

        GrSetup.Get('1');
        */
        //end;


        //Unsupported feature: Code Modification on "Def(PROCEDURE 1)".

        //procedure Def();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrSetup.Get('1');
        GdDatLastPP := PdDatLastPP;
        GdDvStdFrDat := PdDvHrsFrDat;
        #4..9
        GbPPwoUpdate := PbPPwoUpdate;
        GbTerminalClock := PbTerminalClock;
        GbProcessingToday := PbProcessingToday;
        GbResJournal := PbResJournal;
        if not GrSetup."TP/Fill Resources autom." then begin
          GidResJournalVisible := false;
        end;
        if GrSetup."TP/PP blocked current Day" then begin
          if GdDvStdFrDat >= Today then begin
            GdDvStdFrDat := Today - 1;
          end;
          if GdDvStdToDat >= Today then begin
            GdDvStdToDat := Today - 1;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..12
        GbPPFasttrack := PbPPFasttrack;
        #17..24
        */
        //end;


        //Unsupported feature: Code Modification on "Back(PROCEDURE 2)".

        //procedure Back();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        BdDatLastPP := GdDatLastPP;
        BdDvStdFrDat := GdDvStdFrDat;
        BdDvStdToDat := GdDvStdToDat;
        #4..8
        BbPPwoUpdate := GbPPwoUpdate;
        BbTerminalClock := GbTerminalClock;
        BbProcToday := GbProcessingToday;
        BbResJournal := GbResJournal;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11
        BbPPFasttrack := GbPPFasttrack;
        */
        //end;

        //Unsupported feature: Property Modification (Name) on "Def(PROCEDURE 1).PbResJournal(Parameter 1113500011)".


        //Unsupported feature: Property Modification (Name) on "Back(PROCEDURE 2).BbResJournal(Parameter 1113500011)".

}

