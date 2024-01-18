pageextension 50517 HISpageextension50517 extends "CockpitOpenEntriesTime/TM"
{
    layout
    {
        modify("<Pers-Nr.>")
        {
            ApplicationArea = All;
        }
        modify("Longtext 1")
        {
            ApplicationArea = All;
        }
        modify("Date 1")
        {
            ApplicationArea = All;
        }
        modify("Longtext 2")
        {
            ApplicationArea = All;
        }
        modify("Remark 1")
        {
            ApplicationArea = All;
        }
        modify("Remark 2")
        {
            ApplicationArea = All;
        }
        modify("Boolean 1")
        {
            ApplicationArea = All;
        }
    }

    //Unsupported feature: Property Modification (Subtype) on "GfTimeProcessing(Variable 1113500000)".

    //var
    //>>>> ORIGINAL VALUE:
    //GfTimeProcessing : "Time Processing/T .NET";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GfTimeProcessing : "Time Processing/T JS";
    //Variable type has not been exported.

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GtClockStat: Text[30];


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuStdServices.TvUserAccessCheck('F5056381');

        GrSetup.Get('1');
        GrSetupTM.Get('1');

        if GrSetup."GE/Number Days Open Entries" > 0 then begin
          GdFrDate := Today - GrSetup."GE/Number Days Open Entries";
        #8..12
          GbDeviating := true;
          VarRecCreate;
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

        GrSetup.Get('1');
        if not GrSetupTM.Get('1') then begin
          GrSetupTM.Init;
          GrSetupTM."No." := '1';
          GrSetupTM.Insert;
        end;
        #5..15
        */
        //end;


        //Unsupported feature: Code Modification on "VarRecCreate(PROCEDURE 3)".

        //procedure VarRecCreate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GwWindowVarRec.Open(TgField001 + TgField002);

        GvVarRec.Reset;
        if GvVarRec.Find('-') then begin
          repeat
            GvVarRec.DeleteAll;
          until GvVarRec.Next = 0;
        end;

        GiRecCount := 100000;
        #11..67
              GrTimePlan.SetRange(GrTimePlan."Current Date",LdFrDate,LdToDate);
              if GrTimePlan.Find('-') then begin
                repeat
                  GtClocStat := '';
                  if (GbUnfinished = true) and
                     (GrTimePlan."TP/Clocking Status" = GrTimePlan."TP/Clocking Status"::Unfinished) then begin
                    GtClocStat := TgField003;
                  end;
                  if (GbDeviating = true) and
                     (GrTimePlan."TP/Clocking Status" = GrTimePlan."TP/Clocking Status"::Deviating) then begin
                    GtClocStat := TgField004;
                  end;
                  if (GbOK = true) and
                     (GrTimePlan."TP/Clocking Status" = GrTimePlan."TP/Clocking Status"::OK) then begin
                    GtClocStat := TgField005;
                  end;
                  if (GbProcessed = true) and
                     (GrTimePlan."TP/Clocking Status" = GrTimePlan."TP/Clocking Status"::Processed) then begin
                    GtClocStat := TgField006;
                  end;
                  if (GbManual = true) and
                     (GrTimePlan."TP/Clocking Status" = GrTimePlan."TP/Clocking Status"::Manual) then begin
                    GtClocStat := TgField007;
                  end;
                  if ((GtClocStat <> '') and (GrTimePlan."TP/Cause of Deviation" <> '') and (GbDevCause = true)) or
                     ((GtClocStat <> '') and (GbDevCause = false)) then begin
                    if (GbUnfinished = true) and
                       (GrTimePlan."TP/Clocking Status" = GrTimePlan."TP/Clocking Status"::Unfinished) then begin
                      GiNumUnfDev := GiNumUnfDev + 1;
        #97..105
                    GvVarRec."Code 2" := GrEmployee."No.";
                    GvVarRec."Longtext 1" := GrEmployee.Name;
                    GvVarRec."Date 1" := GrTimePlan."Current Date";
                    GvVarRec."Longtext 2" := GtClocStat;
                    GvVarRec."Remark 1" := GrTimePlan."TP/Cause of Deviation";
                    GvVarRec."Remark 2" := GrTimePlan."TP/Remark";
                    GvVarRec.Modify;
        #113..117
        end;
        GvVarRec.Find('-');
        GwWindowVarRec.Close();
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
          GvVarRec.DeleteAll;
        #8..70
                  GtClockStat := '';
                  if (GbUnfinished = true) and
                     (GrTimePlan."TP/Clocking Status" = GrTimePlan."TP/Clocking Status"::Unfinished) then begin
                    GtClockStat := TgField003;
        #75..77
                    GtClockStat := TgField004;
        #79..81
                    GtClockStat := TgField005;
        #83..85
                    GtClockStat := TgField006;
        #87..89
                    GtClockStat := TgField007;
                  end;
                  if ((GtClockStat <> '') and (GrTimePlan."TP/Cause of Deviation" <> '') and (GbDevCause = true)) or
                     ((GtClockStat <> '') and (GbDevCause = false)) then begin
        #94..108
                    GvVarRec."Longtext 2" := GtClockStat;
        #110..120
        */
        //end;
}

