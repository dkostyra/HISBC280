pageextension 50480 HISpageextension50480 extends "Soft-Terminal/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Soft-Terminal/T"(Page 5056709)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Soft-Terminal/T"(Page 5056709)".

    layout
    {
        modify(Dummy)
        {
            ApplicationArea = All;
        }
    }
    actions
    {
        modify(BtnComing)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnLeaving)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnErrand)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnBreak)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnEmplInfo)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnEmplFile)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnProject)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnMakeAppl)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnApprAppl)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnTCMakeAppl)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnTCApprAppl)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnChangePW)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify(BtnPerformanceAssessment)
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }

        //Unsupported feature: Code Modification on "BtnComing(Action 265).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GoClock := GoClock::Kom;
        Clear(GfSoftTermCloc);
        GfSoftTermCloc.Parameter(GcEmplNo,GoClock);
        GfSoftTermCloc.LookupMode(true);
        GfSoftTermCloc.RunModal;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GoClock := GoClock::Kom;
        Clear(GfSoftTermClock);
        GfSoftTermClock.Parameter(GcEmplNo,GoClock);
        GfSoftTermClock.LookupMode(true);
        GfSoftTermClock.RunModal;
        */
        //end;


        //Unsupported feature: Code Modification on "BtnLeaving(Action 1113500000).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GoClock := GoClock::Geh;
        Clear(GfSoftTermCloc);
        GfSoftTermCloc.Parameter(GcEmplNo,GoClock);
        GfSoftTermCloc.LookupMode(true);
        GfSoftTermCloc.RunModal;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GoClock := GoClock::Geh;
        Clear(GfSoftTermClock);
        GfSoftTermClock.Parameter(GcEmplNo,GoClock);
        GfSoftTermClock.LookupMode(true);
        GfSoftTermClock.RunModal;
        */
        //end;


        //Unsupported feature: Code Modification on "BtnErrand(Action 1113500002).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GoClock := GoClock::Die;
        Clear(GfSoftTermCloc);
        GfSoftTermCloc.Parameter(GcEmplNo,GoClock);
        GfSoftTermCloc.LookupMode(true);
        GfSoftTermCloc.RunModal;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GoClock := GoClock::Die;
        Clear(GfSoftTermClock);
        GfSoftTermClock.Parameter(GcEmplNo,GoClock);
        GfSoftTermClock.LookupMode(true);
        GfSoftTermClock.RunModal;
        */
        //end;


        //Unsupported feature: Code Modification on "BtnBreak(Action 1113500003).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GoClock := GoClock::Pau;
        Clear(GfSoftTermCloc);
        GfSoftTermCloc.Parameter(GcEmplNo,GoClock);
        GfSoftTermCloc.LookupMode(true);
        GfSoftTermCloc.RunModal;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GoClock := GoClock::Pau;
        Clear(GfSoftTermClock);
        GfSoftTermClock.Parameter(GcEmplNo,GoClock);
        GfSoftTermClock.LookupMode(true);
        GfSoftTermClock.RunModal;
        */
        //end;


        //Unsupported feature: Code Modification on "BtnEmplInfo(Action 1113500004).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcEmplNo <> '' then begin
          Clear(GfSoftTermList);
          GfSoftTermList.SetTableView(GrEmployee);
          GfSoftTermCloc.LookupMode(true);
          GfSoftTermList.RunModal;
        end else begin
          GoClock := GoClock::"P.Info";
          Clear(GfSoftTermCloc);
          GfSoftTermCloc.Parameter(GcEmplNo,GoClock);
          GfSoftTermCloc.LookupMode(true);
          GfSoftTermCloc.RunModal;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GcEmplNo <> '') and not GbPassEdit then begin
          Clear(GfSoftTermList);
          GfSoftTermList.SetTableView(GrEmployee);
          GfSoftTermClock.LookupMode(true);
        #5..7
          Clear(GfSoftTermClock);
          GfSoftTermClock.Parameter(GcEmplNo,GoClock);
          GfSoftTermClock.LookupMode(true);
          GfSoftTermClock.RunModal;
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "BtnEmplFile(Action 1113500008).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcEmplNo <> '' then begin
          if GcEmplNo <> '' then begin
            Clear(GfEmployeeFile);
            GfEmployeeFile.Def(GcEmplNo,true);
            GfSoftTermCloc.LookupMode(true);
            GfEmployeeFile.RunModal;
          end;
        end else begin
          GoClock := GoClock::"P.Akte";
          Clear(GfSoftTermCloc);
          GfSoftTermCloc.Parameter(GcEmplNo,GoClock);
          GfSoftTermCloc.LookupMode(true);
          GfSoftTermCloc.RunModal;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GcEmplNo <> '') and not GbPassEdit then begin
          Clear(GfEmployeeFile);
          GfEmployeeFile.Def(GcEmplNo,true);
          GfSoftTermClock.LookupMode(true);
          GfEmployeeFile.RunModal;
        end else begin
          GoClock := GoClock::"P.Akte";
          Clear(GfSoftTermClock);
          GfSoftTermClock.Parameter(GcEmplNo,GoClock);
          GfSoftTermClock.LookupMode(true);
          GfSoftTermClock.RunModal;
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "BtnMakeAppl(Action 1113500005).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcEmplNo <> '' then begin
          Clear(GfADApplMakeList);
          GfADApplMakeList.Def(GcEmplNo);
          GfADApplMakeList.RunModal;
        end else begin
          GoClock := GoClock::"Antr.stellen";
          Clear(GfSoftTermCloc);
          GfSoftTermCloc.Parameter(GcEmplNo,GoClock);
          GfSoftTermCloc.LookupMode(true);
          GfSoftTermCloc.RunModal;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GcEmplNo <> '') and not GbPassEdit then begin
        #2..6
          Clear(GfSoftTermClock);
          GfSoftTermClock.Parameter(GcEmplNo,GoClock);
          GfSoftTermClock.LookupMode(true);
          GfSoftTermClock.RunModal;
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "BtnApprAppl(Action 1113500006).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcEmplNo <> '' then begin
          Clear(GfADApplApproveList);
          GfADApplApproveList.Def(GcEmplNo);
          GfSoftTermCloc.LookupMode(true);
          GfADApplApproveList.RunModal;
        end else begin
          GoClock := GoClock::"Antr.genehmigen";
          Clear(GfSoftTermCloc);
          GfSoftTermCloc.Parameter(GcEmplNo,GoClock);
          GfSoftTermCloc.LookupMode(true);
          GfSoftTermCloc.RunModal;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GcEmplNo <> '') and not GbPassEdit then begin
          Clear(GfADApplApproveList);
          GfADApplApproveList.Def(GcEmplNo);
          GfSoftTermClock.LookupMode(true);
        #5..7
          Clear(GfSoftTermClock);
          GfSoftTermClock.Parameter(GcEmplNo,GoClock);
          GfSoftTermClock.LookupMode(true);
          GfSoftTermClock.RunModal;
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "BtnTCMakeAppl(Action 1000000002).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcEmplNo <> '' then begin
          Clear(GfTCApplMakeList);
          GfTCApplMakeList.Def(GcEmplNo);
          GfTCApplMakeList.RunModal;
        end else begin
          GoClock := GoClock::"ZK.beantragen";
          Clear(GfSoftTermCloc);
          GfSoftTermCloc.Parameter(GcEmplNo,GoClock);
          GfSoftTermCloc.LookupMode(true);
          GfSoftTermCloc.RunModal;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GcEmplNo <> '') and not GbPassEdit then begin
        #2..6
          Clear(GfSoftTermClock);
          GfSoftTermClock.Parameter(GcEmplNo,GoClock);
          GfSoftTermClock.LookupMode(true);
          GfSoftTermClock.RunModal;
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "BtnTCApprAppl(Action 1000000001).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcEmplNo <> '' then begin
          Clear(GfTCApplApproveList);
          GfTCApplApproveList.Def(GcEmplNo);
          GfTCApplApproveList.RunModal;
        end else begin
          GoClock := GoClock::"Zk.genehmigen";
          Clear(GfSoftTermCloc);
          GfSoftTermCloc.Parameter(GcEmplNo,GoClock);
          GfSoftTermCloc.LookupMode(true);
          GfSoftTermCloc.RunModal;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        if (GcEmplNo <> '') and not GbPassEdit then begin
        #2..6
          Clear(GfSoftTermClock);
          GfSoftTermClock.Parameter(GcEmplNo,GoClock);
          GfSoftTermClock.LookupMode(true);
          GfSoftTermClock.RunModal;
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "BtnChangePW(Action 1113500007).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GoClock := GoClock::"Pass.ändern";
        Clear(GfSoftTermPassChange);
        GfSoftTermPassChange.Parameter(GcEmplNo,GoClock);
        GfSoftTermCloc.LookupMode(true);
        GfSoftTermPassChange.RunModal;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        GfSoftTermPassChange.LookupMode(true);
        GfSoftTermPassChange.RunModal;
        */
        //end;
        addafter(BtnBreak)
        {
            action(HISBtnAbsence)
            {
                ApplicationArea = All;
                Caption = 'Absence';
                Enabled = GbPermissionEnabled;
                Image = WorkCenterAbsence;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Visible = GbAbsenceActive;

                trigger OnAction()
                var
                    LdFrDate: Date;
                    LdToDate: Date;
                begin
                    GoClock := GoClock::Abw;
                    Clear(GfSoftTermAbs);
                    GfSoftTermAbs.Parameter(GcEmplNo, GoClock);
                    GfSoftTermAbs.LookupMode(true);
                    GfSoftTermAbs.RunModal;
                end;
            }
        }
        addafter(BtnTCApprAppl)
        {
            action("HISEdit Replacement by")
            {
                Caption = 'Edit Replacement by';
                Image = Replan;
                RunObject = Page "aWF - Time of Absence Edit";
            }
        }
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500008)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.

    var
        GfSoftTermClock: Page "Soft-Terminal Clockings/T";
        GfSoftTermAbs: Page "Soft-Terminal Absence/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        [InDataSet]
        GbAbsenceActive: Boolean;

    var
        GbPassEdit: Boolean;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuStdServices.TvUserAccessCheck('F5056365');

        GrSetup.Get('1');
        GrSetup2.Get('1');

        GbComingActive := not GrSetup."CC/Soft Term. Coming Inactive";
        GbLeavingActive := not GrSetup."CC/Soft Term. Leaving Inactive";
        GbErrandActive := not GrSetup."CC/Soft Term. Errand Inactive";
        GbBreakActive := not GrSetup."CC/Soft Term. Break Inactive";
        GbEmplInfoActive := not GrSetup."CC/Soft Term. P. Info Inactive";
        GbEmplFileActive := not GrSetup."CC/Soft Term. P. File Inactive";
        GbCreateApplActive := not GrSetup."CC/Soft Term. Mk.Vac.Appl.ina.";
        #13..25
              GbLeavingActive := not GrUserLine."CC/Soft Term. Leaving Inactive";
              GbErrandActive := not GrUserLine."CC/Soft Term. Errand Inactive";
              GbBreakActive := not GrUserLine."CC/Soft Term. Break Inactive";
              GbEmplInfoActive := not GrUserLine."CC/Soft Term. P. Info Inactive";
              GbEmplFileActive := not GrUserLine."CC/Soft Term. P. File Inactive";
              GbCreateApplActive := not GrUserLine."CC/Soft Term. Mk.Vac.Appl.ina.";
        #32..44
            GcEmplNo := GrEmployee."No.";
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
        #2..9
        GbAbsenceActive := GrSetup2."CC/ST Absence Pos1-21" > 0;
        #10..28
              GbAbsenceActive := GrUserLine."CC/ST Absence Pos1-21" > 0;
        #29..47

        GbPassEdit := false;
        if GrSetup2."CC/Soft Term. Password+User ID" then begin
          GbPassEdit := true;
        end;
        */
        //end;
}

