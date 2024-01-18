pageextension 50461 HISpageextension50461 extends "Table Initialization/T"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Table Initialization/T"(Page 5056505)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Table Initialization/T"(Page 5056505)".

    layout
    {
        modify(GcPassword)
        {
            Caption = 'Password General';
            ApplicationArea = All;
        }
        modify(GoFunction)
        {
            ApplicationArea = All;
        }
        modify(GtSourceCompany)
        {
            ApplicationArea = All;
        }
        modify(GtDestCompany)
        {
            ApplicationArea = All;
        }
        modify(GdFrDatePlan1)
        {
            ApplicationArea = All;
        }
        modify(GdToDatePlan1)
        {
            ApplicationArea = All;
        }
        modify(GdFrDateClockTableInit)
        {
            ApplicationArea = All;
        }
        modify(GdToDateClockTableInit)
        {
            ApplicationArea = All;
        }
        modify(GdFrDateEntryTableInit)
        {
            ApplicationArea = All;
        }
        modify(GdToDateEntryTableInit)
        {
            ApplicationArea = All;
        }
        modify(GcPasswordDV)
        {
            Caption = 'Data Default';
            ApplicationArea = All;
        }
        modify(GoEmplFieldDefault)
        {
            OptionCaption = ' ,E-No.->Ident-No.,Passw.No,Passw.Id,Del.Passw.,Ident-No.,Del.Ident-No.,Individual Property,Del.Individual Property,Name,Begin Plan Cont.,End Plan Cont.,Del.Init-Values,Vacation,Vacation Age/Years,Companies copy,Individual,Last Proc.';
            ApplicationArea = All;
        }
        modify(GoOrgFormDefault)
        {
            ApplicationArea = All;
        }
        modify(GcOrgValDefault)
        {
            ApplicationArea = All;
        }
        modify(GoOrgFormDescrDefault)
        {
            ApplicationArea = All;
        }
        modify(GoTimeAccDefault)
        {
            ApplicationArea = All;
        }
        modify(GcTASourceUnw)
        {
            ApplicationArea = All;
        }
        modify(GcTADestUnw)
        {
            ApplicationArea = All;
        }
        modify(GdBegPlanCont)
        {
            ApplicationArea = All;
        }
        modify(GdEndPlanCont)
        {
            ApplicationArea = All;
        }
        modify(GdLtztProc)
        {
            ApplicationArea = All;
        }
        modify(GcTimeObj)
        {
            ApplicationArea = All;
        }
        modify(GnVal)
        {
            ApplicationArea = All;
        }
        modify(GbBatchCarFwd)
        {
            ApplicationArea = All;
        }
        modify(GdBatchFrDatCarFwd)
        {
            ApplicationArea = All;
        }
        modify(GdFrDatePlan2)
        {
            ApplicationArea = All;
        }
        modify(GdToDatePlan2)
        {
            ApplicationArea = All;
        }
        modify(GbCASEProcedureDelete)
        {
            ApplicationArea = All;
        }
        modify(GbRoundDelete)
        {
            ApplicationArea = All;
        }
        modify(GbBreakDelete)
        {
            ApplicationArea = All;
        }
        modify(GbTimeAccMissDelete)
        {
            ApplicationArea = All;
        }
        modify(GbTimeGridMissDelete)
        {
            ApplicationArea = All;
        }
        modify(GbTimeAccOverDelete)
        {
            ApplicationArea = All;
        }
        modify(GbTimeGridOverDelete)
        {
            ApplicationArea = All;
        }
        modify(GbBackCalcDelete)
        {
            ApplicationArea = All;
        }
        modify(GoClockStatus)
        {
            ApplicationArea = All;
        }
        modify(GoIntegrationStatus)
        {
            ApplicationArea = All;
        }
        modify(GbGenerateAbsDayAndAnonymous)
        {
            ApplicationArea = All;
        }
        modify(GbDayObjShiftplanning)
        {
            ApplicationArea = All;
        }
        modify(GbStatusBackADA)
        {
            ApplicationArea = All;
        }
        modify(GbADApplCompress)
        {
            ApplicationArea = All;
        }
        modify(GbADApplSyncDivision)
        {
            ApplicationArea = All;
        }
        modify(GbMissTimeEntrySync)
        {
            ApplicationArea = All;
        }
        modify(GbCreateHistory)
        {
            ApplicationArea = All;
        }
        modify(GbWorkflowBack)
        {
            ApplicationArea = All;
        }
        modify(GbJobSchedulerInstall)
        {
            ApplicationArea = All;
        }
        modify(GbLogToComment)
        {
            ApplicationArea = All;
        }
        modify(GoAdaptTimeCardColumnType)
        {
            ApplicationArea = All;
        }
        modify(GcEmplNoForSoftTerminalPassword)
        {
            ApplicationArea = All;
        }
        modify(GtEmplSoftTerminalPassword)
        {
            Caption = 'Password Soft-Terminal';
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
        modify(GbInclInactive)
        {
            ApplicationArea = All;
        }
        modify(GiNumCompany)
        {
            ApplicationArea = All;
        }
        modify(GiNumTotal)
        {
            ApplicationArea = All;
        }
        modify(GiLicensedEmplCompany)
        {
            ApplicationArea = All;
        }
        modify(GiRemainingEmplCompany)
        {
            ApplicationArea = All;
        }
        modify(GbLicensedPepCompany)
        {
            ApplicationArea = All;
        }
        modify(GdLicensedToDateCompany)
        {
            ApplicationArea = All;
        }

        //Unsupported feature: Property Deletion (ToolTipML) on "GcPasswordDV(Control 1113500094)".


        //Unsupported feature: Code Modification on "GtFilterEmployee(Control 1113500059).OnLookup".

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
        #11..43
            GtFilterEmployee := LcEmplNo;
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..4
            GvEmployee.DeleteAll;
        #8..46
        */
        //end;
        addafter("Data Default  Internal")
        {
            group("HISTool-Box")
            {
                Caption = 'Tool-Box';
                field("<GcPasswordTB>"; GcPasswordTB)
                {
                    ApplicationArea = All;
                    Caption = 'Password Tool-Box';
                    ExtendedDatatype = Masked;
                }
                field("<GoTool>"; GoTool)
                {
                    ApplicationArea = All;
                    Caption = 'Tool';
                    OptionCaption = ' ,OrgFormToTableSync,OrgFormToDimensionSync,EmployeeToDimensionSyncSTD,EmployeeToDimensionSyncTM,DimensionToOrgFormSync,PermissionInit,PermissionFill,PermissionSync,CheckPasswordTemporary,PermissionReorg';
                }
                field("<GtPasswordTemp>"; GtPasswordTemp)
                {
                    ApplicationArea = All;
                    Caption = 'Password temporary';
                }
            }
        }
    }
    actions
    {
        modify("<Action3>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action4>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action5>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action48>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action16>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action47>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action42>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action13>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action8>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action15>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action9>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action7>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action10>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action11>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action12>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action34>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action35>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action37>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action20>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action6>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action17>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action14>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action18>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action23>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action19>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action27>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action26>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action24>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action25>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action22>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action21>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action28>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action29>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action30>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action31>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500000>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action32>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action36>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action33>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action333>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action123>")
        {
            Visible = false;
        }
        modify("<Action40>")
        {
            Visible = false;
        }


        //Unsupported feature: Code Modification on ""<Action3>"(Action 1113500003).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        #4..66
            if GrSetup3.Find('-') then begin
              repeat
                GvSetup3.ChangeCompany(GtDestCompany);
                GvSetup3.Copy(GvSetup3);
                GvSetup3.Insert;
                GrSetup3.ChangeCompany(GtSourceCompany);
              until GrSetup3.Next = 0;
            end;
            Message(TgText606,GrSetup.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..69
                GvSetup3.Copy(GrSetup3);
        #71..77
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action4>"(Action 1113500004).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        #4..7
            if GrUserLine.Find('-') then begin
              GrUserLine.DeleteAll;
            end;
            Message(TgText600,GrUserLine.TableCaption);
          end;
        end else begin
        #14..33
                GrUserLine.ChangeCompany(GtSourceCompany);
              until GrUserLine.Next = 0;
            end;
            Message(TgText606,GrUserLine.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..10
            GrUserLine2.Reset;
            if GrUserLine2.Find('-') then begin
              GrUserLine2.DeleteAll;
            end;
            GrPermUserLine.Reset;
            if GrPermUserLine.Find('-') then begin
              GrPermUserLine.DeleteAll;
            end;
        #11..36
            GvUserLine2.ChangeCompany(GtDestCompany);
            GvUserLine2.Reset;
            if GvUserLine2.Find('-') then begin
              GvUserLine2.DeleteAll;
            end;
            GrUserLine2.ChangeCompany(GtSourceCompany);
            GrUserLine2.Reset;
            if GrUserLine2.Find('-') then begin
              repeat
                GvUserLine2.ChangeCompany(GtDestCompany);
                GvUserLine2.Copy(GrUserLine2);
                GvUserLine2.Insert;
                GrUserLine2.ChangeCompany(GtSourceCompany);
              until GrUserLine2.Next = 0;
            end;
            GvPermUserLine.ChangeCompany(GtDestCompany);
            GvPermUserLine.Reset;
            if GvPermUserLine.Find('-') then begin
              GvPermUserLine.DeleteAll;
            end;
            GrPermUserLine.ChangeCompany(GtSourceCompany);
            GrPermUserLine.Reset;
            if GrPermUserLine.Find('-') then begin
              repeat
                GvPermUserLine.ChangeCompany(GtDestCompany);
                GvPermUserLine.Copy(GrPermUserLine);
                GvPermUserLine.Insert;
                GrPermUserLine.ChangeCompany(GtSourceCompany);
              until GrPermUserLine.Next = 0;
            end;
        #37..39
        */
        //end;
        addfirst("F&unctions")
        {
            action("<Action40>")
            {
                ApplicationArea = All;
                Caption = 'All Tables/TV';
                Enabled = GbPermissionEnabled;
                Image = Delete;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    if GcPassword <> 'TOUAREG' then begin
                        Message(TgText900);
                        exit;
                    end;
                    if GoFunction = GoFunction::Initialisieren then begin
                        if Confirm(TgText603, false) then begin
                            GwWindowMain.Open(TgField001);

                            GwWindowMain.Update(1, GrSetup.TableCaption);
                            GrSetup.Reset;
                            if GrSetup.Find('-') then begin
                                GrSetup.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrSetup2.TableCaption);
                            GrSetup2.Reset;
                            if GrSetup2.Find('-') then begin
                                GrSetup2.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrSetup3.TableCaption);
                            GrSetup3.Reset;
                            if GrSetup3.Find('-') then begin
                                GrSetup3.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrUserLine.TableCaption);
                            GrUserLine.Reset;
                            if GrUserLine.Find('-') then begin
                                GrUserLine.DeleteAll;
                            end;
                            GrUserLine2.Reset;
                            if GrUserLine2.Find('-') then begin
                                GrUserLine2.DeleteAll;
                            end;
                            GrPermUserLine.Reset;
                            if GrPermUserLine.Find('-') then begin
                                GrPermUserLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrPermRole.TableCaption);
                            GrPermRole.Reset;
                            if GrPermRole.Find('-') then begin
                                repeat
                                    GrUserLine.Reset;
                                    GrUserLine.SetRange(GrUserLine."Transfer from Permission Role", GrPermRole."Permission Role No.");
                                    if GrUserLine.Find('-') then begin
                                        repeat
                                            GrUserLine."Transfer from Permission Role" := '';
                                            GrUserLine.Modify;
                                        until GrUserLine.Next = 0;
                                    end;
                                until GrPermRole.Next = 0;
                            end;
                            GrPermRole.Reset;
                            if GrPermRole.Find('-') then begin
                                GrPermRole.DeleteAll;
                            end;
                            GrPermRoleLine.Reset;
                            if GrPermRoleLine.Find('-') then begin
                                GrPermRoleLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrRemarkLine.TableCaption);
                            GrRemarkLine.Reset;
                            if GrRemarkLine.Find('-') then begin
                                GrRemarkLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrEmployee.TableCaption);
                            GrEmployee.Reset;
                            if GrEmployee.Find('-') then begin
                                GrEmployee.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrEmplFieldLine.TableCaption);
                            GrEmplFieldLine.Reset;
                            if GrEmplFieldLine.Find('-') then begin
                                GrEmplFieldLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrDepartment.TableCaption);
                            GrDepartment.Reset;
                            if GrDepartment.Find('-') then begin
                                GrDepartment.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrOrgGroup.TableCaption);
                            GrOrgGroup.Reset;
                            if GrOrgGroup.Find('-') then begin
                                GrOrgGroup.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrOrgGrLine.TableCaption);
                            GrOrgGrLine.Reset;
                            if GrOrgGrLine.Find('-') then begin
                                GrOrgGrLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTimeAcc.TableCaption);
                            GrTimeAcc.Reset;
                            if GrTimeAcc.Find('-') then begin
                                GrTimeAcc.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTAGroup.TableCaption);
                            GrTAGroup.Reset;
                            if GrTAGroup.Find('-') then begin
                                GrTAGroup.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTAGrLine.TableCaption);
                            GrTAGrLine.Reset;
                            if GrTAGrLine.Find('-') then begin
                                GrTAGrLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrCASE.TableCaption);
                            GrCASE.Reset;
                            if GrCASE.Find('-') then begin
                                GrCASE.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrAlgorithm.TableCaption);
                            GrAlgorithm.Reset;
                            if GrAlgorithm.Find('-') then begin
                                GrAlgorithm.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrAlgoLine.TableCaption);
                            GrAlgoLine.Reset;
                            if GrAlgoLine.Find('-') then begin
                                GrAlgoLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTimeType.TableCaption);
                            GrTimeType.Reset;
                            if GrTimeType.Find('-') then begin
                                GrTimeType.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTimeObj.TableCaption);
                            GrTimeObj.Reset;
                            if GrTimeObj.Find('-') then begin
                                GrTimeObj.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTObjLine.TableCaption);
                            GrTObjLine.Reset;
                            if GrTObjLine.Find('-') then begin
                                GrTObjLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrAlternative.TableCaption);
                            GrAlternative.Reset;
                            if GrAlternative.Find('-') then begin
                                GrAlternative.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrAlterLine.TableCaption);
                            GrAlterLine.Reset;
                            if GrAlterLine.Find('-') then begin
                                GrAlterLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrDayObj.TableCaption);
                            GrDayObj.Reset;
                            if GrDayObj.Find('-') then begin
                                GrDayObj.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTargetObj.TableCaption);
                            GrTargetObj.Reset;
                            if GrTargetObj.Find('-') then begin
                                GrTargetObj.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrBreakObj.TableCaption);
                            GrBreakObj.Reset;
                            if GrBreakObj.Find('-') then begin
                                GrBreakObj.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTimeGrid.TableCaption);
                            GrTimeGrid.Reset;
                            if GrTimeGrid.Find('-') then begin
                                GrTimeGrid.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTGridLine.TableCaption);
                            GrTGridLine.Reset;
                            if GrTGridLine.Find('-') then begin
                                GrTGridLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrRoundGroup.TableCaption);
                            GrRoundGroup.Reset;
                            if GrRoundGroup.Find('-') then begin
                                GrRoundGroup.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrRoundGrLine.TableCaption);
                            GrRoundGrLine.Reset;
                            if GrRoundGrLine.Find('-') then begin
                                GrRoundGrLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrRoundObj.TableCaption);
                            GrRoundObj.Reset;
                            if GrRoundObj.Find('-') then begin
                                GrRoundObj.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTimePlan.TableCaption);
                            GrTimePlan.Reset;
                            if (GdFrDatePlanTableInit <> 0D) and (GdToDatePlanTableInit <> 0D) then begin
                                GrTimePlan.SetRange(GrTimePlan."Current Date", GdFrDatePlanTableInit, GdToDatePlanTableInit);
                            end;
                            if GrTimePlan.Find('-') then begin
                                GrTimePlan.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrATAppl.TableCaption);
                            GrATAppl.Reset;
                            if GrATAppl.Find('-') then begin
                                GrATAppl.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrCalendar.TableCaption);
                            GrCalendar.Reset;
                            if GrCalendar.Find('-') then begin
                                GrCalendar.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTimeClock.TableCaption);
                            GrTimeClock.Reset;
                            if (GdFrDateClockTableInit <> 0D) and (GdToDateClockTableInit <> 0D) then begin
                                GrTimeClock.SetRange(GrTimeClock."Current Date", GdFrDateClockTableInit, GdToDateClockTableInit);
                            end;
                            if GrTimeClock.Find('-') then begin
                                GrTimeClock.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTimeEntry.TableCaption);
                            GrTimeEntry.Reset;
                            if (GdFrDateEntryTableInit <> 0D) and (GdToDateEntryTableInit <> 0D) then begin
                                GrTimeEntry.SetRange(GrTimeEntry."Current Date", GdFrDateEntryTableInit, GdToDateEntryTableInit);
                            end;
                            if GrTimeEntry.Find('-') then begin
                                GrTimeEntry.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrPeriodEntry.TableCaption);
                            GrPeriodEntry.Reset;
                            if (GdFrDateEntryTableInit <> 0D) and (GdToDateEntryTableInit <> 0D) then begin
                                GrPeriodEntry.SetRange(GrPeriodEntry."From Period Date", GdFrDateEntryTableInit, GdToDateEntryTableInit);
                            end;
                            if GrPeriodEntry.Find('-') then begin
                                GrPeriodEntry.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrOrderEntry.TableCaption);
                            GrOrderEntry.Reset;
                            if GrOrderEntry.Find('-') then begin
                                GrOrderEntry.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTransfer.TableCaption);
                            GrTransfer.Reset;
                            if GrTransfer.Find('-') then begin
                                GrTransfer.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTermUpload.TableCaption);
                            GrTermUpload.Reset;
                            if GrTermUpload.Find('-') then begin
                                GrTermUpload.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrTermDownload.TableCaption);
                            GrTermDownload.Reset;
                            if GrTermDownload.Find('-') then begin
                                GrTermDownload.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrFileUpload.TableCaption);
                            GrFileUpload.Reset;
                            if GrFileUpload.Find('-') then begin
                                GrFileUpload.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrFileDownload.TableCaption);
                            GrFileDownload.Reset;
                            if GrFileDownload.Find('-') then begin
                                GrFileDownload.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrADWorkflow8.TableCaption);
                            GrADWorkflow8.Reset;
                            if GrADWorkflow8.Find('-') then begin
                                GrADWorkflow8.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrADWorkflowLine8.TableCaption);
                            GrADWorkflowLine8.Reset;
                            if GrADWorkflowLine8.Find('-') then begin
                                GrADWorkflowLine8.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrADApproval8.TableCaption);
                            GrADApproval8.Reset;
                            if GrADApproval8.Find('-') then begin
                                GrADApproval8.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrEmplDimBuilt.TableCaption);
                            GrEmplDimBuilt.Reset;
                            if GrEmplDimBuilt.Find('-') then begin
                                GrEmplDimBuilt.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrApprLevel8.TableCaption);
                            GrApprLevel8.Reset;
                            if GrApprLevel8.Find('-') then begin
                                GrApprLevel8.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrEmplWorkflowLine8.TableCaption);
                            GrEmplWorkflowLine8.Reset;
                            if GrEmplWorkflowLine8.Find('-') then begin
                                GrEmplWorkflowLine8.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrEmplDimLine.TableCaption);
                            GrEmplDimLine.Reset;
                            if GrEmplDimLine.Find('-') then begin
                                GrEmplDimLine.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrWorkflow8.TableCaption);
                            GrWorkflow8.Reset;
                            if GrWorkflow8.Find('-') then begin
                                GrWorkflow8.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrWorkflowLine8.TableCaption);
                            GrWorkflowLine8.Reset;
                            if GrWorkflowLine8.Find('-') then begin
                                GrWorkflowLine8.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrEmplGroup8.TableCaption);
                            GrEmplGroup8.Reset;
                            if GrEmplGroup8.Find('-') then begin
                                GrEmplGroup8.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrEmplGroupLine8.TableCaption);
                            GrEmplGroupLine8.Reset;
                            if GrEmplGroupLine8.Find('-') then begin
                                GrEmplGroupLine8.DeleteAll;
                            end;

                            GwWindowMain.Update(1, GrVarRecReport.TableCaption);
                            GrVarRecReport.Reset;
                            if GrVarRecReport.Find('-') then begin
                                GrVarRecReport.DeleteAll;
                            end;
                            GrVarRecForm.Reset;
                            if GrVarRecForm.Find('-') then begin
                                GrVarRecForm.DeleteAll;
                            end;
                            GwWindowMain.Close();
                            Message(TgText601);
                        end;
                    end;
                    if GoFunction = GoFunction::Kopieren then begin
                        if (GtSourceCompany <> '') and (GtDestCompany <> '') then begin
                            if GrCompany.Get(GtSourceCompany) and GrCompany.Get(GtDestCompany) then begin
                                if Confirm(TgText609, false) then begin
                                    GwWindowMain.Open(TgField001);

                                    GwWindowMain.Update(1, GrSetup.TableCaption);
                                    GvSetup.ChangeCompany(GtDestCompany);
                                    GvSetup.Reset;
                                    if GvSetup.Find('-') then begin
                                        GvSetup.DeleteAll;
                                    end;
                                    GrSetup.ChangeCompany(GtSourceCompany);
                                    GrSetup.Reset;
                                    if GrSetup.Find('-') then begin
                                        repeat
                                            GvSetup.ChangeCompany(GtDestCompany);
                                            GvSetup.Copy(GrSetup);
                                            GvSetup.Insert;
                                            GrSetup.ChangeCompany(GtSourceCompany);
                                        until GrSetup.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrSetup2.TableCaption);
                                    GvSetup2.ChangeCompany(GtDestCompany);
                                    GvSetup2.Reset;
                                    if GvSetup2.Find('-') then begin
                                        GvSetup2.DeleteAll;
                                    end;
                                    GrSetup2.ChangeCompany(GtSourceCompany);
                                    GrSetup2.Reset;
                                    if GrSetup2.Find('-') then begin
                                        repeat
                                            GvSetup2.ChangeCompany(GtDestCompany);
                                            GvSetup2.Copy(GrSetup2);
                                            GvSetup2.Insert;
                                            GrSetup2.ChangeCompany(GtSourceCompany);
                                        until GrSetup2.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrSetup3.TableCaption);
                                    GvSetup3.ChangeCompany(GtDestCompany);
                                    GvSetup3.Reset;
                                    if GvSetup3.Find('-') then begin
                                        GvSetup3.DeleteAll;
                                    end;
                                    GrSetup3.ChangeCompany(GtSourceCompany);
                                    GrSetup3.Reset;
                                    if GrSetup3.Find('-') then begin
                                        repeat
                                            GvSetup3.ChangeCompany(GtDestCompany);
                                            GvSetup3.Copy(GrSetup3);
                                            GvSetup3.Insert;
                                            GrSetup3.ChangeCompany(GtSourceCompany);
                                        until GrSetup3.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrUserLine.TableCaption);
                                    GvUserLine.ChangeCompany(GtDestCompany);
                                    GvUserLine.Reset;
                                    if GvUserLine.Find('-') then begin
                                        GvUserLine.DeleteAll;
                                    end;
                                    GrUserLine.ChangeCompany(GtSourceCompany);
                                    GrUserLine.Reset;
                                    if GrUserLine.Find('-') then begin
                                        repeat
                                            GvUserLine.ChangeCompany(GtDestCompany);
                                            GvUserLine.Copy(GrUserLine);
                                            GvUserLine.Insert;
                                            GrUserLine.ChangeCompany(GtSourceCompany);
                                        until GrUserLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrUserLine2.TableCaption);
                                    GvUserLine2.ChangeCompany(GtDestCompany);
                                    GvUserLine2.Reset;
                                    if GvUserLine2.Find('-') then begin
                                        GvUserLine2.DeleteAll;
                                    end;
                                    GrUserLine2.ChangeCompany(GtSourceCompany);
                                    GrUserLine2.Reset;
                                    if GrUserLine2.Find('-') then begin
                                        repeat
                                            GvUserLine2.ChangeCompany(GtDestCompany);
                                            GvUserLine2.Copy(GrUserLine2);
                                            GvUserLine2.Insert;
                                            GrUserLine2.ChangeCompany(GtSourceCompany);
                                        until GrUserLine2.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GvPermUserLine.TableCaption);
                                    GvPermUserLine.ChangeCompany(GtDestCompany);
                                    GvPermUserLine.Reset;
                                    if GvPermUserLine.Find('-') then begin
                                        GvPermUserLine.DeleteAll;
                                    end;
                                    GrPermUserLine.ChangeCompany(GtSourceCompany);
                                    GrPermUserLine.Reset;
                                    if GrPermUserLine.Find('-') then begin
                                        repeat
                                            GvPermUserLine.ChangeCompany(GtDestCompany);
                                            GvPermUserLine.Copy(GrPermUserLine);
                                            GvPermUserLine.Insert;
                                            GrPermUserLine.ChangeCompany(GtSourceCompany);
                                        until GrPermUserLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrPermRole.TableCaption);
                                    GvPermRole.ChangeCompany(GtDestCompany);
                                    GvPermRole.Reset;
                                    if GvPermRole.Find('-') then begin
                                        GvPermRole.DeleteAll;
                                    end;
                                    GrPermRole.ChangeCompany(GtSourceCompany);
                                    GrPermRole.Reset;
                                    if GrPermRole.Find('-') then begin
                                        repeat
                                            GvPermRole.ChangeCompany(GtDestCompany);
                                            GvPermRole.Copy(GrPermRole);
                                            GvPermRole.Insert;
                                            GrPermRole.ChangeCompany(GtSourceCompany);
                                        until GrPermRole.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GvPermRoleLine.TableCaption);
                                    GvPermRoleLine.ChangeCompany(GtDestCompany);
                                    GvPermRoleLine.Reset;
                                    if GvPermRoleLine.Find('-') then begin
                                        GvPermRoleLine.DeleteAll;
                                    end;
                                    GrPermRoleLine.ChangeCompany(GtSourceCompany);
                                    GrPermRoleLine.Reset;
                                    if GrPermRoleLine.Find('-') then begin
                                        repeat
                                            GvPermRoleLine.ChangeCompany(GtDestCompany);
                                            GvPermRoleLine.Copy(GrPermRoleLine);
                                            GvPermRoleLine.Insert;
                                            GrPermRoleLine.ChangeCompany(GtSourceCompany);
                                        until GrPermRoleLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrRemarkLine.TableCaption);
                                    GvRemarkLine.ChangeCompany(GtDestCompany);
                                    GvRemarkLine.Reset;
                                    if GvRemarkLine.Find('-') then begin
                                        GvRemarkLine.DeleteAll;
                                    end;
                                    GrRemarkLine.ChangeCompany(GtSourceCompany);
                                    GrRemarkLine.Reset;
                                    if GrRemarkLine.Find('-') then begin
                                        repeat
                                            GvRemarkLine.ChangeCompany(GtDestCompany);
                                            GvRemarkLine.Copy(GrRemarkLine);
                                            GvRemarkLine.Insert;
                                            GrRemarkLine.ChangeCompany(GtSourceCompany);
                                        until GrRemarkLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrEmployee.TableCaption);
                                    GrEmployee1.ChangeCompany(GtDestCompany);
                                    GrEmployee1.Reset;
                                    if GrEmployee1.Find('-') then begin
                                        GrEmployee1.DeleteAll;
                                    end;
                                    GrEmployee.ChangeCompany(GtSourceCompany);
                                    GrEmployee.Reset;
                                    if GrEmployee.Find('-') then begin
                                        repeat
                                            GrEmployee1.ChangeCompany(GtDestCompany);
                                            GrEmployee1.Copy(GrEmployee);
                                            GrEmployee1.Insert;
                                            GrEmployee.ChangeCompany(GtSourceCompany);
                                        until GrEmployee.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrEmplFieldLine.TableCaption);
                                    GvEmplFieldLine.ChangeCompany(GtDestCompany);
                                    GvEmplFieldLine.Reset;
                                    if GvEmplFieldLine.Find('-') then begin
                                        GvEmplFieldLine.DeleteAll;
                                    end;
                                    GrEmplFieldLine.ChangeCompany(GtSourceCompany);
                                    GrEmplFieldLine.Reset;
                                    if GrEmplFieldLine.Find('-') then begin
                                        repeat
                                            GvEmplFieldLine.ChangeCompany(GtDestCompany);
                                            GvEmplFieldLine.Copy(GrEmplFieldLine);
                                            GvEmplFieldLine.Insert;
                                            GrEmplFieldLine.ChangeCompany(GtSourceCompany);
                                        until GrEmplFieldLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrDepartment.TableCaption);
                                    GvDepartment.ChangeCompany(GtDestCompany);
                                    GvDepartment.Reset;
                                    if GvDepartment.Find('-') then begin
                                        GvDepartment.DeleteAll;
                                    end;
                                    GrDepartment.ChangeCompany(GtSourceCompany);
                                    GrDepartment.Reset;
                                    if GrDepartment.Find('-') then begin
                                        repeat
                                            GvDepartment.ChangeCompany(GtDestCompany);
                                            GvDepartment.Copy(GrDepartment);
                                            GvDepartment.Insert;
                                            GrDepartment.ChangeCompany(GtSourceCompany);
                                        until GrDepartment.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrOrgGroup.TableCaption);
                                    GvOrgGroup.ChangeCompany(GtDestCompany);
                                    GvOrgGroup.Reset;
                                    if GvOrgGroup.Find('-') then begin
                                        GvOrgGroup.DeleteAll;
                                    end;
                                    GrOrgGroup.ChangeCompany(GtSourceCompany);
                                    GrOrgGroup.Reset;
                                    if GrOrgGroup.Find('-') then begin
                                        repeat
                                            GvOrgGroup.ChangeCompany(GtDestCompany);
                                            GvOrgGroup.Copy(GrOrgGroup);
                                            GvOrgGroup.Insert;
                                            GrOrgGroup.ChangeCompany(GtSourceCompany);
                                        until GrOrgGroup.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrOrgGrLine.TableCaption);
                                    GvOrgGrLine.ChangeCompany(GtDestCompany);
                                    GvOrgGrLine.Reset;
                                    if GvOrgGrLine.Find('-') then begin
                                        GvOrgGrLine.DeleteAll;
                                    end;
                                    GrOrgGrLine.ChangeCompany(GtSourceCompany);
                                    GrOrgGrLine.Reset;
                                    if GrOrgGrLine.Find('-') then begin
                                        repeat
                                            GvOrgGrLine.ChangeCompany(GtDestCompany);
                                            GvOrgGrLine.Copy(GrOrgGrLine);
                                            GvOrgGrLine.Insert;
                                            GrOrgGrLine.ChangeCompany(GtSourceCompany);
                                        until GrOrgGrLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTimeAcc.TableCaption);
                                    GvTimeAcc.ChangeCompany(GtDestCompany);
                                    GvTimeAcc.Reset;
                                    if GvTimeAcc.Find('-') then begin
                                        GvTimeAcc.DeleteAll;
                                    end;
                                    GrTimeAcc.ChangeCompany(GtSourceCompany);
                                    GrTimeAcc.Reset;
                                    if GrTimeAcc.Find('-') then begin
                                        repeat
                                            GvTimeAcc.ChangeCompany(GtDestCompany);
                                            GvTimeAcc.Copy(GrTimeAcc);
                                            GvTimeAcc.Insert;
                                            GrTimeAcc.ChangeCompany(GtSourceCompany);
                                        until GrTimeAcc.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTAGroup.TableCaption);
                                    GvTAGroup.ChangeCompany(GtDestCompany);
                                    GvTAGroup.Reset;
                                    if GvTAGroup.Find('-') then begin
                                        GvTAGroup.DeleteAll;
                                    end;
                                    GrTAGroup.ChangeCompany(GtSourceCompany);
                                    GrTAGroup.Reset;
                                    if GrTAGroup.Find('-') then begin
                                        repeat
                                            GvTAGroup.ChangeCompany(GtDestCompany);
                                            GvTAGroup.Copy(GrTAGroup);
                                            GvTAGroup.Insert;
                                            GrTAGroup.ChangeCompany(GtSourceCompany);
                                        until GrTAGroup.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTAGrLine.TableCaption);
                                    GvTAGrLine.ChangeCompany(GtDestCompany);
                                    GvTAGrLine.Reset;
                                    if GvTAGrLine.Find('-') then begin
                                        GvTAGrLine.DeleteAll;
                                    end;
                                    GrTAGrLine.ChangeCompany(GtSourceCompany);
                                    GrTAGrLine.Reset;
                                    if GrTAGrLine.Find('-') then begin
                                        repeat
                                            GvTAGrLine.ChangeCompany(GtDestCompany);
                                            GvTAGrLine.Copy(GrTAGrLine);
                                            GvTAGrLine.Insert;
                                            GrTAGrLine.ChangeCompany(GtSourceCompany);
                                        until GrTAGrLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrCASE.TableCaption);
                                    GvCASE.ChangeCompany(GtDestCompany);
                                    GvCASE.Reset;
                                    if GvCASE.Find('-') then begin
                                        GvCASE.DeleteAll;
                                    end;
                                    GrCASE.ChangeCompany(GtSourceCompany);
                                    GrCASE.Reset;
                                    if GrCASE.Find('-') then begin
                                        repeat
                                            GvCASE.ChangeCompany(GtDestCompany);
                                            GvCASE.Copy(GrCASE);
                                            GvCASE.Insert;
                                            GrCASE.ChangeCompany(GtSourceCompany);
                                        until GrCASE.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrAlgorithm.TableCaption);
                                    GvAlgorithm.ChangeCompany(GtDestCompany);
                                    GvAlgorithm.Reset;
                                    if GvAlgorithm.Find('-') then begin
                                        GvAlgorithm.DeleteAll;
                                    end;
                                    GrAlgorithm.ChangeCompany(GtSourceCompany);
                                    GrAlgorithm.Reset;
                                    if GrAlgorithm.Find('-') then begin
                                        repeat
                                            GvAlgorithm.ChangeCompany(GtDestCompany);
                                            GvAlgorithm.Copy(GrAlgorithm);
                                            GvAlgorithm.Insert;
                                            GrAlgorithm.ChangeCompany(GtSourceCompany);
                                        until GrAlgorithm.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrAlgoLine.TableCaption);
                                    GvAlgoLine.ChangeCompany(GtDestCompany);
                                    GvAlgoLine.Reset;
                                    if GvAlgoLine.Find('-') then begin
                                        GvAlgoLine.DeleteAll;
                                    end;
                                    GrAlgoLine.ChangeCompany(GtSourceCompany);
                                    GrAlgoLine.Reset;
                                    if GrAlgoLine.Find('-') then begin
                                        repeat
                                            GvAlgoLine.ChangeCompany(GtDestCompany);
                                            GvAlgoLine.Copy(GrAlgoLine);
                                            GvAlgoLine.Insert;
                                            GrAlgoLine.ChangeCompany(GtSourceCompany);
                                        until GrAlgoLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTimeType.TableCaption);
                                    GvTimeType.ChangeCompany(GtDestCompany);
                                    GvTimeType.Reset;
                                    if GvTimeType.Find('-') then begin
                                        GvTimeType.DeleteAll;
                                    end;
                                    GrTimeType.ChangeCompany(GtSourceCompany);
                                    GrTimeType.Reset;
                                    if GrTimeType.Find('-') then begin
                                        repeat
                                            GvTimeType.ChangeCompany(GtDestCompany);
                                            GvTimeType.Copy(GrTimeType);
                                            GvTimeType.Insert;
                                            GrTimeType.ChangeCompany(GtSourceCompany);
                                        until GrTimeType.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTimeObj.TableCaption);
                                    GvTimeObj.ChangeCompany(GtDestCompany);
                                    GvTimeObj.Reset;
                                    if GvTimeObj.Find('-') then begin
                                        GvTimeObj.DeleteAll;
                                    end;
                                    GrTimeObj.ChangeCompany(GtSourceCompany);
                                    GrTimeObj.Reset;
                                    if GrTimeObj.Find('-') then begin
                                        repeat
                                            GvTimeObj.ChangeCompany(GtDestCompany);
                                            GvTimeObj.Copy(GrTimeObj);
                                            GvTimeObj.Insert;
                                            GrTimeObj.ChangeCompany(GtSourceCompany);
                                        until GrTimeObj.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTObjLine.TableCaption);
                                    GvTObjLine.ChangeCompany(GtDestCompany);
                                    GvTObjLine.Reset;
                                    if GvTObjLine.Find('-') then begin
                                        GvTObjLine.DeleteAll;
                                    end;
                                    GrTObjLine.ChangeCompany(GtSourceCompany);
                                    GrTObjLine.Reset;
                                    if GrTObjLine.Find('-') then begin
                                        repeat
                                            GvTObjLine.ChangeCompany(GtDestCompany);
                                            GvTObjLine.Copy(GrTObjLine);
                                            GvTObjLine.Insert;
                                            GrTObjLine.ChangeCompany(GtSourceCompany);
                                        until GrTObjLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrAlternative.TableCaption);
                                    GvAlternative.ChangeCompany(GtDestCompany);
                                    GvAlternative.Reset;
                                    if GvAlternative.Find('-') then begin
                                        GvAlternative.DeleteAll;
                                    end;
                                    GrAlternative.ChangeCompany(GtSourceCompany);
                                    GrAlternative.Reset;
                                    if GrAlternative.Find('-') then begin
                                        repeat
                                            GvAlternative.ChangeCompany(GtDestCompany);
                                            GvAlternative.Copy(GrAlternative);
                                            GvAlternative.Insert;
                                            GrAlternative.ChangeCompany(GtSourceCompany);
                                        until GrAlternative.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrAlterLine.TableCaption);
                                    GvAlterLine.ChangeCompany(GtDestCompany);
                                    GvAlterLine.Reset;
                                    if GvAlterLine.Find('-') then begin
                                        GvAlterLine.DeleteAll;
                                    end;
                                    GrAlterLine.ChangeCompany(GtSourceCompany);
                                    GrAlterLine.Reset;
                                    if GrAlterLine.Find('-') then begin
                                        repeat
                                            GvAlterLine.ChangeCompany(GtDestCompany);
                                            GvAlterLine.Copy(GrAlterLine);
                                            GvAlterLine.Insert;
                                            GrAlterLine.ChangeCompany(GtSourceCompany);
                                        until GrAlterLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrDayObj.TableCaption);
                                    GvDayObj.ChangeCompany(GtDestCompany);
                                    GvDayObj.Reset;
                                    if GvDayObj.Find('-') then begin
                                        GvDayObj.DeleteAll;
                                    end;
                                    GrDayObj.ChangeCompany(GtSourceCompany);
                                    GrDayObj.Reset;
                                    if GrDayObj.Find('-') then begin
                                        repeat
                                            GvDayObj.ChangeCompany(GtDestCompany);
                                            GvDayObj.Copy(GrDayObj);
                                            GvDayObj.Insert;
                                            GrDayObj.ChangeCompany(GtSourceCompany);
                                        until GrDayObj.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTargetObj.TableCaption);
                                    GvTargetObj.ChangeCompany(GtDestCompany);
                                    GvTargetObj.Reset;
                                    if GvTargetObj.Find('-') then begin
                                        GvTargetObj.DeleteAll;
                                    end;
                                    GrTargetObj.ChangeCompany(GtSourceCompany);
                                    GrTargetObj.Reset;
                                    if GrTargetObj.Find('-') then begin
                                        repeat
                                            GvTargetObj.ChangeCompany(GtDestCompany);
                                            GvTargetObj.Copy(GrTargetObj);
                                            GvTargetObj.Insert;
                                            GrTargetObj.ChangeCompany(GtSourceCompany);
                                        until GrTargetObj.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrBreakObj.TableCaption);
                                    GvBreakObj.ChangeCompany(GtDestCompany);
                                    GvBreakObj.Reset;
                                    if GvBreakObj.Find('-') then begin
                                        GvBreakObj.DeleteAll;
                                    end;
                                    GrBreakObj.ChangeCompany(GtSourceCompany);
                                    GrBreakObj.Reset;
                                    if GrBreakObj.Find('-') then begin
                                        repeat
                                            GvBreakObj.ChangeCompany(GtDestCompany);
                                            GvBreakObj.Copy(GrBreakObj);
                                            GvBreakObj.Insert;
                                            GrBreakObj.ChangeCompany(GtSourceCompany);
                                        until GrBreakObj.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTimeGrid.TableCaption);
                                    GvTimeGrid.ChangeCompany(GtDestCompany);
                                    GvTimeGrid.Reset;
                                    if GvTimeGrid.Find('-') then begin
                                        GvTimeGrid.DeleteAll;
                                    end;
                                    GrTimeGrid.ChangeCompany(GtSourceCompany);
                                    GrTimeGrid.Reset;
                                    if GrTimeGrid.Find('-') then begin
                                        repeat
                                            GvTimeGrid.ChangeCompany(GtDestCompany);
                                            GvTimeGrid.Copy(GrTimeGrid);
                                            GvTimeGrid.Insert;
                                            GrTimeGrid.ChangeCompany(GtSourceCompany);
                                        until GrTimeGrid.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTGridLine.TableCaption);
                                    GvTGridLine.ChangeCompany(GtDestCompany);
                                    GvTGridLine.Reset;
                                    if GvTGridLine.Find('-') then begin
                                        GvTGridLine.DeleteAll;
                                    end;
                                    GrTGridLine.ChangeCompany(GtSourceCompany);
                                    GrTGridLine.Reset;
                                    if GrTGridLine.Find('-') then begin
                                        repeat
                                            GvTGridLine.ChangeCompany(GtDestCompany);
                                            GvTGridLine.Copy(GrTGridLine);
                                            GvTGridLine.Insert;
                                            GrTGridLine.ChangeCompany(GtSourceCompany);
                                        until GrTGridLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrRoundGroup.TableCaption);
                                    GvRoundGroup.ChangeCompany(GtDestCompany);
                                    GvRoundGroup.Reset;
                                    if GvRoundGroup.Find('-') then begin
                                        GvRoundGroup.DeleteAll;
                                    end;
                                    GrRoundGroup.ChangeCompany(GtSourceCompany);
                                    GrRoundGroup.Reset;
                                    if GrRoundGroup.Find('-') then begin
                                        repeat
                                            GvRoundGroup.ChangeCompany(GtDestCompany);
                                            GvRoundGroup.Copy(GrRoundGroup);
                                            GvRoundGroup.Insert;
                                            GrRoundGroup.ChangeCompany(GtSourceCompany);
                                        until GrRoundGroup.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrRoundGrLine.TableCaption);
                                    GvRoundGrLine.ChangeCompany(GtDestCompany);
                                    GvRoundGrLine.Reset;
                                    if GvRoundGrLine.Find('-') then begin
                                        GvRoundGrLine.DeleteAll;
                                    end;
                                    GrRoundGrLine.ChangeCompany(GtSourceCompany);
                                    GrRoundGrLine.Reset;
                                    if GrRoundGrLine.Find('-') then begin
                                        repeat
                                            GvRoundGrLine.ChangeCompany(GtDestCompany);
                                            GvRoundGrLine.Copy(GrRoundGrLine);
                                            GvRoundGrLine.Insert;
                                            GrRoundGrLine.ChangeCompany(GtSourceCompany);
                                        until GrRoundGrLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrRoundObj.TableCaption);
                                    GvRoundObj.ChangeCompany(GtDestCompany);
                                    GvRoundObj.Reset;
                                    if GvRoundObj.Find('-') then begin
                                        GvRoundObj.DeleteAll;
                                    end;
                                    GrRoundObj.ChangeCompany(GtSourceCompany);
                                    GrRoundObj.Reset;
                                    if GrRoundObj.Find('-') then begin
                                        repeat
                                            GvRoundObj.ChangeCompany(GtDestCompany);
                                            GvRoundObj.Copy(GrRoundObj);
                                            GvRoundObj.Insert;
                                            GrRoundObj.ChangeCompany(GtSourceCompany);
                                        until GrRoundObj.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTimePlan.TableCaption);
                                    GvTimePlan.ChangeCompany(GtDestCompany);
                                    GvTimePlan.Reset;
                                    if GvTimePlan.Find('-') then begin
                                        GvTimePlan.DeleteAll;
                                    end;
                                    GrTimePlan.ChangeCompany(GtSourceCompany);
                                    GrTimePlan.Reset;
                                    if GrTimePlan.Find('-') then begin
                                        repeat
                                            GvTimePlan.ChangeCompany(GtDestCompany);
                                            GvTimePlan.Copy(GrTimePlan);
                                            GvTimePlan.Insert;
                                            GrTimePlan.ChangeCompany(GtSourceCompany);
                                        until GrTimePlan.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrATAppl.TableCaption);
                                    GvATAppl.ChangeCompany(GtDestCompany);
                                    GvATAppl.Reset;
                                    if GvATAppl.Find('-') then begin
                                        GvATAppl.DeleteAll;
                                    end;
                                    GrATAppl.ChangeCompany(GtSourceCompany);
                                    GrATAppl.Reset;
                                    if GrATAppl.Find('-') then begin
                                        repeat
                                            GvATAppl.ChangeCompany(GtDestCompany);
                                            GvATAppl.Copy(GrATAppl);
                                            GvATAppl.Insert;
                                            GrATAppl.ChangeCompany(GtSourceCompany);
                                        until GrATAppl.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrCalendar.TableCaption);
                                    GvCalendar.ChangeCompany(GtDestCompany);
                                    GvCalendar.Reset;
                                    if GvCalendar.Find('-') then begin
                                        GvCalendar.DeleteAll;
                                    end;
                                    GrCalendar.ChangeCompany(GtSourceCompany);
                                    GrCalendar.Reset;
                                    if GrCalendar.Find('-') then begin
                                        repeat
                                            GvCalendar.ChangeCompany(GtDestCompany);
                                            GvCalendar.Copy(GrCalendar);
                                            GvCalendar.Insert;
                                            GrCalendar.ChangeCompany(GtSourceCompany);
                                        until GrCalendar.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTimeClock.TableCaption);
                                    GvTimeClock.ChangeCompany(GtDestCompany);
                                    GvTimeClock.Reset;
                                    if GvTimeClock.Find('-') then begin
                                        GvTimeClock.DeleteAll;
                                    end;
                                    GrTimeClock.ChangeCompany(GtSourceCompany);
                                    GrTimeClock.Reset;
                                    if GrTimeClock.Find('-') then begin
                                        repeat
                                            GvTimeClock.ChangeCompany(GtDestCompany);
                                            GvTimeClock.Copy(GrTimeClock);
                                            GvTimeClock.Insert;
                                            GrTimeClock.ChangeCompany(GtSourceCompany);
                                        until GrTimeClock.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTimeEntry.TableCaption);
                                    GvTimeEntry.ChangeCompany(GtDestCompany);
                                    GvTimeEntry.Reset;
                                    if GvTimeEntry.Find('-') then begin
                                        GvTimeEntry.DeleteAll;
                                    end;
                                    GrTimeEntry.ChangeCompany(GtSourceCompany);
                                    GrTimeEntry.Reset;
                                    if GrTimeEntry.Find('-') then begin
                                        repeat
                                            GvTimeEntry.ChangeCompany(GtDestCompany);
                                            GvTimeEntry.Copy(GrTimeEntry);
                                            GvTimeEntry.Insert;
                                            GrTimeEntry.ChangeCompany(GtSourceCompany);
                                        until GrTimeEntry.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrPeriodEntry.TableCaption);
                                    GvPeriodEntry.ChangeCompany(GtDestCompany);
                                    GvPeriodEntry.Reset;
                                    if GvPeriodEntry.Find('-') then begin
                                        GvPeriodEntry.DeleteAll;
                                    end;
                                    GrPeriodEntry.ChangeCompany(GtSourceCompany);
                                    GrPeriodEntry.Reset;
                                    if GrPeriodEntry.Find('-') then begin
                                        repeat
                                            GvPeriodEntry.ChangeCompany(GtDestCompany);
                                            GvPeriodEntry.Copy(GrPeriodEntry);
                                            GvPeriodEntry.Insert;
                                            GrPeriodEntry.ChangeCompany(GtSourceCompany);
                                        until GrPeriodEntry.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrOrderEntry.TableCaption);
                                    GvOrderEntry.ChangeCompany(GtDestCompany);
                                    GvOrderEntry.Reset;
                                    if GvOrderEntry.Find('-') then begin
                                        GvOrderEntry.DeleteAll;
                                    end;
                                    GrOrderEntry.ChangeCompany(GtSourceCompany);
                                    GrOrderEntry.Reset;
                                    if GrOrderEntry.Find('-') then begin
                                        repeat
                                            GvOrderEntry.ChangeCompany(GtDestCompany);
                                            GvOrderEntry.Copy(GrOrderEntry);
                                            GvOrderEntry.Insert;
                                            GrOrderEntry.ChangeCompany(GtSourceCompany);
                                        until GrOrderEntry.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTransfer.TableCaption);
                                    GvTransfer.ChangeCompany(GtDestCompany);
                                    GvTransfer.Reset;
                                    if GvTransfer.Find('-') then begin
                                        GvTransfer.DeleteAll;
                                    end;
                                    GrTransfer.ChangeCompany(GtSourceCompany);
                                    GrTransfer.Reset;
                                    if GrTransfer.Find('-') then begin
                                        repeat
                                            GvTransfer.ChangeCompany(GtDestCompany);
                                            GvTransfer.Copy(GrTransfer);
                                            GvTransfer.Insert;
                                            GrTransfer.ChangeCompany(GtSourceCompany);
                                        until GrTransfer.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTermUpload.TableCaption);
                                    GvTermUpload.ChangeCompany(GtDestCompany);
                                    GvTermUpload.Reset;
                                    if GvTermUpload.Find('-') then begin
                                        GvTermUpload.DeleteAll;
                                    end;
                                    GrTermUpload.ChangeCompany(GtSourceCompany);
                                    GrTermUpload.Reset;
                                    if GrTermUpload.Find('-') then begin
                                        repeat
                                            GvTermUpload.ChangeCompany(GtDestCompany);
                                            GvTermUpload.Copy(GrTermUpload);
                                            GvTermUpload.Insert;
                                            GrTermUpload.ChangeCompany(GtSourceCompany);
                                        until GrTermUpload.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrTermDownload.TableCaption);
                                    GvTermDownload.ChangeCompany(GtDestCompany);
                                    GvTermDownload.Reset;
                                    if GvTermDownload.Find('-') then begin
                                        GvTermDownload.DeleteAll;
                                    end;
                                    GrTermDownload.ChangeCompany(GtSourceCompany);
                                    GrTermDownload.Reset;
                                    if GrTermDownload.Find('-') then begin
                                        repeat
                                            GvTermDownload.ChangeCompany(GtDestCompany);
                                            GvTermDownload.Copy(GrTermDownload);
                                            GvTermDownload.Insert;
                                            GrTermDownload.ChangeCompany(GtSourceCompany);
                                        until GrTermDownload.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrFileUpload.TableCaption);
                                    GvFileUpload.ChangeCompany(GtDestCompany);
                                    GvFileUpload.Reset;
                                    if GvFileUpload.Find('-') then begin
                                        GvFileUpload.DeleteAll;
                                    end;
                                    GrFileUpload.ChangeCompany(GtSourceCompany);
                                    GrFileUpload.Reset;
                                    if GrFileUpload.Find('-') then begin
                                        repeat
                                            GvFileUpload.ChangeCompany(GtDestCompany);
                                            GvFileUpload.Copy(GrFileUpload);
                                            GvFileUpload.Insert;
                                            GrFileUpload.ChangeCompany(GtSourceCompany);
                                        until GrFileUpload.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrFileDownload.TableCaption);
                                    GvFileDownload.ChangeCompany(GtDestCompany);
                                    GvFileDownload.Reset;
                                    if GvFileDownload.Find('-') then begin
                                        GvFileDownload.DeleteAll;
                                    end;
                                    GrFileDownload.ChangeCompany(GtSourceCompany);
                                    GrFileDownload.Reset;
                                    if GrFileDownload.Find('-') then begin
                                        repeat
                                            GvFileDownload.ChangeCompany(GtDestCompany);
                                            GvFileDownload.Copy(GrFileDownload);
                                            GvFileDownload.Insert;
                                            GrFileDownload.ChangeCompany(GtSourceCompany);
                                        until GrFileDownload.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrADWorkflow8.TableCaption);
                                    GvADWorkflow8.ChangeCompany(GtDestCompany);
                                    GvADWorkflow8.Reset;
                                    if GvADWorkflow8.Find('-') then begin
                                        GvADWorkflow8.DeleteAll;
                                    end;
                                    GrADWorkflow8.ChangeCompany(GtSourceCompany);
                                    GrADWorkflow8.Reset;
                                    if GrADWorkflow8.Find('-') then begin
                                        repeat
                                            GvADWorkflow8.ChangeCompany(GtDestCompany);
                                            GvADWorkflow8.Copy(GrADWorkflow8);
                                            GvADWorkflow8.Insert;
                                            GrADWorkflow8.ChangeCompany(GtSourceCompany);
                                        until GrADWorkflow8.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrADWorkflowLine8.TableCaption);
                                    GvADWorkflowLine8.ChangeCompany(GtDestCompany);
                                    GvADWorkflowLine8.Reset;
                                    if GvADWorkflowLine8.Find('-') then begin
                                        GvADWorkflowLine8.DeleteAll;
                                    end;
                                    GrADWorkflowLine8.ChangeCompany(GtSourceCompany);
                                    GrADWorkflowLine8.Reset;
                                    if GrADWorkflowLine8.Find('-') then begin
                                        repeat
                                            GvADWorkflowLine8.ChangeCompany(GtDestCompany);
                                            GvADWorkflowLine8.Copy(GrADWorkflowLine8);
                                            GvADWorkflowLine8.Insert;
                                            GrADWorkflowLine8.ChangeCompany(GtSourceCompany);
                                        until GrADWorkflowLine8.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrADApproval8.TableCaption);
                                    GvADApproval8.ChangeCompany(GtDestCompany);
                                    GvADApproval8.Reset;
                                    if GvADApproval8.Find('-') then begin
                                        GvADApproval8.DeleteAll;
                                    end;
                                    GrADApproval8.ChangeCompany(GtSourceCompany);
                                    GrADApproval8.Reset;
                                    if GrADApproval8.Find('-') then begin
                                        repeat
                                            GvADApproval8.ChangeCompany(GtDestCompany);
                                            GvADApproval8.Copy(GrADApproval8);
                                            GvADApproval8.Insert;
                                            GrADApproval8.ChangeCompany(GtSourceCompany);
                                        until GrADApproval8.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrEmplDimBuilt.TableCaption);
                                    GvEmplDimBuilt.ChangeCompany(GtDestCompany);
                                    GvEmplDimBuilt.Reset;
                                    if GvEmplDimBuilt.Find('-') then begin
                                        GvEmplDimBuilt.DeleteAll;
                                    end;
                                    GrEmplDimBuilt.ChangeCompany(GtSourceCompany);
                                    GrEmplDimBuilt.Reset;
                                    if GrEmplDimBuilt.Find('-') then begin
                                        repeat
                                            GvEmplDimBuilt.ChangeCompany(GtDestCompany);
                                            GvEmplDimBuilt.Copy(GrEmplDimBuilt);
                                            GvEmplDimBuilt.Insert;
                                            GrEmplDimBuilt.ChangeCompany(GtSourceCompany);
                                        until GrEmplDimBuilt.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrApprLevel8.TableCaption);
                                    GvApprLevel8.ChangeCompany(GtDestCompany);
                                    GvApprLevel8.Reset;
                                    if GvApprLevel8.Find('-') then begin
                                        GvApprLevel8.DeleteAll;
                                    end;
                                    GrApprLevel8.ChangeCompany(GtSourceCompany);
                                    GrApprLevel8.Reset;
                                    if GrApprLevel8.Find('-') then begin
                                        repeat
                                            GvApprLevel8.ChangeCompany(GtDestCompany);
                                            GvApprLevel8.Copy(GrApprLevel8);
                                            GvApprLevel8.Insert;
                                            GrApprLevel8.ChangeCompany(GtSourceCompany);
                                        until GrApprLevel8.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrEmplWorkflowLine8.TableCaption);
                                    GvEmplWorkflowLine8.ChangeCompany(GtDestCompany);
                                    GvEmplWorkflowLine8.Reset;
                                    if GvEmplWorkflowLine8.Find('-') then begin
                                        GvEmplWorkflowLine8.DeleteAll;
                                    end;
                                    GrEmplWorkflowLine8.ChangeCompany(GtSourceCompany);
                                    GrEmplWorkflowLine8.Reset;
                                    if GrEmplWorkflowLine8.Find('-') then begin
                                        repeat
                                            GvEmplWorkflowLine8.ChangeCompany(GtDestCompany);
                                            GvEmplWorkflowLine8.Copy(GrEmplWorkflowLine8);
                                            GvEmplWorkflowLine8.Insert;
                                            GrEmplWorkflowLine8.ChangeCompany(GtSourceCompany);
                                        until GrEmplWorkflowLine8.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrEmplDimLine.TableCaption);
                                    GvEmplDimLine.ChangeCompany(GtDestCompany);
                                    GvEmplDimLine.Reset;
                                    if GvEmplDimLine.Find('-') then begin
                                        GvEmplDimLine.DeleteAll;
                                    end;
                                    GrEmplDimLine.ChangeCompany(GtSourceCompany);
                                    GrEmplDimLine.Reset;
                                    if GrEmplDimLine.Find('-') then begin
                                        repeat
                                            GvEmplDimLine.ChangeCompany(GtDestCompany);
                                            GvEmplDimLine.Copy(GrEmplDimLine);
                                            GvEmplDimLine.Insert;
                                            GrEmplDimLine.ChangeCompany(GtSourceCompany);
                                        until GrEmplDimLine.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrWorkflow8.TableCaption);
                                    GvWorkflow8.ChangeCompany(GtDestCompany);
                                    GvWorkflow8.Reset;
                                    if GvWorkflow8.Find('-') then begin
                                        GvWorkflow8.DeleteAll;
                                    end;
                                    GrWorkflow8.ChangeCompany(GtSourceCompany);
                                    GrWorkflow8.Reset;
                                    if GrWorkflow8.Find('-') then begin
                                        repeat
                                            GvWorkflow8.ChangeCompany(GtDestCompany);
                                            GvWorkflow8.Copy(GrWorkflow8);
                                            GvWorkflow8.Insert;
                                            GrWorkflow8.ChangeCompany(GtSourceCompany);
                                        until GrWorkflow8.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrWorkflowLine8.TableCaption);
                                    GvWorkflowLine8.ChangeCompany(GtDestCompany);
                                    GvWorkflowLine8.Reset;
                                    if GvWorkflowLine8.Find('-') then begin
                                        GvWorkflowLine8.DeleteAll;
                                    end;
                                    GrWorkflowLine8.ChangeCompany(GtSourceCompany);
                                    GrWorkflowLine8.Reset;
                                    if GrWorkflowLine8.Find('-') then begin
                                        repeat
                                            GvWorkflowLine8.ChangeCompany(GtDestCompany);
                                            GvWorkflowLine8.Copy(GrWorkflowLine8);
                                            GvWorkflowLine8.Insert;
                                            GrWorkflowLine8.ChangeCompany(GtSourceCompany);
                                        until GrWorkflowLine8.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrEmplGroup8.TableCaption);
                                    GvEmplGroup8.ChangeCompany(GtDestCompany);
                                    GvEmplGroup8.Reset;
                                    if GvEmplGroup8.Find('-') then begin
                                        GvEmplGroup8.DeleteAll;
                                    end;
                                    GrEmplGroup8.ChangeCompany(GtSourceCompany);
                                    GrEmplGroup8.Reset;
                                    if GrEmplGroup8.Find('-') then begin
                                        repeat
                                            GvEmplGroup8.ChangeCompany(GtDestCompany);
                                            GvEmplGroup8.Copy(GrEmplGroup8);
                                            GvEmplGroup8.Insert;
                                            GrEmplGroup8.ChangeCompany(GtSourceCompany);
                                        until GrEmplGroup8.Next = 0;
                                    end;

                                    GwWindowMain.Update(1, GrEmplGroupLine8.TableCaption);
                                    GvEmplGroupLine8.ChangeCompany(GtDestCompany);
                                    GvEmplGroupLine8.Reset;
                                    if GvEmplGroupLine8.Find('-') then begin
                                        GvEmplGroupLine8.DeleteAll;
                                    end;
                                    GrEmplGroupLine8.ChangeCompany(GtSourceCompany);
                                    GrEmplGroupLine8.Reset;
                                    if GrEmplGroupLine8.Find('-') then begin
                                        repeat
                                            GvEmplGroupLine8.ChangeCompany(GtDestCompany);
                                            GvEmplGroupLine8.Copy(GrEmplGroupLine8);
                                            GvEmplGroupLine8.Insert;
                                            GrEmplGroupLine8.ChangeCompany(GtSourceCompany);
                                        until GrEmplGroupLine8.Next = 0;
                                    end;

                                    GwWindowMain.Close();
                                    Message(TgText608);
                                end;
                            end else begin
                                Message(TgText604);
                            end;
                        end else begin
                            Message(TgText604);
                        end;
                    end;
                end;
            }
        }
        addafter("<Action1113500001>")
        {
            action("<Action123>")
            {
                ApplicationArea = All;
                Caption = 'Start Data Default';
                Enabled = GbPermissionEnabled;
                Image = Start;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+S';

                trigger OnAction()
                begin
                    if GcPasswordDV <> 'MAMBA' then begin
                        Message(TgText903);
                        exit;
                    end;
                    if Confirm(TgText904, false) then begin
                        Calculate;
                    end;
                end;
            }
            action("<Action124>")
            {
                ApplicationArea = All;
                Caption = 'Start Tool-Box';
                Enabled = GbPermissionEnabled;
                Image = Setup;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ShortCutKey = 'Ctrl+S';

                trigger OnAction()
                begin
                    if GcPasswordTB <> 'MUNGO' then begin
                        Message(TgText900);
                        exit;
                    end;
                    if Confirm(TgText904, false) then begin
                        StartToolBox;
                    end;
                end;
            }
        }
        addafter("<Action4>")
        {
            action("<Action444>")
            {
                ApplicationArea = All;
                Caption = 'Permission User';
                Enabled = GbPermissionEnabled;

                trigger OnAction()
                begin
                    if GcPassword <> 'TOUAREG' then begin
                        Message(TgText900);
                        exit;
                    end;
                    if GoFunction = GoFunction::Initialisieren then begin
                        if Confirm(TgText602, false, GrPermUserLine.TableCaption) then begin
                            GrPermUserLine.Reset;
                            if GrPermUserLine.Find('-') then begin
                                GrPermUserLine.DeleteAll;
                            end;
                            Message(TgText600, GrPermUserLine.TableCaption);
                        end;
                    end else begin
                        if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                            Error(TgText604);
                        end else begin
                            if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                Error(TgText604);
                            end;
                        end;
                        if Confirm(TgText605, false, GrPermUserLine.TableCaption) then begin
                            GvPermUserLine.ChangeCompany(GtDestCompany);
                            GvPermUserLine.Reset;
                            if GvPermUserLine.Find('-') then begin
                                GvPermUserLine.DeleteAll;
                            end;
                            GrPermUserLine.ChangeCompany(GtSourceCompany);
                            GrPermUserLine.Reset;
                            if GrPermUserLine.Find('-') then begin
                                repeat
                                    GvPermUserLine.ChangeCompany(GtDestCompany);
                                    GvPermUserLine.Copy(GrPermUserLine);
                                    GvPermUserLine.Insert;
                                    GrPermUserLine.ChangeCompany(GtSourceCompany);
                                until GrPermUserLine.Next = 0;
                            end;
                            Message(TgText606, GrPermUserLine.TableCaption);
                        end;
                    end;
                end;
            }
            action("<Action44>")
            {
                ApplicationArea = All;
                Caption = 'Permission Role';
                Enabled = GbPermissionEnabled;

                trigger OnAction()
                begin
                    if GcPassword <> 'TOUAREG' then begin
                        Message(TgText900);
                        exit;
                    end;
                    if GoFunction = GoFunction::Initialisieren then begin
                        if Confirm(TgText602, false, GrPermRole.TableCaption) then begin
                            GrPermRole.Reset;
                            if GrPermRole.Find('-') then begin
                                repeat
                                    GrUserLine.Reset;
                                    GrUserLine.SetRange(GrUserLine."Transfer from Permission Role", GrPermRole."Permission Role No.");
                                    if GrUserLine.Find('-') then begin
                                        repeat
                                            GrUserLine."Transfer from Permission Role" := '';
                                            GrUserLine.Modify;
                                        until GrUserLine.Next = 0;
                                    end;
                                until GrPermRole.Next = 0;
                            end;
                            GrPermRole.Reset;
                            if GrPermRole.Find('-') then begin
                                GrPermRole.DeleteAll;
                            end;
                            GrPermRoleLine.Reset;
                            if GrPermRoleLine.Find('-') then begin
                                GrPermRoleLine.DeleteAll;
                            end;
                            Message(TgText600, GrPermRole.TableCaption);
                        end;
                    end else begin
                        if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                            Error(TgText604);
                        end else begin
                            if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                Error(TgText604);
                            end;
                        end;
                        if Confirm(TgText605, false, GrPermRole.TableCaption) then begin
                            GvPermRole.ChangeCompany(GtDestCompany);
                            GvPermRole.Reset;
                            if GvPermRole.Find('-') then begin
                                GvPermRole.DeleteAll;
                            end;
                            GrPermRole.ChangeCompany(GtSourceCompany);
                            GrPermRole.Reset;
                            if GrPermRole.Find('-') then begin
                                repeat
                                    GvPermRole.ChangeCompany(GtDestCompany);
                                    GvPermRole.Copy(GrPermRole);
                                    GvPermRole.Insert;
                                    GrPermRole.ChangeCompany(GtSourceCompany);
                                until GrPermRole.Next = 0;
                            end;
                            GvPermRoleLine.ChangeCompany(GtDestCompany);
                            GvPermRoleLine.Reset;
                            if GvPermRoleLine.Find('-') then begin
                                GvPermRoleLine.DeleteAll;
                            end;
                            GrPermRoleLine.ChangeCompany(GtSourceCompany);
                            GrPermRoleLine.Reset;
                            if GrPermRoleLine.Find('-') then begin
                                repeat
                                    GvPermRoleLine.ChangeCompany(GtDestCompany);
                                    GvPermRoleLine.Copy(GrPermRoleLine);
                                    GvPermRoleLine.Insert;
                                    GrPermRoleLine.ChangeCompany(GtSourceCompany);
                                until GrPermRoleLine.Next = 0;
                            end;
                            Message(TgText606, GrPermRole.TableCaption);
                        end;
                    end;
                end;
            }
        }
        addafter("<Action333>")
        {
            action("<Action334>")
            {
                ApplicationArea = All;
                Caption = 'Terminal Upload';
                Enabled = GbPermissionEnabled;

                trigger OnAction()
                begin
                    if GcPassword <> 'TOUAREG' then begin
                        Message(TgText900);
                        exit;
                    end;
                    if GoFunction = GoFunction::Initialisieren then begin
                        if Confirm(TgText602, false, GrTermUpload.TableCaption) then begin
                            GrTermUpload.Reset;
                            if GrTermUpload.Find('-') then begin
                                GrTermUpload.DeleteAll;
                            end;
                            Message(TgText600, GrTermUpload.TableCaption);
                        end;
                    end else begin
                        if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                            Error(TgText604);
                        end else begin
                            if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                Error(TgText604);
                            end;
                        end;
                        if Confirm(TgText605, false, GrTermUpload.TableCaption) then begin
                            GvTermUpload.ChangeCompany(GtDestCompany);
                            GvTermUpload.Reset;
                            if GvTermUpload.Find('-') then begin
                                GvTermUpload.DeleteAll;
                            end;
                            GrTermUpload.ChangeCompany(GtSourceCompany);
                            GrTermUpload.Reset;
                            if GrTermUpload.Find('-') then begin
                                repeat
                                    GvTermUpload.ChangeCompany(GtDestCompany);
                                    GvTermUpload.Copy(GrTermUpload);
                                    GvTermUpload.Insert;
                                    GrTermUpload.ChangeCompany(GtSourceCompany);
                                until GrTermUpload.Next = 0;
                            end;
                            Message(TgText606, GrTermUpload.TableCaption);
                        end;
                    end;
                end;
            }
            action("<Action335>")
            {
                ApplicationArea = All;
                Caption = 'Terminal Download';
                Enabled = GbPermissionEnabled;

                trigger OnAction()
                begin
                    if GcPassword <> 'TOUAREG' then begin
                        Message(TgText900);
                        exit;
                    end;
                    if GoFunction = GoFunction::Initialisieren then begin
                        if Confirm(TgText602, false, GrTermDownload.TableCaption) then begin
                            GrTermDownload.Reset;
                            if GrTermDownload.Find('-') then begin
                                GrTermDownload.DeleteAll;
                            end;
                            Message(TgText600, GrTermDownload.TableCaption);
                        end;
                    end else begin
                        if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                            Error(TgText604);
                        end else begin
                            if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                Error(TgText604);
                            end;
                        end;
                        if Confirm(TgText605, false, GrTermDownload.TableCaption) then begin
                            GvTermDownload.ChangeCompany(GtDestCompany);
                            GvTermDownload.Reset;
                            if GvTermDownload.Find('-') then begin
                                GvTermDownload.DeleteAll;
                            end;
                            GrTermDownload.ChangeCompany(GtSourceCompany);
                            GrTermDownload.Reset;
                            if GrTermDownload.Find('-') then begin
                                repeat
                                    GvTermDownload.ChangeCompany(GtDestCompany);
                                    GvTermDownload.Copy(GrTermDownload);
                                    GvTermDownload.Insert;
                                    GrTermDownload.ChangeCompany(GtSourceCompany);
                                until GrTermDownload.Next = 0;
                            end;
                            Message(TgText606, GrTermDownload.TableCaption);
                        end;
                    end;
                end;
            }
            action("<Action336>")
            {
                ApplicationArea = All;
                Caption = 'File Upload';
                Enabled = GbPermissionEnabled;

                trigger OnAction()
                begin
                    if GcPassword <> 'TOUAREG' then begin
                        Message(TgText900);
                        exit;
                    end;
                    if GoFunction = GoFunction::Initialisieren then begin
                        if Confirm(TgText602, false, GrFileUpload.TableCaption) then begin
                            GrFileUpload.Reset;
                            if GrFileUpload.Find('-') then begin
                                GrFileUpload.DeleteAll;
                            end;
                            Message(TgText600, GrFileUpload.TableCaption);
                        end;
                    end else begin
                        if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                            Error(TgText604);
                        end else begin
                            if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                Error(TgText604);
                            end;
                        end;
                        if Confirm(TgText605, false, GrFileUpload.TableCaption) then begin
                            GvFileUpload.ChangeCompany(GtDestCompany);
                            GvFileUpload.Reset;
                            if GvFileUpload.Find('-') then begin
                                GvFileUpload.DeleteAll;
                            end;
                            GrFileUpload.ChangeCompany(GtSourceCompany);
                            GrFileUpload.Reset;
                            if GrFileUpload.Find('-') then begin
                                repeat
                                    GvFileUpload.ChangeCompany(GtDestCompany);
                                    GvFileUpload.Copy(GrFileUpload);
                                    GvFileUpload.Insert;
                                    GrFileUpload.ChangeCompany(GtSourceCompany);
                                until GrFileUpload.Next = 0;
                            end;
                            Message(TgText606, GrFileUpload.TableCaption);
                        end;
                    end;
                end;
            }
            action("<Action337>")
            {
                ApplicationArea = All;
                Caption = 'File Download';
                Enabled = GbPermissionEnabled;

                trigger OnAction()
                begin
                    if GcPassword <> 'TOUAREG' then begin
                        Message(TgText900);
                        exit;
                    end;
                    if GoFunction = GoFunction::Initialisieren then begin
                        if Confirm(TgText602, false, GrFileDownload.TableCaption) then begin
                            GrFileDownload.Reset;
                            if GrFileDownload.Find('-') then begin
                                GrFileDownload.DeleteAll;
                            end;
                            Message(TgText600, GrFileDownload.TableCaption);
                        end;
                    end else begin
                        if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                            Error(TgText604);
                        end else begin
                            if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                Error(TgText604);
                            end;
                        end;
                        if Confirm(TgText605, false, GrFileDownload.TableCaption) then begin
                            GvFileDownload.ChangeCompany(GtDestCompany);
                            GvFileDownload.Reset;
                            if GvFileDownload.Find('-') then begin
                                GvFileDownload.DeleteAll;
                            end;
                            GrFileDownload.ChangeCompany(GtSourceCompany);
                            GrFileDownload.Reset;
                            if GrFileDownload.Find('-') then begin
                                repeat
                                    GvFileDownload.ChangeCompany(GtDestCompany);
                                    GvFileDownload.Copy(GrFileDownload);
                                    GvFileDownload.Insert;
                                    GrFileDownload.ChangeCompany(GtSourceCompany);
                                until GrFileDownload.Next = 0;
                            end;
                            Message(TgText606, GrFileDownload.TableCaption);
                        end;
                    end;
                end;
            }
            group("<Action1113500003>")
            {
                Caption = 'Several Tables/WF';
                Image = Delete;
                action("<Action338>")
                {
                    ApplicationArea = All;
                    Caption = 'Absent Days Workflow';
                    Enabled = GbPermissionEnabled;

                    trigger OnAction()
                    begin
                        if GcPassword <> 'TOUAREG' then begin
                            Message(TgText900);
                            exit;
                        end;
                        if GoFunction = GoFunction::Initialisieren then begin
                            if Confirm(TgText602, false, GrADWorkflow8.TableCaption) then begin
                                GrADWorkflow8.Reset;
                                if GrADWorkflow8.Find('-') then begin
                                    GrADWorkflow8.DeleteAll;
                                end;
                                GrADWorkflowLine8.Reset;
                                if GrADWorkflowLine8.Find('-') then begin
                                    GrADWorkflowLine8.DeleteAll;
                                end;
                                Message(TgText600, GrADWorkflow8.TableCaption);
                            end;
                        end else begin
                            if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                                Error(TgText604);
                            end else begin
                                if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                    Error(TgText604);
                                end;
                            end;
                            if Confirm(TgText605, false, GrADWorkflow8.TableCaption) then begin
                                GvADWorkflow8.ChangeCompany(GtDestCompany);
                                GvADWorkflow8.Reset;
                                if GvADWorkflow8.Find('-') then begin
                                    GvADWorkflow8.DeleteAll;
                                end;
                                GrADWorkflow8.ChangeCompany(GtSourceCompany);
                                GrADWorkflow8.Reset;
                                if GrADWorkflow8.Find('-') then begin
                                    repeat
                                        GvADWorkflow8.ChangeCompany(GtDestCompany);
                                        GvADWorkflow8.Copy(GrADWorkflow8);
                                        GvADWorkflow8.Insert;
                                        GrADWorkflow8.ChangeCompany(GtSourceCompany);
                                    until GrADWorkflow8.Next = 0;
                                end;
                                GvADWorkflowLine8.ChangeCompany(GtDestCompany);
                                GvADWorkflowLine8.Reset;
                                if GvADWorkflowLine8.Find('-') then begin
                                    GvADWorkflowLine8.DeleteAll;
                                end;
                                GrADWorkflowLine8.ChangeCompany(GtSourceCompany);
                                GrADWorkflowLine8.Reset;
                                if GrADWorkflowLine8.Find('-') then begin
                                    repeat
                                        GvADWorkflowLine8.ChangeCompany(GtDestCompany);
                                        GvADWorkflowLine8.Copy(GrADWorkflowLine8);
                                        GvADWorkflowLine8.Insert;
                                        GrADWorkflowLine8.ChangeCompany(GtSourceCompany);
                                    until GrADWorkflowLine8.Next = 0;
                                end;
                                Message(TgText606, GrADWorkflow8.TableCaption);
                            end;
                        end;
                    end;
                }
                action("<Action340>")
                {
                    ApplicationArea = All;
                    Caption = 'Absent Days Approval';
                    Enabled = GbPermissionEnabled;

                    trigger OnAction()
                    begin
                        if GcPassword <> 'TOUAREG' then begin
                            Message(TgText900);
                            exit;
                        end;
                        if GoFunction = GoFunction::Initialisieren then begin
                            if Confirm(TgText602, false, GrADApproval8.TableCaption) then begin
                                GrADApproval8.Reset;
                                if GrADApproval8.Find('-') then begin
                                    GrADApproval8.DeleteAll;
                                end;
                                Message(TgText600, GrADApproval8.TableCaption);
                            end;
                        end else begin
                            if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                                Error(TgText604);
                            end else begin
                                if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                    Error(TgText604);
                                end;
                            end;
                            if Confirm(TgText605, false, GrADApproval8.TableCaption) then begin
                                GvADApproval8.ChangeCompany(GtDestCompany);
                                GvADApproval8.Reset;
                                if GvADApproval8.Find('-') then begin
                                    GvADApproval8.DeleteAll;
                                end;
                                GrADApproval8.ChangeCompany(GtSourceCompany);
                                GrADApproval8.Reset;
                                if GrADApproval8.Find('-') then begin
                                    repeat
                                        GvADApproval8.ChangeCompany(GtDestCompany);
                                        GvADApproval8.Copy(GrADApproval8);
                                        GvADApproval8.Insert;
                                        GrADApproval8.ChangeCompany(GtSourceCompany);
                                    until GrADApproval8.Next = 0;
                                end;
                                Message(TgText606, GrADApproval8.TableCaption);
                            end;
                        end;
                    end;
                }
                action("<Action341>")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Dimension Built';
                    Enabled = GbPermissionEnabled;

                    trigger OnAction()
                    begin
                        if GcPassword <> 'TOUAREG' then begin
                            Message(TgText900);
                            exit;
                        end;
                        if GoFunction = GoFunction::Initialisieren then begin
                            if Confirm(TgText602, false, GrEmplDimBuilt.TableCaption) then begin
                                GrEmplDimBuilt.Reset;
                                if GrEmplDimBuilt.Find('-') then begin
                                    GrEmplDimBuilt.DeleteAll;
                                end;
                                Message(TgText600, GrEmplDimBuilt.TableCaption);
                            end;
                        end else begin
                            if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                                Error(TgText604);
                            end else begin
                                if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                    Error(TgText604);
                                end;
                            end;
                            if Confirm(TgText605, false, GrEmplDimBuilt.TableCaption) then begin
                                GvEmplDimBuilt.ChangeCompany(GtDestCompany);
                                GvEmplDimBuilt.Reset;
                                if GvEmplDimBuilt.Find('-') then begin
                                    GvEmplDimBuilt.DeleteAll;
                                end;
                                GrEmplDimBuilt.ChangeCompany(GtSourceCompany);
                                GrEmplDimBuilt.Reset;
                                if GrEmplDimBuilt.Find('-') then begin
                                    repeat
                                        GvEmplDimBuilt.ChangeCompany(GtDestCompany);
                                        GvEmplDimBuilt.Copy(GrEmplDimBuilt);
                                        GvEmplDimBuilt.Insert;
                                        GrEmplDimBuilt.ChangeCompany(GtSourceCompany);
                                    until GrEmplDimBuilt.Next = 0;
                                end;
                                Message(TgText606, GrEmplDimBuilt.TableCaption);
                            end;
                        end;
                    end;
                }
                action("<Action342>")
                {
                    ApplicationArea = All;
                    Caption = 'Approval Level';
                    Enabled = GbPermissionEnabled;

                    trigger OnAction()
                    begin
                        if GcPassword <> 'TOUAREG' then begin
                            Message(TgText900);
                            exit;
                        end;
                        if GoFunction = GoFunction::Initialisieren then begin
                            if Confirm(TgText602, false, GrApprLevel8.TableCaption) then begin
                                GrApprLevel8.Reset;
                                if GrApprLevel8.Find('-') then begin
                                    GrApprLevel8.DeleteAll;
                                end;
                                Message(TgText600, GrApprLevel8.TableCaption);
                            end;
                        end else begin
                            if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                                Error(TgText604);
                            end else begin
                                if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                    Error(TgText604);
                                end;
                            end;
                            if Confirm(TgText605, false, GrApprLevel8.TableCaption) then begin
                                GvApprLevel8.ChangeCompany(GtDestCompany);
                                GvApprLevel8.Reset;
                                if GvApprLevel8.Find('-') then begin
                                    GvApprLevel8.DeleteAll;
                                end;
                                GrApprLevel8.ChangeCompany(GtSourceCompany);
                                GrApprLevel8.Reset;
                                if GrApprLevel8.Find('-') then begin
                                    repeat
                                        GvApprLevel8.ChangeCompany(GtDestCompany);
                                        GvApprLevel8.Copy(GrApprLevel8);
                                        GvApprLevel8.Insert;
                                        GrApprLevel8.ChangeCompany(GtSourceCompany);
                                    until GrApprLevel8.Next = 0;
                                end;
                                Message(TgText606, GrApprLevel8.TableCaption);
                            end;
                        end;
                    end;
                }
                action("<Action343>")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Workflow Line';
                    Enabled = GbPermissionEnabled;

                    trigger OnAction()
                    begin
                        if GcPassword <> 'TOUAREG' then begin
                            Message(TgText900);
                            exit;
                        end;
                        if GoFunction = GoFunction::Initialisieren then begin
                            if Confirm(TgText602, false, GrEmplWorkflowLine8.TableCaption) then begin
                                GrEmplWorkflowLine8.Reset;
                                if GrEmplWorkflowLine8.Find('-') then begin
                                    GrEmplWorkflowLine8.DeleteAll;
                                end;
                                Message(TgText600, GrEmplWorkflowLine8.TableCaption);
                            end;
                        end else begin
                            if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                                Error(TgText604);
                            end else begin
                                if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                    Error(TgText604);
                                end;
                            end;
                            if Confirm(TgText605, false, GrEmplWorkflowLine8.TableCaption) then begin
                                GvEmplWorkflowLine8.ChangeCompany(GtDestCompany);
                                GvEmplWorkflowLine8.Reset;
                                if GvEmplWorkflowLine8.Find('-') then begin
                                    GvEmplWorkflowLine8.DeleteAll;
                                end;
                                GrEmplWorkflowLine8.ChangeCompany(GtSourceCompany);
                                GrEmplWorkflowLine8.Reset;
                                if GrEmplWorkflowLine8.Find('-') then begin
                                    repeat
                                        GvEmplWorkflowLine8.ChangeCompany(GtDestCompany);
                                        GvEmplWorkflowLine8.Copy(GrEmplWorkflowLine8);
                                        GvEmplWorkflowLine8.Insert;
                                        GrEmplWorkflowLine8.ChangeCompany(GtSourceCompany);
                                    until GrEmplWorkflowLine8.Next = 0;
                                end;
                                Message(TgText606, GrEmplWorkflowLine8.TableCaption);
                            end;
                        end;
                    end;
                }
                action("<Action344>")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Dimension Line';
                    Enabled = GbPermissionEnabled;

                    trigger OnAction()
                    begin
                        if GcPassword <> 'TOUAREG' then begin
                            Message(TgText900);
                            exit;
                        end;
                        if GoFunction = GoFunction::Initialisieren then begin
                            if Confirm(TgText602, false, GrEmplDimLine.TableCaption) then begin
                                GrEmplDimLine.Reset;
                                if GrEmplDimLine.Find('-') then begin
                                    GrEmplDimLine.DeleteAll;
                                end;
                                Message(TgText600, GrEmplDimLine.TableCaption);
                            end;
                        end else begin
                            if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                                Error(TgText604);
                            end else begin
                                if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                    Error(TgText604);
                                end;
                            end;
                            if Confirm(TgText605, false, GrEmplDimLine.TableCaption) then begin
                                GvEmplDimLine.ChangeCompany(GtDestCompany);
                                GvEmplDimLine.Reset;
                                if GvEmplDimLine.Find('-') then begin
                                    GvEmplDimLine.DeleteAll;
                                end;
                                GrEmplDimLine.ChangeCompany(GtSourceCompany);
                                GrEmplDimLine.Reset;
                                if GrEmplDimLine.Find('-') then begin
                                    repeat
                                        GvEmplDimLine.ChangeCompany(GtDestCompany);
                                        GvEmplDimLine.Copy(GrEmplDimLine);
                                        GvEmplDimLine.Insert;
                                        GrEmplDimLine.ChangeCompany(GtSourceCompany);
                                    until GrEmplDimLine.Next = 0;
                                end;
                                Message(TgText606, GrEmplDimLine.TableCaption);
                            end;
                        end;
                    end;
                }
                action("<Action345>")
                {
                    ApplicationArea = All;
                    Caption = 'Workflow';
                    Enabled = GbPermissionEnabled;

                    trigger OnAction()
                    begin
                        if GcPassword <> 'TOUAREG' then begin
                            Message(TgText900);
                            exit;
                        end;
                        if GoFunction = GoFunction::Initialisieren then begin
                            if Confirm(TgText602, false, GrWorkflow8.TableCaption) then begin
                                GrWorkflow8.Reset;
                                if GrWorkflow8.Find('-') then begin
                                    GrWorkflow8.DeleteAll;
                                end;
                                GrWorkflowLine8.Reset;
                                if GrWorkflowLine8.Find('-') then begin
                                    GrWorkflowLine8.DeleteAll;
                                end;
                                Message(TgText600, GrWorkflow8.TableCaption);
                            end;
                        end else begin
                            if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                                Error(TgText604);
                            end else begin
                                if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                    Error(TgText604);
                                end;
                            end;
                            if Confirm(TgText605, false, GrWorkflow8.TableCaption) then begin
                                GvWorkflow8.ChangeCompany(GtDestCompany);
                                GvWorkflow8.Reset;
                                if GvWorkflow8.Find('-') then begin
                                    GvWorkflow8.DeleteAll;
                                end;
                                GrWorkflow8.ChangeCompany(GtSourceCompany);
                                GrWorkflow8.Reset;
                                if GrWorkflow8.Find('-') then begin
                                    repeat
                                        GvWorkflow8.ChangeCompany(GtDestCompany);
                                        GvWorkflow8.Copy(GrWorkflow8);
                                        GvWorkflow8.Insert;
                                        GrWorkflow8.ChangeCompany(GtSourceCompany);
                                    until GrWorkflow8.Next = 0;
                                end;
                                GvWorkflowLine8.ChangeCompany(GtDestCompany);
                                GvWorkflowLine8.Reset;
                                if GvWorkflowLine8.Find('-') then begin
                                    GvWorkflowLine8.DeleteAll;
                                end;
                                GrWorkflowLine8.ChangeCompany(GtSourceCompany);
                                GrWorkflowLine8.Reset;
                                if GrWorkflowLine8.Find('-') then begin
                                    repeat
                                        GvWorkflowLine8.ChangeCompany(GtDestCompany);
                                        GvWorkflowLine8.Copy(GrWorkflowLine8);
                                        GvWorkflowLine8.Insert;
                                        GrWorkflowLine8.ChangeCompany(GtSourceCompany);
                                    until GrWorkflowLine8.Next = 0;
                                end;
                                Message(TgText606, GrWorkflowLine8.TableCaption);
                            end;
                        end;
                    end;
                }
                action("<Action346>")
                {
                    ApplicationArea = All;
                    Caption = 'Employee Group';
                    Enabled = GbPermissionEnabled;

                    trigger OnAction()
                    begin
                        if GcPassword <> 'TOUAREG' then begin
                            Message(TgText900);
                            exit;
                        end;
                        if GoFunction = GoFunction::Initialisieren then begin
                            if Confirm(TgText602, false, GrEmplGroup8.TableCaption) then begin
                                GrEmplGroup8.Reset;
                                if GrEmplGroup8.Find('-') then begin
                                    GrEmplGroup8.DeleteAll;
                                end;
                                GrEmplGroupLine8.Reset;
                                if GrEmplGroupLine8.Find('-') then begin
                                    GrEmplGroupLine8.DeleteAll;
                                end;
                                Message(TgText600, GrEmplGroup8.TableCaption);
                            end;
                        end else begin
                            if (GtSourceCompany = '') or (GtDestCompany = '') then begin
                                Error(TgText604);
                            end else begin
                                if (GrCompany.Get(GtSourceCompany) = false) or (GrCompany.Get(GtDestCompany) = false) then begin
                                    Error(TgText604);
                                end;
                            end;
                            if Confirm(TgText605, false, GrEmplGroup8.TableCaption) then begin
                                GvEmplGroup8.ChangeCompany(GtDestCompany);
                                GvEmplGroup8.Reset;
                                if GvEmplGroup8.Find('-') then begin
                                    GvEmplGroup8.DeleteAll;
                                end;
                                GrEmplGroup8.ChangeCompany(GtSourceCompany);
                                GrEmplGroup8.Reset;
                                if GrEmplGroup8.Find('-') then begin
                                    repeat
                                        GvEmplGroup8.ChangeCompany(GtDestCompany);
                                        GvEmplGroup8.Copy(GrEmplGroup8);
                                        GvEmplGroup8.Insert;
                                        GrEmplGroup8.ChangeCompany(GtSourceCompany);
                                    until GrEmplGroup8.Next = 0;
                                end;
                                GvEmplGroupLine8.ChangeCompany(GtDestCompany);
                                GvEmplGroupLine8.Reset;
                                if GvEmplGroupLine8.Find('-') then begin
                                    GvEmplGroupLine8.DeleteAll;
                                end;
                                GrEmplGroupLine8.ChangeCompany(GtSourceCompany);
                                GrEmplGroupLine8.Reset;
                                if GrEmplGroupLine8.Find('-') then begin
                                    repeat
                                        GvEmplGroupLine8.ChangeCompany(GtDestCompany);
                                        GvEmplGroupLine8.Copy(GrEmplGroupLine8);
                                        GvEmplGroupLine8.Insert;
                                        GrEmplGroupLine8.ChangeCompany(GtSourceCompany);
                                    until GrEmplGroupLine8.Next = 0;
                                end;
                                Message(TgText606, GrEmplGroupLine8.TableCaption);
                            end;
                        end;
                    end;
                }
            }
        }
    }


    //Unsupported feature: Property Modification (Subtype) on "GrUserLine(Variable 1113500402)".

    //var
    //>>>> ORIGINAL VALUE:
    //GrUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GrUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Subtype) on "GvUserLine(Variable 1113500401)".

    //var
    //>>>> ORIGINAL VALUE:
    //GvUserLine : "User Line/T";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GvUserLine : "User Line Vol.1/T";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (OptionString) on "GoEmplFieldDefault(Variable 1113500040)".

    //var
    //>>>> ORIGINAL VALUE:
    //GoEmplFieldDefault : " ","P-Nr.->Id-Nr.","Pass.Nr","Pass.Id","Pass.lös.","Id-Nr.","Id-Nr.lös.","Suchb.","Suchb.lös.",Name,"Beg.Planf.","Ende Planf.","Init Null-Werte","Tarifurl.","Tarifurl.nach Alter/Jahr","Mandanten kop.","Id-Nr.ohne Null","Alle inaktiv","Alle aktiv",Individual,"Ltzt.Verarb.";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GoEmplFieldDefault : ,"E-No.->Ident-No.","Passw.No","Passw.Id","Del.Passw.","Ident-No.","Del.Ident-No.","Search Item","Del.Search Item",Name,"Begin Plan Cont.","End Plan Cont.","Del.Init-Values",Vacation,"Vacation Age/Years","Companies copy","Id-No.without Zero","All inactive","All active",Individual,"Last Proc.";
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "TgText903(Variable 1113500055)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgText903 : DEU=Falsches Passwort - So nicht!;ENU=Wrong Password - No you do not!;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgText903 : DEU=Falsches Passwort - Keine Ahnung von Schlangen, wie?;ENU=Wrong Password - No you do not!;
    //Variable type has not been exported.

    var
        GuToolServices: Codeunit "ToolServices/TM";

    var
        GrUserLine2: Record "User Line Vol.2/T";
        GvUserLine2: Record "User Line Vol.2/T";
        GrUserLineTM: Record "UserLine/TM";
        GrPermUserLine: Record "Permission User Line/T";
        GvPermUserLine: Record "Permission User Line/T";
        GrPermRole: Record "Permission Role/T";
        GvPermRole: Record "Permission Role/T";
        GrPermRoleLine: Record "Permission Role Line/T";
        GvPermRoleLine: Record "Permission Role Line/T";

    var
        GrTermUpload: Record "Terminal Upload/T";
        GvTermUpload: Record "Terminal Upload/T";
        GrTermDownload: Record "Terminal Download/T";
        GvTermDownload: Record "Terminal Download/T";
        GrFileUpload: Record "File Upload/T";
        GvFileUpload: Record "File Upload/T";
        GrFileDownload: Record "File Download/T";
        GvFileDownload: Record "File Download/T";
        GrADWorkflow8: Record "Absent Days Workflow/8";
        GvADWorkflow8: Record "Absent Days Workflow/8";
        GrADWorkflowLine8: Record "Absent Days Workflow Line/8";
        GvADWorkflowLine8: Record "Absent Days Workflow Line/8";
        GrADApproval8: Record "Absent Days Approval/8";
        GvADApproval8: Record "Absent Days Approval/8";
        GrEmplDimBuilt: Record "Employee Dimension Built/T";
        GvEmplDimBuilt: Record "Employee Dimension Built/T";
        GrApprLevel8: Record "Approval Level/8";
        GvApprLevel8: Record "Approval Level/8";
        GrEmplWorkflowLine8: Record "Employee Workflow Line/8";
        GvEmplWorkflowLine8: Record "Employee Workflow Line/8";
        GrEmplDimLine: Record "Employee Dimension Line/T";
        GvEmplDimLine: Record "Employee Dimension Line/T";
        GrWorkflow8: Record "Workflow/8";
        GvWorkflow8: Record "Workflow/8";
        GrWorkflowLine8: Record "Workflow Line/8";
        GvWorkflowLine8: Record "Workflow Line/8";
        GrEmplGroup8: Record "Employee Group/8";
        GvEmplGroup8: Record "Employee Group/8";
        GrEmplGroupLine8: Record "Employee Group Line/8";
        GvEmplGroupLine8: Record "Employee Group Line/8";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GoTool: Option " ",OrgFormToTableSync,OrgFormToDimensionSync,EmployeeToDimensionSyncSTD,EmployeeToDimensionSyncTM,DimensionToOrgFormSync,PermissionInit,PermissionFill,PermissionSync,CheckPasswordTemporary,PermissionReorg;
        GcPasswordTB: Code[20];
        TgConstHISTORY: Label 'HISTORY';
        TgConstWORKFLOW: Label 'WORKFLOW';
        TgConstWORKFLOWLINE: Label 'WORKFLOWLINE';
        GtPasswordTemp: Text[8];


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuStdServices.TvUserAccessCheck('F5056505');
        GuStdServices.TvUserAccessCheck('F5056507');

        if GrSetup.Get('1') then;
        if GrSetup2.Get('1') then;
        #6..145
        end else begin
          GtStyleExprLicensedToDateCompany := 'Standard';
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
        #3..148

        if UpperCase(UserId) = 'TEMPRAS\PETER ORTMANN' then begin
          GcPassword := 'TOUAREG';
          GcPasswordDV := 'MAMBA';
          GcPasswordTB := 'MUNGO';
        end;
        */
        //end;


        //Unsupported feature: Code Modification on "Calculate(PROCEDURE 3)".

        //procedure Calculate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmployee.Reset;
        if GtFilterEmployee <> '' then
          GrEmployee.SetFilter(GrEmployee."No.",GtFilterEmployee);
        #4..30
        if GrEmployee.Find('-') then begin
          repeat
            case GoEmplFieldDefault of
              GoEmplFieldDefault::"P-Nr.->Id-Nr.":
                begin
                  GrEmployee."ID No." := GrEmployee."No.";
                  GrEmployee.Modify;
                end;
              GoEmplFieldDefault::"Pass.Nr":
                begin
                  if GrEmployee."No." <> '' then begin
                    GrEmployee."Soft Terminal Password" := GrEmployee."No.";
                    GrEmployee.Modify;
                  end;
                end;
              GoEmplFieldDefault::"Pass.Id":
                begin
                  if GrEmployee."ID No." <> '' then begin
                    GrEmployee."Soft Terminal Password" := GrEmployee."ID No.";
                    GrEmployee.Modify;
                  end;
                end;
              GoEmplFieldDefault::"Pass.lös.":
                begin
                  GrEmployee."Soft Terminal Password" := '';
                  GrEmployee.Modify;
                end;
              GoEmplFieldDefault::"Id-Nr.":
                begin
                  if (GrEmployee."All Modules Inactive" = true) or (GrEmployee."Terminal Acquisition Inactive" = true) then begin
                    GrEmployee."ID No." := Format(LiIdentPseudo);
        #62..66
                    LiIdent := LiIdent + 1;
                  end;
                end;
              GoEmplFieldDefault::"Id-Nr.lös.":
                begin
                  GrEmployee."ID No." := '';
                  GrEmployee.Modify;
                end;
              GoEmplFieldDefault::"Suchb.":
                begin
                  GrEmployee."Search Item" := PadStr(GrEmployee.Name,30);
                  GrEmployee.Modify;
                end;
              GoEmplFieldDefault::"Suchb.lös.":
                begin
                  GrEmployee."Search Item" := '';
                  GrEmployee.Modify;
        #84..114
                  end;
                  GrEmployee.Modify;
                end;
              GoEmplFieldDefault::"Beg.Planf.":
                begin
                  if GdBegPlanCont <> 0D then begin
                    GrEmployee."Begin of Plan Continuation" := GdBegPlanCont;
                  end else begin
                    GrEmployee."Begin of Plan Continuation" := GrSetup."GE/Begin of Current Period";
                  end;
                  GrEmployee.Modify;
                end;
              GoEmplFieldDefault::"Ende Planf.":
                begin
                  if GdEndPlanCont <> 0D then begin
                    GrEmployee."End of Last Plan Continuation" := GdEndPlanCont;
                  end;
                  GrEmployee.Modify;
                end;
              GoEmplFieldDefault::"Ltzt.Verarb.":
                begin
                  if GdLtztProc <> 0D then begin
                    GrEmployee."Date of Last Processing" := GdLtztProc;
                  end;
                  GrEmployee.Modify;
                end;
              GoEmplFieldDefault::"Init Null-Werte":
                begin
                  if GrEmployee."Department No." = '0' then begin
                    GrEmployee."Department No." := '';
        #145..176
                    GrEmployee.Modify;
                  end;
                end;
              GoEmplFieldDefault::"Tarifurl.":
                begin
                  GrEmployee."Std. Vac. Entitlem. Days" := GnVal;
                  GrEmployee.Modify;
                end;
              GoEmplFieldDefault::"Tarifurl.nach Alter/Jahr":
                begin
                  GrSetup2.Get('1');
                  GuStdServices.ReadYear(GrEmployee,LdBegActYear,LdEndActYear);
        #189..397
                    FillRemVac;
                  end;
                end;
              GoEmplFieldDefault::"Mandanten kop.":
                begin
                  if GrSetup2."GE/Copy Company Employees" > 0 then begin
                    GuExpServicesFDC.CompanyCopy(GrEmployee,CompanyName);
                  end;
                end;
              GoEmplFieldDefault::"Id-Nr.ohne Null":
                begin
                  if GrEmployee."ID No." <> '' then begin
                    Evaluate(LiIdent,GrEmployee."ID No.");
                    GrEmployee."ID No." := Format(LiIdent);
                    GrEmployee.Modify;
                  end;
                end;
              GoEmplFieldDefault::"Alle inaktiv":
                begin
                  GrEmployee."All Modules Inactive" := true;
                  GrEmployee.Modify;
                end;
              GoEmplFieldDefault::"Alle aktiv":
                begin
                  GrEmployee."All Modules Inactive" := false;
                  GrEmployee.Modify;
        #424..931
            repeat
              GrEmplFieldLine.Reset;
              GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
              GrEmplFieldLine.SetFilter(GrEmplFieldLine."Empl. Field No.",'%1|%2','WORKFLOW','WORKFLOWLINE');
              if GrEmplFieldLine.Find('-') then begin
                repeat
                  GrEmplFieldLine.DeleteAll;
                until GrEmplFieldLine.Next = 0;
              end;
            until GrEmployee.Next = 0;
          end;
        #943..1040

        if GbCreateHistory then begin
          GrEmplFieldLine.Reset;
          GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
          if GrEmplFieldLine.Find('-') then begin
            if Confirm(TgText908,false) then begin
              ReadHistory;
        #1048..1059
          GrRemarkLine.RESET;
          GrRemarkLine.SETRANGE(GrRemarkLine."Table Name",GrRemarkLine."Table Name"::"Log/T");
          IF GrRemarkLine.FIND('-') THEN BEGIN
            REPEAT
              GrRemarkLine.DELETEALL;
            UNTIL GrRemarkLine.NEXT = 0;
          END;
          GrProtokollierung.RESET;
          IF GrProtokollierung.FIND('-') THEN BEGIN
        #1069..1417
        end;

        Message(TgText901);
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..33
              GoEmplFieldDefault::"E-No.->Ident-No.":
        #35..38
              GoEmplFieldDefault::"Passw.No":
        #40..45
              GoEmplFieldDefault::"Passw.Id":
        #47..52
              GoEmplFieldDefault::"Del.Passw.":
        #54..57
              GoEmplFieldDefault::"Ident-No.":
        #59..69
              GoEmplFieldDefault::"Del.Ident-No.":
        #71..74
              GoEmplFieldDefault::"Search Item":
        #76..79
              GoEmplFieldDefault::"Del.Search Item":
        #81..117
              GoEmplFieldDefault::"Begin Plan Cont.":
        #119..126
              GoEmplFieldDefault::"End Plan Cont.":
        #128..133
              GoEmplFieldDefault::"Last Proc.":
        #135..140
              GoEmplFieldDefault::"Del.Init-Values":
        #142..179
              GoEmplFieldDefault::Vacation:
        #181..184
              GoEmplFieldDefault::"Vacation Age/Years":
        #186..400
              GoEmplFieldDefault::"Companies copy":
        #402..406
              GoEmplFieldDefault::"Id-No.without Zero":
        #408..414
              GoEmplFieldDefault::"All inactive":
        #416..419
              GoEmplFieldDefault::"All active":
        #421..934
              GrEmplFieldLine.SetFilter(GrEmplFieldLine."Empl. Field No.",'%1|%2',TgConstWORKFLOW,TgConstWORKFLOWLINE);
              if GrEmplFieldLine.Find('-') then begin
                GrEmplFieldLine.DeleteAll;
        #940..1043
          GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #1045..1062
            GrRemarkLine.DELETEALL;
        #1066..1420
        */
        //end;


        //Unsupported feature: Code Modification on "FillHistory(PROCEDURE 5)".

        //procedure FillHistory();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmplField.Reset;
        GrEmplField.SetRange(GrEmplField."Org-Form Code",'HISTORY');
        GrEmplField.SetRange(GrEmplField."Org-Form Type",10);
        if not GrEmplField.Find('-') then begin
          GrEmplField.Init;
          GrEmplField."Org-Form Code" := 'HISTORY';
          GrEmplField."Org-Form Type" := 10;
          GrEmplField.Insert;
          GrEmplField.Description := TgText500;
        #10..485
        end;

        if GrEmployee."Std. Vac. Entitlem. Days" <> 0 then begin
          LoVacField := LoVacField::Tarif;
          FillHistoryVac1(LoVacField,GrEmployee."Std. Vac. Entitlem. Days",0);
        end;

        #493..525
        end;

        if GrEmployee."Standard Vac. Entitlement Hrs." <> 0 then begin
          LoVacField := LoVacField::"Tarif S";
          FillHistoryVac1(LoVacField,GrEmployee."Standard Vac. Entitlement Hrs.",0);
        end;

        #533..553
          LoVacField := LoVacField::"Ü-Sonder S";
          FillHistoryVac1(LoVacField,GrEmployee."Spec. Vac.2 Hours Car. Fwd.",0);
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrEmplField.Reset;
        GrEmplField.SetRange(GrEmplField."Org-Form Code",TgConstHISTORY);
        #3..5
          GrEmplField."Org-Form Code" := TgConstHISTORY;
        #7..488
          LoVacField := LoVacField::Urlaub;
        #490..528
          LoVacField := LoVacField::"Urlaub S";
        #530..556
        */
        //end;


        //Unsupported feature: Code Modification on "FillHistoryDate1(PROCEDURE 1113500013)".

        //procedure FillHistoryDate1();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LiLineNo := 10000;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        if GrEmplFieldLine.Find('+') then begin
          repeat
            LiLineNo := GrEmplFieldLine."Line No." + 10000;
          until GrEmplFieldLine.Next = 0;
        end;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
        if not GrEmplFieldLine.Find('-') then begin
          GrEmplFieldLine.Init;
          GrEmplFieldLine."Employee No." := GrEmployee."No.";
          GrEmplFieldLine."Empl. Field No." := 'HISTORY';
          GrEmplFieldLine."Line No." := LiLineNo;
          GrEmplFieldLine.Insert;
        end;
        #21..26
        GrEmplFieldLine."Time of Last Change" := Time;
        GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
        GrEmplFieldLine.Modify;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        if GrEmplFieldLine.FindLast then begin
        #6..11
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #13..16
          GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
        #18..29
        */
        //end;


        //Unsupported feature: Code Modification on "FillHistoryDecimal1(PROCEDURE 1113500012)".

        //procedure FillHistoryDecimal1();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LiLineNo := 10000;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        if GrEmplFieldLine.Find('+') then begin
          repeat
            LiLineNo := GrEmplFieldLine."Line No." + 10000;
          until GrEmplFieldLine.Next = 0;
        end;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
        if not GrEmplFieldLine.Find('-') then begin
          GrEmplFieldLine.Init;
          GrEmplFieldLine."Employee No." := GrEmployee."No.";
          GrEmplFieldLine."Empl. Field No." := 'HISTORY';
          GrEmplFieldLine."Line No." := LiLineNo;
          GrEmplFieldLine.Insert;
        end;
        #21..26
        GrEmplFieldLine."Time of Last Change" := Time;
        GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
        GrEmplFieldLine.Modify;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        if GrEmplFieldLine.FindLast then begin
        #6..11
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #13..16
          GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
        #18..29
        */
        //end;


        //Unsupported feature: Code Modification on "FillHistoryCode1(PROCEDURE 1113500011)".

        //procedure FillHistoryCode1();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LiLineNo := 10000;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        if GrEmplFieldLine.Find('+') then begin
          repeat
            LiLineNo := GrEmplFieldLine."Line No." + 10000;
          until GrEmplFieldLine.Next = 0;
        end;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
        if not GrEmplFieldLine.Find('-') then begin
          GrEmplFieldLine.Init;
          GrEmplFieldLine."Employee No." := GrEmployee."No.";
          GrEmplFieldLine."Empl. Field No." := 'HISTORY';
          GrEmplFieldLine."Line No." := LiLineNo;
          GrEmplFieldLine.Insert;
        end;
        #21..26
        GrEmplFieldLine."Time of Last Change" := Time;
        GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
        GrEmplFieldLine.Modify;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        if GrEmplFieldLine.FindLast then begin
        #6..11
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #13..16
          GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
        #18..29
        */
        //end;


        //Unsupported feature: Code Modification on "FillHistoryText1(PROCEDURE 1113500010)".

        //procedure FillHistoryText1();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LiLineNo := 10000;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        if GrEmplFieldLine.Find('+') then begin
          repeat
            LiLineNo := GrEmplFieldLine."Line No." + 10000;
          until GrEmplFieldLine.Next = 0;
        end;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
        if not GrEmplFieldLine.Find('-') then begin
          GrEmplFieldLine.Init;
          GrEmplFieldLine."Employee No." := GrEmployee."No.";
          GrEmplFieldLine."Empl. Field No." := 'HISTORY';
          GrEmplFieldLine."Line No." := LiLineNo;
          GrEmplFieldLine.Insert;
        end;
        #21..26
        GrEmplFieldLine."Time of Last Change" := Time;
        GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
        GrEmplFieldLine.Modify;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        if GrEmplFieldLine.FindLast then begin
        #6..11
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #13..16
          GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
        #18..29
        */
        //end;


        //Unsupported feature: Code Modification on "FillHistoryOrgForm1(PROCEDURE 1113500006)".

        //procedure FillHistoryOrgForm1();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LiLineNo := 10000;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        if GrEmplFieldLine.Find('+') then begin
          repeat
            LiLineNo := GrEmplFieldLine."Line No." + 10000;
          until GrEmplFieldLine.Next = 0;
        end;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
        if not GrEmplFieldLine.Find('-') then begin
          GrEmplFieldLine.Init;
          GrEmplFieldLine."Employee No." := GrEmployee."No.";
          GrEmplFieldLine."Empl. Field No." := 'HISTORY';
          GrEmplFieldLine."Line No." := LiLineNo;
          GrEmplFieldLine.Insert;
        end;
        #21..25
        GrEmplFieldLine."Time of Last Change" := Time;
        GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
        GrEmplFieldLine.Modify;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        if GrEmplFieldLine.FindLast then begin
        #6..11
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #13..16
          GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
        #18..28
        */
        //end;


        //Unsupported feature: Code Modification on "FillHistoryOrgForm2(PROCEDURE 1113500005)".

        //procedure FillHistoryOrgForm2();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Org-Form History",PoOrgForm);
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Org-Value History",PcxRecCode);
        if GrEmplFieldLine.Find('-') then begin
        #7..14
            end;
          until GrEmplFieldLine.Next = 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #4..17
        */
        //end;


        //Unsupported feature: Code Modification on "FillHistoryOrgForm3(PROCEDURE 1113500004)".

        //procedure FillHistoryOrgForm3();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*

        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Org-Form History",PoOrgForm);
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Org-Value History",PcxRecCode);
        if GrEmplFieldLine.Find('-') then begin
        #8..18
        LiLineNo := 10000;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        if GrEmplFieldLine.Find('+') then begin
          repeat
            LiLineNo := GrEmplFieldLine."Line No." + 10000;
          until GrEmplFieldLine.Next = 0;
        end;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
        if not GrEmplFieldLine.Find('-') then begin
          GrEmplFieldLine.Init;
          GrEmplFieldLine."Employee No." := GrEmployee."No.";
          GrEmplFieldLine."Empl. Field No." := 'HISTORY';
          GrEmplFieldLine."Line No." := LiLineNo;
          GrEmplFieldLine.Insert;
        end;
        #39..43
        GrEmplFieldLine."Time of Last Change" := Time;
        GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
        GrEmplFieldLine.Modify;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #5..21
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        if GrEmplFieldLine.FindLast then begin
        #24..29
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #31..34
          GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
        #36..46
        */
        //end;


        //Unsupported feature: Code Modification on "FillHistoryVac1(PROCEDURE 1113500003)".

        //procedure FillHistoryVac1();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        LiLineNo := 10000;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        if GrEmplFieldLine.Find('+') then begin
          repeat
            LiLineNo := GrEmplFieldLine."Line No." + 10000;
          until GrEmplFieldLine.Next = 0;
        end;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
        if not GrEmplFieldLine.Find('-') then begin
          GrEmplFieldLine.Init;
          GrEmplFieldLine."Employee No." := GrEmployee."No.";
          GrEmplFieldLine."Empl. Field No." := 'HISTORY';
          GrEmplFieldLine."Line No." := LiLineNo;
          GrEmplFieldLine.Insert;
        end;
        #21..25
        GrEmplFieldLine."Time of Last Change" := Time;
        GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
        GrEmplFieldLine.Modify;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        if GrEmplFieldLine.FindLast then begin
        #6..11
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #13..16
          GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
        #18..28
        */
        //end;


        //Unsupported feature: Code Modification on "FillHistoryVac2(PROCEDURE 1113500002)".

        //procedure FillHistoryVac2();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Vacation Field",PoVacField);
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Vacation Value",PnxRecDecimal);
        if GrEmplFieldLine.Find('-') then begin
        #7..14
            end;
          until GrEmplFieldLine.Next = 0;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #4..17
        */
        //end;


        //Unsupported feature: Code Modification on "FillHistoryVac3(PROCEDURE 1113500001)".

        //procedure FillHistoryVac3();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Vacation Field",PoVacField);
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Vacation Value",PnxRecDecimal);
        if GrEmplFieldLine.Find('-') then begin
        #7..17
        LiLineNo := 10000;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        if GrEmplFieldLine.Find('+') then begin
          repeat
            LiLineNo := GrEmplFieldLine."Line No." + 10000;
          until GrEmplFieldLine.Next = 0;
        end;
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",'HISTORY');
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Line No.",LiLineNo);
        if not GrEmplFieldLine.Find('-') then begin
          GrEmplFieldLine.Init;
          GrEmplFieldLine."Employee No." := GrEmployee."No.";
          GrEmplFieldLine."Empl. Field No." := 'HISTORY';
          GrEmplFieldLine."Line No." := LiLineNo;
          GrEmplFieldLine.Insert;
        end;
        #38..42
        GrEmplFieldLine."Time of Last Change" := Time;
        GrEmplFieldLine."User No. of Last Change" := UpperCase(UserId);
        GrEmplFieldLine.Modify;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        GrEmplFieldLine.Reset;
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Employee No.",GrEmployee."No.");
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #4..20
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        if GrEmplFieldLine.FindLast then begin
        #23..28
        GrEmplFieldLine.SetRange(GrEmplFieldLine."Empl. Field No.",TgConstHISTORY);
        #30..33
          GrEmplFieldLine."Empl. Field No." := TgConstHISTORY;
        #35..45
        */
        //end;

    procedure StartToolBox()
    begin
        case GoTool of
            GoTool::OrgFormToTableSync:
                begin
                    GuToolServices.OrgFormToTableSync;
                end;
            GoTool::OrgFormToDimensionSync:
                begin
                    GuToolServices.OrgFormToDimensionSync;
                end;
            GoTool::EmployeeToDimensionSyncSTD:
                begin
                    GuToolServices.EmployeeToDimensionSyncSTD;
                end;
            GoTool::EmployeeToDimensionSyncTM:
                begin
                    GuToolServices.EmployeeToDimensionSyncTM;
                end;
            GoTool::DimensionToOrgFormSync:
                begin
                    GuToolServices.DimensionToOrgFormSync;
                end;
            GoTool::PermissionInit:
                begin
                    GuToolServices.PermissionInit;
                end;
            GoTool::PermissionFill:
                begin
                    GuToolServices.PermissionFill;
                end;
            GoTool::PermissionSync:
                begin
                    GuToolServices.PermissionSync;
                end;
            GoTool::CheckPasswordTemporary:
                begin
                    GuToolServices.CheckPasswordTemporary(GtPasswordTemp);
                end;
            GoTool::PermissionReorg:
                begin
                    GuToolServices.PermissionReorg;
                end;
        end;
    end;

    //Unsupported feature: Property Modification (OptionString) on "Calculate(PROCEDURE 3).LoVacField(Variable 1113500018)".


    //Unsupported feature: Property Modification (OptionString) on "FillHistory(PROCEDURE 5).LoVacField(Variable 1113500000)".


    //Unsupported feature: Property Modification (OptionString) on "FillHistoryVac1(PROCEDURE 1113500003).PoVacField(Parameter 1113500000)".


    //Unsupported feature: Property Modification (OptionString) on "FillHistoryVac2(PROCEDURE 1113500002).PoVacField(Parameter 1113500000)".


    //Unsupported feature: Property Modification (OptionString) on "FillHistoryVac3(PROCEDURE 1113500001).PoVacField(Parameter 1113500000)".

}

