pageextension 50609 HISpageextension50609 extends "Table Initialization/TM"
{

    //Unsupported feature: Property Insertion (ApplicationArea) on ""Table Initialization/TM"(Page 5056838)".


    //Unsupported feature: Property Insertion (UsageCategory) on ""Table Initialization/TM"(Page 5056838)".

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
        modify("Data Default")
        {

            //Unsupported feature: Property Modification (Name) on ""Data Default"(Control 1113500095)".

            Caption = 'Tool-Box';
        }
        modify(GcPasswordDV)
        {

            //Unsupported feature: Property Modification (Name) on "GcPasswordDV(Control 1113500094)".

            Caption = 'Passwort Tool-Box';
            ToolTip = '... who kills the cobra';

            //Unsupported feature: Property Modification (SourceExpr) on "GcPasswordDV(Control 1113500094)".

            ApplicationArea = All;
        }
        modify("<GoTool>")
        {
            OptionCaption = ' ,EmplCalcAttachmentUpdate,SetStatusHistory,EmplFieldLineWorkflowSync,OrgFormToTableSync,OrgFormToDimensionSync,EmployeeToDimensionSyncSTD,EmployeeToDimensionSyncTM,DimensionToOrgFormSync,PermissionInit,PermissionFill,PermissionSync,CheckPasswordTemporary,PermissionReorg';
            ApplicationArea = All;
        }
    }
    actions
    {
        modify("<Action1113500042>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action221>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action222>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action223>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action224>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action225>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action226>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action227>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action228>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action229>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action230>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action231>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action232>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action233>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action234>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action235>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action236>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action237>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action238>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action239>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action240>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action241>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action243>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action244>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action245>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action246>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action247>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action248>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action249>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action250>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action251>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action1113500110>")
        {
            ApplicationArea = All;
            Enabled = GbPermissionEnabled;
        }
        modify("<Action123>")
        {
            Visible = false;
        }
        modify("<Action1113500001>")
        {
            Visible = false;
        }

        //Unsupported feature: Code Modification on ""<Action1113500042>"(Action 1113500042).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText603,false) then begin
            GwWindowMain.Open(TgField001);

            GwWindowMain.Update(1,GrEmployee.TableCaption);
            GrEmployee.Reset;
            if GrEmployee.Find('-') then begin
              repeat
                GrEmployee.DeleteAll;
              until GrEmployee.Next = 0;
            end;

            GwWindowMain.Update(1,GrSetupTM.TableCaption);
            GrSetupTM.Reset;
            if GrSetupTM.Find('-') then begin
              repeat
                GrSetupTM.DeleteAll;
              until GrSetupTM.Next = 0;
            end;

            GwWindowMain.Update(1,GrUserLineTM.TableCaption);
            GrUserLineTM.Reset;
            if GrUserLineTM.Find('-') then begin
              repeat
                GrUserLineTM.DeleteAll;
              until GrUserLineTM.Next = 0;
            end;

            GwWindowMain.Update(1,GrDimCode.TableCaption);
            GrDimCode.Reset;
            if GrDimCode.Find('-') then begin
              repeat
                GrDimCode.DeleteAll;
              until GrDimCode.Next = 0;
            end;

            GwWindowMain.Update(1,GrDimValue.TableCaption);
            GrDimValue.Reset;
            if GrDimValue.Find('-') then begin
              repeat
                GrDimValue.DeleteAll;
              until GrDimValue.Next = 0;
            end;

            GwWindowMain.Update(1,GrDimGroup.TableCaption);
            GrDimGroup.Reset;
            if GrDimGroup.Find('-') then begin
              repeat
                GrDimGroup.DeleteAll;
              until GrDimGroup.Next = 0;
            end;
            GrDimGroupLine.Reset;
            if GrDimGroupLine.Find('-') then begin
              repeat
                GrDimGroupLine.DeleteAll;
              until GrDimGroupLine.Next = 0;
            end;

            GwWindowMain.Update(1,GrCGPStructElem.TableCaption);
            GrCGPStructElem.Reset;
            if GrCGPStructElem.Find('-') then begin
              repeat
                GrCGPStructElem.DeleteAll;
              until GrCGPStructElem.Next = 0;
            end;

            GwWindowMain.Update(1,GrCGPStructTree.TableCaption);
            GrCGPStructTree.Reset;
            if GrCGPStructTree.Find('-') then begin
              repeat
                GrCGPStructTree.DeleteAll;
              until GrCGPStructTree.Next = 0;
            end;

            GwWindowMain.Update(1,GrCGPAssTemp.TableCaption);
            GrCGPAssTemp.Reset;
            if GrCGPAssTemp.Find('-') then begin
              repeat
                GrCGPAssTemp.DeleteAll;
              until GrCGPAssTemp.Next = 0;
            end;

            GwWindowMain.Update(1,GrCGPGroup.TableCaption);
            GrCGPGroup.Reset;
            if GrCGPGroup.Find('-') then begin
              repeat
                GrCGPGroup.DeleteAll;
              until GrCGPGroup.Next = 0;
            end;

            GwWindowMain.Update(1,GrCGPGroupLine.TableCaption);
            GrCGPGroupLine.Reset;
            if GrCGPGroupLine.Find('-') then begin
              repeat
                GrCGPGroupLine.DeleteAll;
              until GrCGPGroupLine.Next = 0;
            end;

            GwWindowMain.Update(1,GrProperty.TableCaption);
            GrProperty.Reset;
            if GrProperty.Find('-') then begin
              repeat
                GrProperty.DeleteAll;
              until GrProperty.Next = 0;
            end;
            GrPropGroup.Reset;
            if GrPropGroup.Find('-') then begin
              repeat
                GrPropGroup.DeleteAll;
              until GrPropGroup.Next = 0;
            end;
            GrPropGroupLine.Reset;
            if GrPropGroupLine.Find('-') then begin
              repeat
                GrPropGroupLine.DeleteAll;
              until GrPropGroupLine.Next = 0;
            end;

            GwWindowMain.Update(1,GrJobDescription.TableCaption);
            GrJobDescription.Reset;
            if GrJobDescription.Find('-') then begin
              repeat
                GrJobDescription.DeleteAll;
              until GrJobDescription.Next = 0;
            end;
            GrJobDescrCGPGroup.Reset;
            if GrJobDescrCGPGroup.Find('-') then begin
              repeat
                GrJobDescrCGPGroup.DeleteAll;
              until GrJobDescrCGPGroup.Next = 0;
            end;
            GrJobDescrCGPGroupLine.Reset;
            if GrJobDescrCGPGroupLine.Find('-') then begin
              repeat
                GrJobDescrCGPGroupLine.DeleteAll;
              until GrJobDescrCGPGroupLine.Next = 0;
            end;
            GrJobDescrPropGroup.Reset;
            if GrJobDescrPropGroup.Find('-') then begin
              repeat
                GrJobDescrPropGroup.DeleteAll;
              until GrJobDescrPropGroup.Next = 0;
            end;
            GrJobDescrPropGroupLine.Reset;
            if GrJobDescrPropGroupLine.Find('-') then begin
              repeat
                GrJobDescrPropGroupLine.DeleteAll;
              until GrJobDescrPropGroupLine.Next = 0;
            end;

            GwWindowMain.Update(1,GrJobAdvertisement.TableCaption);
            GrJobAdvertisement.Reset;
            if GrJobAdvertisement.Find('-') then begin
              repeat
                GrJobAdvertisement.DeleteAll;
              until GrJobAdvertisement.Next = 0;
            end;

            GwWindowMain.Update(1,GrEmplControl.TableCaption);
            GrEmplControl.Reset;
            if GrEmplControl.Find('-') then begin
              repeat
                GrEmplControl.DeleteAll;
              until GrEmplControl.Next = 0;
            end;

            GwWindowMain.Update(1,GrEmplControlAdditive.TableCaption);
            GrEmplControlAdditive.Reset;
            if GrEmplControlAdditive.Find('-') then begin
              repeat
                GrEmplControlAdditive.DeleteAll;
              until GrEmplControlAdditive.Next = 0;
            end;

            GwWindowMain.Update(1,GrEmplGroup.TableCaption);
            GrEmplGroup.Reset;
            if GrEmplGroup.Find('-') then begin
              repeat
                GrEmplGroup.DeleteAll;
              until GrEmplGroup.Next = 0;
            end;

            GwWindowMain.Update(1,GrEmplGroupLine.TableCaption);
            GrEmplGroupLine.Reset;
            if GrEmplGroupLine.Find('-') then begin
              repeat
                GrEmplGroupLine.DeleteAll;
              until GrEmplGroupLine.Next = 0;
            end;

            GwWindowMain.Update(1,GrEmplComplaint.TableCaption);
            GrEmplComplaint.Reset;
            if GrEmplComplaint.Find('-') then begin
              repeat
                GrEmplComplaint.DeleteAll;
              until GrEmplComplaint.Next = 0;
            end;

            GwWindowMain.Update(1,GrEmplAss.TableCaption);
            GrEmplAss.Reset;
            if GrEmplAss.Find('-') then begin
              repeat
                GrEmplAss.DeleteAll;
              until GrEmplAss.Next = 0;
            end;
            GrEmplCGPGroup.Reset;
            if GrEmplCGPGroup.Find('-') then begin
              repeat
                GrEmplCGPGroup.DeleteAll;
              until GrEmplCGPGroup.Next = 0;
            end;
            GrEmplCGPGroupLine.Reset;
            if GrEmplCGPGroupLine.Find('-') then begin
              repeat
                GrEmplCGPGroupLine.DeleteAll;
              until GrEmplCGPGroupLine.Next = 0;
            end;
            GrEmplPropGroup.Reset;
            if GrEmplPropGroup.Find('-') then begin
              repeat
                GrEmplPropGroup.DeleteAll;
              until GrEmplPropGroup.Next = 0;
            end;
            GrEmplPropGroupLine.Reset;
            if GrEmplPropGroupLine.Find('-') then begin
              repeat
                GrEmplPropGroupLine.DeleteAll;
              until GrEmplPropGroupLine.Next = 0;
            end;

            GwWindowMain.Update(1,GrEmplAppl.TableCaption);
            GrEmplAppl.Reset;
            if GrEmplAppl.Find('-') then begin
              repeat
                GrEmplAppl.DeleteAll;
              until GrEmplAppl.Next = 0;
            end;
            GrEmplApplLine.Reset;
            if GrEmplApplLine.Find('-') then begin
              repeat
                GrEmplApplLine.DeleteAll;
              until GrEmplApplLine.Next = 0;
            end;

            GwWindowMain.Update(1,GrEmplToDo.TableCaption);
            GrEmplToDo.Reset;
            if GrEmplToDo.Find('-') then begin
              repeat
                GrEmplToDo.DeleteAll;
              until GrEmplToDo.Next = 0;
            end;

            GwWindowMain.Update(1,GrCockControl.TableCaption);
            GrCockControl.Reset;
            if GrCockControl.Find('-') then begin
              repeat
                GrCockControl.DeleteAll;
              until GrCockControl.Next = 0;
            end;
            GrCockToDo.Reset;
            if GrCockToDo.Find('-') then begin
              repeat
                GrCockToDo.DeleteAll;
              until GrCockToDo.Next = 0;
            end;
            GrCockToDoLine.Reset;
            if GrCockToDoLine.Find('-') then begin
              repeat
                GrCockToDoLine.DeleteAll;
              until GrCockToDoLine.Next = 0;
            end;
            GrUserCock.Reset;
            if GrUserCock.Find('-') then begin
              repeat
                GrUserCock.DeleteAll;
              until GrUserCock.Next = 0;
            end;
            GrSetupCock.Reset;
            if GrSetupCock.Find('-') then begin
              repeat
                GrSetupCock.DeleteAll;
              until GrSetupCock.Next = 0;
            end;
            GrUserCockLine.Reset;
            if GrUserCockLine.Find('-') then begin
              repeat
                GrUserCockLine.DeleteAll;
              until GrUserCockLine.Next = 0;
            end;
            GrSetupCockLine.Reset;
            if GrSetupCockLine.Find('-') then begin
              repeat
                GrSetupCockLine.DeleteAll;
              until GrSetupCockLine.Next = 0;
            end;

            GwWindowMain.Update(1,GrCockMessage.TableCaption);
            GrCockMessage.Reset;
            if GrCockMessage.Find('-') then begin
              repeat
                GrCockMessage.DeleteAll;
              until GrCockMessage.Next = 0;
            end;

            GwWindowMain.Update(1,GrCockRemEmpl.TableCaption);
            GrCockRemEmpl.Reset;
            if GrCockRemEmpl.Find('-') then begin
              repeat
                GrCockRemEmpl.DeleteAll;
              until GrCockRemEmpl.Next = 0;
            end;

            GwWindowMain.Update(1,GrCockRemProp.TableCaption);
            GrCockRemProp.Reset;
            if GrCockRemProp.Find('-') then begin
              repeat
                GrCockRemProp.DeleteAll;
              until GrCockRemProp.Next = 0;
            end;

            GwWindowMain.Update(1,GrCockRemEmplProp.TableCaption);
            GrCockRemEmplProp.Reset;
            if GrCockRemEmplProp.Find('-') then begin
              repeat
                GrCockRemEmplProp.DeleteAll;
              until GrCockRemEmplProp.Next = 0;
            end;

            GwWindowMain.Update(1,GrCockAppl.TableCaption);
            GrCockAppl.Reset;
            if GrCockAppl.Find('-') then begin
              repeat
                GrCockAppl.DeleteAll;
              until GrCockAppl.Next = 0;
            end;

            GwWindowMain.Update(1,GrCockRemLog.TableCaption);
            GrCockRemLog.Reset;
            if GrCockRemLog.Find('-') then begin
              repeat
                GrCockRemLog.DeleteAll;
              until GrCockRemLog.Next = 0;
            end;

            GwWindowMain.Update(1,GrWorkflow.TableCaption);
            GrWorkflow.Reset;
            if GrWorkflow.Find('-') then begin
              repeat
                GrWorkflow.DeleteAll;
              until GrWorkflow.Next = 0;
            end;

            GwWindowMain.Update(1,GrWorkflowLine.TableCaption);
            GrWorkflowLine.Reset;
            if GrWorkflowLine.Find('-') then begin
              repeat
                GrWorkflowLine.DeleteAll;
              until GrWorkflowLine.Next = 0;
            end;

            GwWindowMain.Update(1,GrTextProc.TableCaption);
            GrTextProc.Reset;
            if GrTextProc.Find('-') then begin
              repeat
                GrTextProc.DeleteAll;
              until GrTextProc.Next = 0;
            end;

            GwWindowMain.Update(1,GrTextProcLine.TableCaption);
            GrTextProcLine.Reset;
            if GrTextProcLine.Find('-') then begin
              repeat
                GrTextProcLine.DeleteAll;
              until GrTextProcLine.Next = 0;
            end;

            GwWindowMain.Update(1,GrMailEntry.TableCaption);
            GrMailEntry.Reset;
            if GrMailEntry.Find('-') then begin
              repeat
                GrMailEntry.DeleteAll;
              until GrMailEntry.Next = 0;
            end;

            GwWindowMain.Update(1,GrMailEntryLine.TableCaption);
            GrMailEntryLine.Reset;
            if GrMailEntryLine.Find('-') then begin
              repeat
                GrMailEntryLine.DeleteAll;
              until GrMailEntryLine.Next = 0;
            end;

            GwWindowMain.Update(1,GrSelfServiceLink.TableCaption);
            GrSelfServiceLink.Reset;
            if GrSelfServiceLink.Find('-') then begin
              repeat
                GrSelfServiceLink.DeleteAll;
              until GrSelfServiceLink.Next = 0;
            end;

            GwWindowMain.Close();
            Message(TgText601);
          end;
        end;
        if GoFunction = GoFunction::Kopieren then begin
          if (GtSourceCompany <> '') and (GtDestCompany <> '') then begin
            if GrCompany.Get(GtSourceCompany) and GrCompany.Get(GtDestCompany) then begin
              if Confirm(TgText609,false) then begin
                GwWindowMain.Open(TgField001);

                GwWindowMain.Update(1,GrEmployee.TableCaption);
                GvEmployee.ChangeCompany(GtDestCompany);
                GvEmployee.Reset;
                if GvEmployee.Find('-') then begin
                  repeat
                    GvEmployee.DeleteAll;
                  until GvEmployee.Next = 0;
                end;
                GrEmployee.ChangeCompany(GtSourceCompany);
                GrEmployee.Reset;
                if GrEmployee.Find('-') then begin
                  repeat
                    GvEmployee.ChangeCompany(GtDestCompany);
                    GvEmployee.Copy(GrEmployee);
                    GvEmployee.Insert;
                    GrEmployee.ChangeCompany(GtSourceCompany);
                  until GrEmployee.Next = 0;
                end;

                GwWindowMain.Update(1,GrSetupTM.TableCaption);
                GvSetupTM.ChangeCompany(GtDestCompany);
                GvSetupTM.Reset;
                if GvSetupTM.Find('-') then begin
                  repeat
                    GvSetupTM.DeleteAll;
                  until GvSetupTM.Next = 0;
                end;
                GrSetupTM.ChangeCompany(GtSourceCompany);
                GrSetupTM.Reset;
                if GrSetupTM.Find('-') then begin
                  repeat
                    GvSetupTM.ChangeCompany(GtDestCompany);
                    GvSetupTM.Copy(GrSetupTM);
                    GvSetupTM.Insert;
                    GrSetupTM.ChangeCompany(GtSourceCompany);
                  until GrSetupTM.Next = 0;
                end;

                GwWindowMain.Update(1,GrUserLineTM.TableCaption);
                GvUserLineTM.ChangeCompany(GtDestCompany);
                GvUserLineTM.Reset;
                if GvUserLineTM.Find('-') then begin
                  repeat
                    GvUserLineTM.DeleteAll;
                  until GvUserLineTM.Next = 0;
                end;
                GrUserLineTM.ChangeCompany(GtSourceCompany);
                GrUserLineTM.Reset;
                if GrUserLineTM.Find('-') then begin
                  repeat
                    GvUserLineTM.ChangeCompany(GtDestCompany);
                    GvUserLineTM.Copy(GrUserLineTM);
                    GvUserLineTM.Insert;
                    GrUserLineTM.ChangeCompany(GtSourceCompany);
                  until GrUserLineTM.Next = 0;
                end;

                GwWindowMain.Update(1,GrDimCode.TableCaption);
                GvDimCode.ChangeCompany(GtDestCompany);
                GvDimCode.Reset;
                if GvDimCode.Find('-') then begin
                  repeat
                    GvDimCode.DeleteAll;
                  until GvDimCode.Next = 0;
                end;
                GrDimCode.ChangeCompany(GtSourceCompany);
                GrDimCode.Reset;
                if GrDimCode.Find('-') then begin
                  repeat
                    GvDimCode.ChangeCompany(GtDestCompany);
                    GvDimCode.Copy(GrDimCode);
                    GvDimCode.Insert;
                    GrDimCode.ChangeCompany(GtSourceCompany);
                  until GrDimCode.Next = 0;
                end;

                GwWindowMain.Update(1,GrDimValue.TableCaption);
                GvDimValue.ChangeCompany(GtDestCompany);
                GvDimValue.Reset;
                if GvDimValue.Find('-') then begin
                  repeat
                    GvDimValue.DeleteAll;
                  until GvDimValue.Next = 0;
                end;
                GrDimValue.ChangeCompany(GtSourceCompany);
                GrDimValue.Reset;
                if GrDimValue.Find('-') then begin
                  repeat
                    GvDimValue.ChangeCompany(GtDestCompany);
                    GvDimValue.Copy(GrDimValue);
                    GvDimValue.Insert;
                    GrDimValue.ChangeCompany(GtSourceCompany);
                  until GrDimValue.Next = 0;
                end;

                GwWindowMain.Update(1,GrDimGroup.TableCaption);
                GvDimGroup.ChangeCompany(GtDestCompany);
                GvDimGroup.Reset;
                if GvDimGroup.Find('-') then begin
                  repeat
                    GvDimGroup.DeleteAll;
                  until GvDimGroup.Next = 0;
                end;
                GrDimGroup.ChangeCompany(GtSourceCompany);
                GrDimGroup.Reset;
                if GrDimGroup.Find('-') then begin
                  repeat
                    GvDimGroup.ChangeCompany(GtDestCompany);
                    GvDimGroup.Copy(GrDimGroup);
                    GvDimGroup.Insert;
                    GrDimGroup.ChangeCompany(GtSourceCompany);
                  until GrDimGroup.Next = 0;
                end;
                GvDimGroupLine.ChangeCompany(GtDestCompany);
                GvDimGroupLine.Reset;
                if GvDimGroupLine.Find('-') then begin
                  repeat
                    GvDimGroupLine.DeleteAll;
                  until GvDimGroupLine.Next = 0;
                end;
                GrDimGroupLine.ChangeCompany(GtSourceCompany);
                GrDimGroupLine.Reset;
                if GrDimGroupLine.Find('-') then begin
                  repeat
                    GvDimGroupLine.ChangeCompany(GtDestCompany);
                    GvDimGroupLine.Copy(GrDimGroupLine);
                    GvDimGroupLine.Insert;
                    GrDimGroupLine.ChangeCompany(GtSourceCompany);
                  until GrDimGroupLine.Next = 0;
                end;

                GwWindowMain.Update(1,GrCGPStructElem.TableCaption);
                GvCGPStructElem.ChangeCompany(GtDestCompany);
                GvCGPStructElem.Reset;
                if GvCGPStructElem.Find('-') then begin
                  repeat
                    GvCGPStructElem.DeleteAll;
                  until GvCGPStructElem.Next = 0;
                end;
                GrCGPStructElem.ChangeCompany(GtSourceCompany);
                GrCGPStructElem.Reset;
                if GrCGPStructElem.Find('-') then begin
                  repeat
                    GvCGPStructElem.ChangeCompany(GtDestCompany);
                    GvCGPStructElem.Copy(GrCGPStructElem);
                    GvCGPStructElem.Insert;
                    GrCGPStructElem.ChangeCompany(GtSourceCompany);
                  until GrCGPStructElem.Next = 0;
                end;

                GwWindowMain.Update(1,GrCGPStructTree.TableCaption);
                GvCGPStructTree.ChangeCompany(GtDestCompany);
                GvCGPStructTree.Reset;
                if GvCGPStructTree.Find('-') then begin
                  repeat
                    GvCGPStructTree.DeleteAll;
                  until GvCGPStructTree.Next = 0;
                end;
                GrCGPStructTree.ChangeCompany(GtSourceCompany);
                GrCGPStructTree.Reset;
                if GrCGPStructTree.Find('-') then begin
                  repeat
                    GvCGPStructTree.ChangeCompany(GtDestCompany);
                    GvCGPStructTree.Copy(GrCGPStructTree);
                    GvCGPStructTree.Insert;
                    GrCGPStructTree.ChangeCompany(GtSourceCompany);
                  until GrCGPStructTree.Next = 0;
                end;

                GwWindowMain.Update(1,GrCGPAssTemp.TableCaption);
                GvCGPAssTemp.ChangeCompany(GtDestCompany);
                GvCGPAssTemp.Reset;
                if GvCGPAssTemp.Find('-') then begin
                  repeat
                    GvCGPAssTemp.DeleteAll;
                  until GvCGPAssTemp.Next = 0;
                end;
                GrCGPAssTemp.ChangeCompany(GtSourceCompany);
                GrCGPAssTemp.Reset;
                if GrCGPAssTemp.Find('-') then begin
                  repeat
                    GvCGPAssTemp.ChangeCompany(GtDestCompany);
                    GvCGPAssTemp.Copy(GrCGPAssTemp);
                    GvCGPAssTemp.Insert;
                    GrCGPAssTemp.ChangeCompany(GtSourceCompany);
                  until GrCGPAssTemp.Next = 0;
                end;

                GwWindowMain.Update(1,GrCGPGroup.TableCaption);
                GvCGPGroup.ChangeCompany(GtDestCompany);
                GvCGPGroup.Reset;
                if GvCGPGroup.Find('-') then begin
                  repeat
                    GvCGPGroup.DeleteAll;
                  until GvCGPGroup.Next = 0;
                end;
                GrCGPGroup.ChangeCompany(GtSourceCompany);
                GrCGPGroup.Reset;
                if GrCGPGroup.Find('-') then begin
                  repeat
                    GvCGPGroup.ChangeCompany(GtDestCompany);
                    GvCGPGroup.Copy(GrCGPGroup);
                    GvCGPGroup.Insert;
                    GrCGPGroup.ChangeCompany(GtSourceCompany);
                  until GrCGPGroup.Next = 0;
                end;

                GwWindowMain.Update(1,GrCGPGroupLine.TableCaption);
                GvCGPGroupLine.ChangeCompany(GtDestCompany);
                GvCGPGroupLine.Reset;
                if GvCGPGroupLine.Find('-') then begin
                  repeat
                    GvCGPGroupLine.DeleteAll;
                  until GvCGPGroupLine.Next = 0;
                end;
                GrCGPGroupLine.ChangeCompany(GtSourceCompany);
                GrCGPGroupLine.Reset;
                if GrCGPGroupLine.Find('-') then begin
                  repeat
                    GvCGPGroupLine.ChangeCompany(GtDestCompany);
                    GvCGPGroupLine.Copy(GrCGPGroupLine);
                    GvCGPGroupLine.Insert;
                    GrCGPGroupLine.ChangeCompany(GtSourceCompany);
                  until GrCGPGroupLine.Next = 0;
                end;

                GwWindowMain.Update(1,GrProperty.TableCaption);
                GvProperty.ChangeCompany(GtDestCompany);
                GvProperty.Reset;
                if GvProperty.Find('-') then begin
                  repeat
                    GvProperty.DeleteAll;
                  until GvProperty.Next = 0;
                end;
                GrProperty.ChangeCompany(GtSourceCompany);
                GrProperty.Reset;
                if GrProperty.Find('-') then begin
                  repeat
                    GvProperty.ChangeCompany(GtDestCompany);
                    GvProperty.Copy(GrProperty);
                    GvProperty.Insert;
                    GrProperty.ChangeCompany(GtSourceCompany);
                  until GrProperty.Next = 0;
                end;
                GvPropGroup.ChangeCompany(GtDestCompany);
                GvPropGroup.Reset;
                if GvPropGroup.Find('-') then begin
                  repeat
                    GvPropGroup.DeleteAll;
                  until GvPropGroup.Next = 0;
                end;
                GrPropGroup.ChangeCompany(GtSourceCompany);
                GrPropGroup.Reset;
                if GrPropGroup.Find('-') then begin
                  repeat
                    GvPropGroup.ChangeCompany(GtDestCompany);
                    GvPropGroup.Copy(GrPropGroup);
                    GvPropGroup.Insert;
                    GrPropGroup.ChangeCompany(GtSourceCompany);
                  until GrPropGroup.Next = 0;
                end;
                GvPropGroupLine.ChangeCompany(GtDestCompany);
                GvPropGroupLine.Reset;
                if GvPropGroupLine.Find('-') then begin
                  repeat
                    GvPropGroupLine.DeleteAll;
                  until GvPropGroupLine.Next = 0;
                end;
                GrPropGroupLine.ChangeCompany(GtSourceCompany);
                GrPropGroupLine.Reset;
                if GrPropGroupLine.Find('-') then begin
                  repeat
                    GvPropGroupLine.ChangeCompany(GtDestCompany);
                    GvPropGroupLine.Copy(GrPropGroupLine);
                    GvPropGroupLine.Insert;
                    GrPropGroupLine.ChangeCompany(GtSourceCompany);
                  until GrPropGroupLine.Next = 0;
                end;

                GwWindowMain.Update(1,GrJobDescription.TableCaption);
                GvJobDescription.ChangeCompany(GtDestCompany);
                GvJobDescription.Reset;
                if GvJobDescription.Find('-') then begin
                  repeat
                    GvJobDescription.DeleteAll;
                  until GvJobDescription.Next = 0;
                end;
                GrJobDescription.ChangeCompany(GtSourceCompany);
                GrJobDescription.Reset;
                if GrJobDescription.Find('-') then begin
                  repeat
                    GvJobDescription.ChangeCompany(GtDestCompany);
                    GvJobDescription.Copy(GrJobDescription);
                    GvJobDescription.Insert;
                    GrJobDescription.ChangeCompany(GtSourceCompany);
                  until GrJobDescription.Next = 0;
                end;
                GvJobDescrCGPGroup.ChangeCompany(GtDestCompany);
                GvJobDescrCGPGroup.Reset;
                if GvJobDescrCGPGroup.Find('-') then begin
                  repeat
                    GvJobDescrCGPGroup.DeleteAll;
                  until GvJobDescrCGPGroup.Next = 0;
                end;
                GrJobDescrCGPGroup.ChangeCompany(GtSourceCompany);
                GrJobDescrCGPGroup.Reset;
                if GrJobDescrCGPGroup.Find('-') then begin
                  repeat
                    GvJobDescrCGPGroup.ChangeCompany(GtDestCompany);
                    GvJobDescrCGPGroup.Copy(GrJobDescrCGPGroup);
                    GvJobDescrCGPGroup.Insert;
                    GrJobDescrCGPGroup.ChangeCompany(GtSourceCompany);
                  until GrJobDescrCGPGroup.Next = 0;
                end;
                GvJobDescrCGPGroupLine.ChangeCompany(GtDestCompany);
                GvJobDescrCGPGroupLine.Reset;
                if GvJobDescrCGPGroupLine.Find('-') then begin
                  repeat
                    GvJobDescrCGPGroupLine.DeleteAll;
                  until GvJobDescrCGPGroupLine.Next = 0;
                end;
                GrJobDescrCGPGroupLine.ChangeCompany(GtSourceCompany);
                GrJobDescrCGPGroupLine.Reset;
                if GrJobDescrCGPGroupLine.Find('-') then begin
                  repeat
                    GvJobDescrCGPGroupLine.ChangeCompany(GtDestCompany);
                    GvJobDescrCGPGroupLine.Copy(GrJobDescrCGPGroupLine);
                    GvJobDescrCGPGroupLine.Insert;
                    GrJobDescrCGPGroupLine.ChangeCompany(GtSourceCompany);
                  until GrJobDescrCGPGroupLine.Next = 0;
                end;
                GvJobDescrPropGroup.ChangeCompany(GtDestCompany);
                GvJobDescrPropGroup.Reset;
                if GvJobDescrPropGroup.Find('-') then begin
                  repeat
                    GvJobDescrPropGroup.DeleteAll;
                  until GvJobDescrPropGroup.Next = 0;
                end;
                GrJobDescrPropGroup.ChangeCompany(GtSourceCompany);
                GrJobDescrPropGroup.Reset;
                if GrJobDescrPropGroup.Find('-') then begin
                  repeat
                    GvJobDescrPropGroup.ChangeCompany(GtDestCompany);
                    GvJobDescrPropGroup.Copy(GrJobDescrPropGroup);
                    GvJobDescrPropGroup.Insert;
                    GrJobDescrPropGroup.ChangeCompany(GtSourceCompany);
                  until GrJobDescrPropGroup.Next = 0;
                end;
                GvJobDescrPropGroupLine.ChangeCompany(GtDestCompany);
                GvJobDescrPropGroupLine.Reset;
                if GvJobDescrPropGroupLine.Find('-') then begin
                  repeat
                    GvJobDescrPropGroupLine.DeleteAll;
                  until GvJobDescrPropGroupLine.Next = 0;
                end;
                GrJobDescrPropGroupLine.ChangeCompany(GtSourceCompany);
                GrJobDescrPropGroupLine.Reset;
                if GrJobDescrPropGroupLine.Find('-') then begin
                  repeat
                    GvJobDescrPropGroupLine.ChangeCompany(GtDestCompany);
                    GvJobDescrPropGroupLine.Copy(GrJobDescrPropGroupLine);
                    GvJobDescrPropGroupLine.Insert;
                    GrJobDescrPropGroupLine.ChangeCompany(GtSourceCompany);
                  until GrJobDescrPropGroupLine.Next = 0;
                end;

                GwWindowMain.Update(1,GrJobAdvertisement.TableCaption);
                GvJobAdvertisement.ChangeCompany(GtDestCompany);
                GvJobAdvertisement.Reset;
                if GvJobAdvertisement.Find('-') then begin
                  repeat
                    GvJobAdvertisement.DeleteAll;
                  until GvJobAdvertisement.Next = 0;
                end;
                GrJobAdvertisement.ChangeCompany(GtSourceCompany);
                GrJobAdvertisement.Reset;
                if GrJobAdvertisement.Find('-') then begin
                  repeat
                    GvJobAdvertisement.ChangeCompany(GtDestCompany);
                    GvJobAdvertisement.Copy(GrJobAdvertisement);
                    GvJobAdvertisement.Insert;
                    GrJobAdvertisement.ChangeCompany(GtSourceCompany);
                  until GrJobAdvertisement.Next = 0;
                end;

                GwWindowMain.Update(1,GrEmplControl.TableCaption);
                GvEmplControl.ChangeCompany(GtDestCompany);
                GvEmplControl.Reset;
                if GvEmplControl.Find('-') then begin
                  repeat
                    GvEmplControl.DeleteAll;
                  until GvEmplControl.Next = 0;
                end;
                GrEmplControl.ChangeCompany(GtSourceCompany);
                GrEmplControl.Reset;
                if GrEmplControl.Find('-') then begin
                  repeat
                    GvEmplControl.ChangeCompany(GtDestCompany);
                    GvEmplControl.Copy(GrEmplControl);
                    GvEmplControl.Insert;
                    GrEmplControl.ChangeCompany(GtSourceCompany);
                  until GrEmplControl.Next = 0;
                end;

                GwWindowMain.Update(1,GrEmplControlAdditive.TableCaption);
                GvEmplControlAdditive.ChangeCompany(GtDestCompany);
                GvEmplControlAdditive.Reset;
                if GvEmplControlAdditive.Find('-') then begin
                  repeat
                    GvEmplControlAdditive.DeleteAll;
                  until GvEmplControlAdditive.Next = 0;
                end;
                GrEmplControlAdditive.ChangeCompany(GtSourceCompany);
                GrEmplControlAdditive.Reset;
                if GrEmplControlAdditive.Find('-') then begin
                  repeat
                    GvEmplControlAdditive.ChangeCompany(GtDestCompany);
                    GvEmplControlAdditive.Copy(GrEmplControl);
                    GvEmplControlAdditive.Insert;
                    GrEmplControlAdditive.ChangeCompany(GtSourceCompany);
                  until GrEmplControlAdditive.Next = 0;
                end;

                GwWindowMain.Update(1,GrEmplGroup.TableCaption);
                GvEmplGroup.ChangeCompany(GtDestCompany);
                GvEmplGroup.Reset;
                if GvEmplGroup.Find('-') then begin
                  repeat
                    GvEmplGroup.DeleteAll;
                  until GvEmplGroup.Next = 0;
                end;
                GrEmplGroup.ChangeCompany(GtSourceCompany);
                GrEmplGroup.Reset;
                if GrEmplGroup.Find('-') then begin
                  repeat
                    GvEmplGroup.ChangeCompany(GtDestCompany);
                    GvEmplGroup.Copy(GrEmplGroup);
                    GvEmplGroup.Insert;
                    GrEmplGroup.ChangeCompany(GtSourceCompany);
                  until GrEmplGroup.Next = 0;
                end;

                GwWindowMain.Update(1,GrEmplGroupLine.TableCaption);
                GvEmplGroupLine.ChangeCompany(GtDestCompany);
                GvEmplGroupLine.Reset;
                if GvEmplGroupLine.Find('-') then begin
                  repeat
                    GvEmplGroupLine.DeleteAll;
                  until GvEmplGroupLine.Next = 0;
                end;
                GrEmplGroupLine.ChangeCompany(GtSourceCompany);
                GrEmplGroupLine.Reset;
                if GrEmplGroupLine.Find('-') then begin
                  repeat
                    GvEmplGroupLine.ChangeCompany(GtDestCompany);
                    GvEmplGroupLine.Copy(GrEmplGroupLine);
                    GvEmplGroupLine.Insert;
                    GrEmplGroupLine.ChangeCompany(GtSourceCompany);
                  until GrEmplGroupLine.Next = 0;
                end;

                GwWindowMain.Update(1,GrEmplComplaint.TableCaption);
                GvEmplComplaint.ChangeCompany(GtDestCompany);
                GvEmplComplaint.Reset;
                if GvEmplComplaint.Find('-') then begin
                  repeat
                    GvEmplComplaint.DeleteAll;
                  until GvEmplComplaint.Next = 0;
                end;
                GrEmplComplaint.ChangeCompany(GtSourceCompany);
                GrEmplComplaint.Reset;
                if GrEmplComplaint.Find('-') then begin
                  repeat
                    GvEmplComplaint.ChangeCompany(GtDestCompany);
                    GvEmplComplaint.Copy(GrEmplComplaint);
                    GvEmplComplaint.Insert;
                    GrEmplComplaint.ChangeCompany(GtSourceCompany);
                  until GrEmplComplaint.Next = 0;
                end;

                GwWindowMain.Update(1,GrEmplAss.TableCaption);
                GvEmplAss.ChangeCompany(GtDestCompany);
                GvEmplAss.Reset;
                if GvEmplAss.Find('-') then begin
                  repeat
                    GvEmplAss.DeleteAll;
                  until GvEmplAss.Next = 0;
                end;
                GrEmplAss.ChangeCompany(GtSourceCompany);
                GrEmplAss.Reset;
                if GrEmplAss.Find('-') then begin
                  repeat
                    GvEmplAss.ChangeCompany(GtDestCompany);
                    GvEmplAss.Copy(GrEmplAss);
                    GvEmplAss.Insert;
                    GrEmplAss.ChangeCompany(GtSourceCompany);
                  until GrEmplAss.Next = 0;
                end;
                GvEmplCGPGroup.ChangeCompany(GtDestCompany);
                GvEmplCGPGroup.Reset;
                if GvEmplCGPGroup.Find('-') then begin
                  repeat
                    GvEmplCGPGroup.DeleteAll;
                  until GvEmplCGPGroup.Next = 0;
                end;
                GrEmplCGPGroup.ChangeCompany(GtSourceCompany);
                GrEmplCGPGroup.Reset;
                if GrEmplCGPGroup.Find('-') then begin
                  repeat
                    GvEmplCGPGroup.ChangeCompany(GtDestCompany);
                    GvEmplCGPGroup.Copy(GrEmplCGPGroup);
                    GvEmplCGPGroup.Insert;
                    GrEmplCGPGroup.ChangeCompany(GtSourceCompany);
                  until GrEmplCGPGroup.Next = 0;
                end;
                GvEmplCGPGroupLine.ChangeCompany(GtDestCompany);
                GvEmplCGPGroupLine.Reset;
                if GvEmplCGPGroupLine.Find('-') then begin
                  repeat
                    GvEmplCGPGroupLine.DeleteAll;
                  until GvEmplCGPGroupLine.Next = 0;
                end;
                GrEmplCGPGroupLine.ChangeCompany(GtSourceCompany);
                GrEmplCGPGroupLine.Reset;
                if GrEmplCGPGroupLine.Find('-') then begin
                  repeat
                    GvEmplCGPGroupLine.ChangeCompany(GtDestCompany);
                    GvEmplCGPGroupLine.Copy(GrEmplCGPGroupLine);
                    GvEmplCGPGroupLine.Insert;
                    GrEmplCGPGroupLine.ChangeCompany(GtSourceCompany);
                  until GrEmplCGPGroupLine.Next = 0;
                end;
                GvEmplPropGroup.ChangeCompany(GtDestCompany);
                GvEmplPropGroup.Reset;
                if GvEmplPropGroup.Find('-') then begin
                  repeat
                    GvEmplPropGroup.DeleteAll;
                  until GvEmplPropGroup.Next = 0;
                end;
                GrEmplPropGroup.ChangeCompany(GtSourceCompany);
                GrEmplPropGroup.Reset;
                if GrEmplPropGroup.Find('-') then begin
                  repeat
                    GvEmplPropGroup.ChangeCompany(GtDestCompany);
                    GvEmplPropGroup.Copy(GrEmplPropGroup);
                    GvEmplPropGroup.Insert;
                    GrEmplPropGroup.ChangeCompany(GtSourceCompany);
                  until GrEmplPropGroup.Next = 0;
                end;
                GvEmplPropGroupLine.ChangeCompany(GtDestCompany);
                GvEmplPropGroupLine.Reset;
                if GvEmplPropGroupLine.Find('-') then begin
                  repeat
                    GvEmplPropGroupLine.DeleteAll;
                  until GvEmplPropGroupLine.Next = 0;
                end;
                GrEmplPropGroupLine.ChangeCompany(GtSourceCompany);
                GrEmplPropGroupLine.Reset;
                if GrEmplPropGroupLine.Find('-') then begin
                  repeat
                    GvEmplPropGroupLine.ChangeCompany(GtDestCompany);
                    GvEmplPropGroupLine.Copy(GrEmplPropGroupLine);
                    GvEmplPropGroupLine.Insert;
                    GrEmplPropGroupLine.ChangeCompany(GtSourceCompany);
                  until GrEmplPropGroupLine.Next = 0;
                end;

                GwWindowMain.Update(1,GrEmplAppl.TableCaption);
                GvEmplAppl.ChangeCompany(GtDestCompany);
                GvEmplAppl.Reset;
                if GvEmplAppl.Find('-') then begin
                  repeat
                    GvEmplAppl.DeleteAll;
                  until GvEmplAppl.Next = 0;
                end;
                GrEmplAppl.ChangeCompany(GtSourceCompany);
                GrEmplAppl.Reset;
                if GrEmplAppl.Find('-') then begin
                  repeat
                    GvEmplAppl.ChangeCompany(GtDestCompany);
                    GvEmplAppl.Copy(GrEmplAppl);
                    GvEmplAppl.Insert;
                    GrEmplAppl.ChangeCompany(GtSourceCompany);
                  until GrEmplAppl.Next = 0;
                end;
                GvEmplApplLine.ChangeCompany(GtDestCompany);
                GvEmplApplLine.Reset;
                if GvEmplApplLine.Find('-') then begin
                  repeat
                    GvEmplApplLine.DeleteAll;
                  until GvEmplApplLine.Next = 0;
                end;
                GrEmplApplLine.ChangeCompany(GtSourceCompany);
                GrEmplApplLine.Reset;
                if GrEmplApplLine.Find('-') then begin
                  repeat
                    GvEmplApplLine.ChangeCompany(GtDestCompany);
                    GvEmplApplLine.Copy(GrEmplApplLine);
                    GvEmplApplLine.Insert;
                    GrEmplApplLine.ChangeCompany(GtSourceCompany);
                  until GrEmplApplLine.Next = 0;
                end;

                GwWindowMain.Update(1,GrEmplToDo.TableCaption);
                GvEmplToDo.ChangeCompany(GtDestCompany);
                GvEmplToDo.Reset;
                if GvEmplToDo.Find('-') then begin
                  repeat
                    GvEmplToDo.DeleteAll;
                  until GvEmplToDo.Next = 0;
                end;
                GrEmplToDo.ChangeCompany(GtSourceCompany);
                GrEmplToDo.Reset;
                if GrEmplToDo.Find('-') then begin
                  repeat
                    GvEmplToDo.ChangeCompany(GtDestCompany);
                    GvEmplToDo.Copy(GrEmplToDo);
                    GvEmplToDo.Insert;
                    GrEmplToDo.ChangeCompany(GtSourceCompany);
                  until GrEmplToDo.Next = 0;
                end;

                GwWindowMain.Update(1,GrCockControl.TableCaption);
                GvCockControl.ChangeCompany(GtDestCompany);
                GvCockControl.Reset;
                if GvCockControl.Find('-') then begin
                  repeat
                    GvCockControl.DeleteAll;
                  until GvCockControl.Next = 0;
                end;
                GrCockControl.ChangeCompany(GtSourceCompany);
                GrCockControl.Reset;
                if GrCockControl.Find('-') then begin
                  repeat
                    GvCockControl.ChangeCompany(GtDestCompany);
                    GvCockControl.Copy(GrCockControl);
                    GvCockControl.Insert;
                    GrCockControl.ChangeCompany(GtSourceCompany);
                  until GrCockControl.Next = 0;
                end;
                GvCockToDo.ChangeCompany(GtDestCompany);
                GvCockToDo.Reset;
                if GvCockToDo.Find('-') then begin
                  repeat
                    GvCockToDo.DeleteAll;
                  until GvCockToDo.Next = 0;
                end;
                GrCockToDo.ChangeCompany(GtSourceCompany);
                GrCockToDo.Reset;
                if GrCockToDo.Find('-') then begin
                  repeat
                    GvCockToDo.ChangeCompany(GtDestCompany);
                    GvCockToDo.Copy(GrCockToDo);
                    GvCockToDo.Insert;
                    GrCockToDo.ChangeCompany(GtSourceCompany);
                  until GrCockToDo.Next = 0;
                end;
                GvCockToDoLine.ChangeCompany(GtDestCompany);
                GvCockToDoLine.Reset;
                if GvCockToDoLine.Find('-') then begin
                  repeat
                    GvCockToDoLine.DeleteAll;
                  until GvCockToDoLine.Next = 0;
                end;
                GrCockToDoLine.ChangeCompany(GtSourceCompany);
                GrCockToDoLine.Reset;
                if GrCockToDoLine.Find('-') then begin
                  repeat
                    GvCockToDoLine.ChangeCompany(GtDestCompany);
                    GvCockToDoLine.Copy(GrCockToDoLine);
                    GvCockToDoLine.Insert;
                    GrCockToDoLine.ChangeCompany(GtSourceCompany);
                  until GrCockToDoLine.Next = 0;
                end;
                GvUserCock.ChangeCompany(GtDestCompany);
                GvUserCock.Reset;
                if GvUserCock.Find('-') then begin
                  repeat
                    GvUserCock.DeleteAll;
                  until GvUserCock.Next = 0;
                end;
                GrUserCock.ChangeCompany(GtSourceCompany);
                GrUserCock.Reset;
                if GrUserCock.Find('-') then begin
                  repeat
                    GvUserCock.ChangeCompany(GtDestCompany);
                    GvUserCock.Copy(GrUserCock);
                    GvUserCock.Insert;
                    GrUserCock.ChangeCompany(GtSourceCompany);
                  until GrUserCock.Next = 0;
                end;
                GvSetupCock.ChangeCompany(GtDestCompany);
                GvSetupCock.Reset;
                if GvSetupCock.Find('-') then begin
                  repeat
                    GvSetupCock.DeleteAll;
                  until GvSetupCock.Next = 0;
                end;
                GrSetupCock.ChangeCompany(GtSourceCompany);
                GrSetupCock.Reset;
                if GrSetupCock.Find('-') then begin
                  repeat
                    GvSetupCock.ChangeCompany(GtDestCompany);
                    GvSetupCock.Copy(GrSetupCock);
                    GvSetupCock.Insert;
                    GrSetupCock.ChangeCompany(GtSourceCompany);
                  until GrSetupCock.Next = 0;
                end;
                GvUserCockLine.ChangeCompany(GtDestCompany);
                GvUserCockLine.Reset;
                if GvUserCockLine.Find('-') then begin
                  repeat
                    GvUserCockLine.DeleteAll;
                  until GvUserCockLine.Next = 0;
                end;
                GrUserCockLine.ChangeCompany(GtSourceCompany);
                GrUserCockLine.Reset;
                if GrUserCockLine.Find('-') then begin
                  repeat
                    GvUserCockLine.ChangeCompany(GtDestCompany);
                    GvUserCockLine.Copy(GrUserCockLine);
                    GvUserCockLine.Insert;
                    GrUserCockLine.ChangeCompany(GtSourceCompany);
                  until GrUserCockLine.Next = 0;
                end;
                GvSetupCockLine.ChangeCompany(GtDestCompany);
                GvSetupCockLine.Reset;
                if GvSetupCockLine.Find('-') then begin
                  repeat
                    GvSetupCockLine.DeleteAll;
                  until GvSetupCockLine.Next = 0;
                end;
                GrSetupCockLine.ChangeCompany(GtSourceCompany);
                GrSetupCockLine.Reset;
                if GrSetupCockLine.Find('-') then begin
                  repeat
                    GvSetupCockLine.ChangeCompany(GtDestCompany);
                    GvSetupCockLine.Copy(GrSetupCockLine);
                    GvSetupCockLine.Insert;
                    GrSetupCockLine.ChangeCompany(GtSourceCompany);
                  until GrSetupCockLine.Next = 0;
                end;

                GwWindowMain.Update(1,GrCockMessage.TableCaption);
                GvCockMessage.ChangeCompany(GtDestCompany);
                GvCockMessage.Reset;
                if GvCockMessage.Find('-') then begin
                  repeat
                    GvCockMessage.DeleteAll;
                  until GvCockMessage.Next = 0;
                end;
                GrCockMessage.ChangeCompany(GtSourceCompany);
                GrCockMessage.Reset;
                if GrCockMessage.Find('-') then begin
                  repeat
                    GvCockMessage.ChangeCompany(GtDestCompany);
                    GvCockMessage.Copy(GrCockMessage);
                    GvCockMessage.Insert;
                    GrCockMessage.ChangeCompany(GtSourceCompany);
                  until GrCockMessage.Next = 0;
                end;

                GwWindowMain.Update(1,GrCockRemEmpl.TableCaption);
                GvCockRemEmpl.ChangeCompany(GtDestCompany);
                GvCockRemEmpl.Reset;
                if GvCockRemEmpl.Find('-') then begin
                  repeat
                    GvCockRemEmpl.DeleteAll;
                  until GvCockRemEmpl.Next = 0;
                end;
                GrCockRemEmpl.ChangeCompany(GtSourceCompany);
                GrCockRemEmpl.Reset;
                if GrCockRemEmpl.Find('-') then begin
                  repeat
                    GvCockRemEmpl.ChangeCompany(GtDestCompany);
                    GvCockRemEmpl.Copy(GrCockRemEmpl);
                    GvCockRemEmpl.Insert;
                    GrCockRemEmpl.ChangeCompany(GtSourceCompany);
                  until GrCockRemEmpl.Next = 0;
                end;

                GwWindowMain.Update(1,GrCockRemProp.TableCaption);
                GvCockRemProp.ChangeCompany(GtDestCompany);
                GvCockRemProp.Reset;
                if GvCockRemProp.Find('-') then begin
                  repeat
                    GvCockRemProp.DeleteAll;
                  until GvCockRemProp.Next = 0;
                end;
                GrCockRemProp.ChangeCompany(GtSourceCompany);
                GrCockRemProp.Reset;
                if GrCockRemProp.Find('-') then begin
                  repeat
                    GvCockRemProp.ChangeCompany(GtDestCompany);
                    GvCockRemProp.Copy(GrCockRemProp);
                    GvCockRemProp.Insert;
                    GrCockRemProp.ChangeCompany(GtSourceCompany);
                  until GrCockRemProp.Next = 0;
                end;

                GwWindowMain.Update(1,GrCockRemEmplProp.TableCaption);
                GvCockRemEmplProp.ChangeCompany(GtDestCompany);
                GvCockRemEmplProp.Reset;
                if GvCockRemEmplProp.Find('-') then begin
                  repeat
                    GvCockRemEmplProp.DeleteAll;
                  until GvCockRemEmplProp.Next = 0;
                end;
                GrCockRemEmplProp.ChangeCompany(GtSourceCompany);
                GrCockRemEmplProp.Reset;
                if GrCockRemEmplProp.Find('-') then begin
                  repeat
                    GvCockRemEmplProp.ChangeCompany(GtDestCompany);
                    GvCockRemEmplProp.Copy(GrCockRemEmplProp);
                    GvCockRemEmplProp.Insert;
                    GrCockRemEmplProp.ChangeCompany(GtSourceCompany);
                  until GrCockRemEmplProp.Next = 0;
                end;

                GwWindowMain.Update(1,GrCockAppl.TableCaption);
                GvCockAppl.ChangeCompany(GtDestCompany);
                GvCockAppl.Reset;
                if GvCockAppl.Find('-') then begin
                  repeat
                    GvCockAppl.DeleteAll;
                  until GvCockAppl.Next = 0;
                end;
                GrCockAppl.ChangeCompany(GtSourceCompany);
                GrCockAppl.Reset;
                if GrCockAppl.Find('-') then begin
                  repeat
                    GvCockAppl.ChangeCompany(GtDestCompany);
                    GvCockAppl.Copy(GrCockAppl);
                    GvCockAppl.Insert;
                    GrCockAppl.ChangeCompany(GtSourceCompany);
                  until GrCockAppl.Next = 0;
                end;

                GwWindowMain.Update(1,GrCockRemLog.TableCaption);
                GvCockRemLog.ChangeCompany(GtDestCompany);
                GvCockRemLog.Reset;
                if GvCockRemLog.Find('-') then begin
                  repeat
                    GvCockRemLog.DeleteAll;
                  until GvCockRemLog.Next = 0;
                end;
                GrCockRemLog.ChangeCompany(GtSourceCompany);
                GrCockRemLog.Reset;
                if GrCockRemLog.Find('-') then begin
                  repeat
                    GvCockRemLog.ChangeCompany(GtDestCompany);
                    GvCockRemLog.Copy(GrCockRemLog);
                    GvCockRemLog.Insert;
                    GrCockRemLog.ChangeCompany(GtSourceCompany);
                  until GrCockRemLog.Next = 0;
                end;

                GwWindowMain.Update(1,GrWorkflow.TableCaption);
                GvWorkflow.ChangeCompany(GtDestCompany);
                GvWorkflow.Reset;
                if GvWorkflow.Find('-') then begin
                  repeat
                    GvWorkflow.DeleteAll;
                  until GvWorkflow.Next = 0;
                end;
                GrWorkflow.ChangeCompany(GtSourceCompany);
                GrWorkflow.Reset;
                if GrWorkflow.Find('-') then begin
                  repeat
                    GvWorkflow.ChangeCompany(GtDestCompany);
                    GvWorkflow.Copy(GrWorkflow);
                    GvWorkflow.Insert;
                    GrWorkflow.ChangeCompany(GtSourceCompany);
                  until GrWorkflow.Next = 0;
                end;

                GwWindowMain.Update(1,GrWorkflowLine.TableCaption);
                GvWorkflowLine.ChangeCompany(GtDestCompany);
                GvWorkflowLine.Reset;
                if GvWorkflowLine.Find('-') then begin
                  repeat
                    GvWorkflowLine.DeleteAll;
                  until GvWorkflowLine.Next = 0;
                end;
                GrWorkflowLine.ChangeCompany(GtSourceCompany);
                GrWorkflowLine.Reset;
                if GrWorkflowLine.Find('-') then begin
                  repeat
                    GvWorkflowLine.ChangeCompany(GtDestCompany);
                    GvWorkflowLine.Copy(GrWorkflowLine);
                    GvWorkflowLine.Insert;
                    GrWorkflowLine.ChangeCompany(GtSourceCompany);
                  until GrWorkflowLine.Next = 0;
                end;

                GwWindowMain.Update(1,GrTextProc.TableCaption);
                GvTextProc.ChangeCompany(GtDestCompany);
                GvTextProc.Reset;
                if GvTextProc.Find('-') then begin
                  repeat
                    GvTextProc.DeleteAll;
                  until GvTextProc.Next = 0;
                end;
                GrTextProc.ChangeCompany(GtSourceCompany);
                GrTextProc.Reset;
                if GrTextProc.Find('-') then begin
                  repeat
                    GvTextProc.ChangeCompany(GtDestCompany);
                    GvTextProc.Copy(GrTextProc);
                    GvTextProc.Insert;
                    GrTextProc.ChangeCompany(GtSourceCompany);
                  until GrTextProc.Next = 0;
                end;

                GwWindowMain.Update(1,GrTextProcLine.TableCaption);
                GvTextProcLine.ChangeCompany(GtDestCompany);
                GvTextProcLine.Reset;
                if GvTextProcLine.Find('-') then begin
                  repeat
                    GvTextProcLine.DeleteAll;
                  until GvTextProcLine.Next = 0;
                end;
                GrTextProcLine.ChangeCompany(GtSourceCompany);
                GrTextProcLine.Reset;
                if GrTextProcLine.Find('-') then begin
                  repeat
                    GvTextProcLine.ChangeCompany(GtDestCompany);
                    GvTextProcLine.Copy(GrTextProcLine);
                    GvTextProcLine.Insert;
                    GrTextProcLine.ChangeCompany(GtSourceCompany);
                  until GrTextProcLine.Next = 0;
                end;

                GwWindowMain.Update(1,GrMailEntry.TableCaption);
                GvMailEntry.ChangeCompany(GtDestCompany);
                GvMailEntry.Reset;
                if GvMailEntry.Find('-') then begin
                  repeat
                    GvMailEntry.DeleteAll;
                  until GvMailEntry.Next = 0;
                end;
                GrMailEntry.ChangeCompany(GtSourceCompany);
                GrMailEntry.Reset;
                if GrMailEntry.Find('-') then begin
                  repeat
                    GvMailEntry.ChangeCompany(GtDestCompany);
                    GvMailEntry.Copy(GrMailEntry);
                    GvMailEntry.Insert;
                    GrMailEntry.ChangeCompany(GtSourceCompany);
                  until GrMailEntry.Next = 0;
                end;

                GwWindowMain.Update(1,GrMailEntryLine.TableCaption);
                GvMailEntryLine.ChangeCompany(GtDestCompany);
                GvMailEntryLine.Reset;
                if GvMailEntryLine.Find('-') then begin
                  repeat
                    GvMailEntryLine.DeleteAll;
                  until GvMailEntryLine.Next = 0;
                end;
                GrMailEntryLine.ChangeCompany(GtSourceCompany);
                GrMailEntryLine.Reset;
                if GrMailEntryLine.Find('-') then begin
                  repeat
                    GvMailEntryLine.ChangeCompany(GtDestCompany);
                    GvMailEntryLine.Copy(GrMailEntryLine);
                    GvMailEntryLine.Insert;
                    GrMailEntryLine.ChangeCompany(GtSourceCompany);
                  until GrMailEntryLine.Next = 0;
                end;

                GwWindowMain.Update(1,GrSelfServiceLink.TableCaption);
                GvSelfServiceLink.ChangeCompany(GtDestCompany);
                GvSelfServiceLink.Reset;
                if GvSelfServiceLink.Find('-') then begin
                  repeat
                    GvSelfServiceLink.DeleteAll;
                  until GvSelfServiceLink.Next = 0;
                end;
                GrSelfServiceLink.ChangeCompany(GtSourceCompany);
                GrSelfServiceLink.Reset;
                if GrSelfServiceLink.Find('-') then begin
                  repeat
                    GvSelfServiceLink.ChangeCompany(GtDestCompany);
                    GvSelfServiceLink.Copy(GrSelfServiceLink);
                    GvSelfServiceLink.Insert;
                    GrSelfServiceLink.ChangeCompany(GtSourceCompany);
                  until GrSelfServiceLink.Next = 0;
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
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..11
              GrEmployee.DeleteAll;
        #15..19
              GrSetupTM.DeleteAll;
        #23..27
              GrUserLineTM.DeleteAll;
            end;

            GrPermUserLine.Reset;
            if GrPermUserLine.Find('-') then begin
              GrPermUserLine.DeleteAll;
            end;

            GwWindowMain.Update(1,GrPermRole.TableCaption);
            GrPermRole.Reset;
            if GrPermRole.Find('-') then begin
              repeat
                GrUserLine.Reset;
                GrUserLine.SetRange(GrUserLine."Transfer from Permission Role",GrPermRole."Permission Role No.");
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
        #31..35
              GrDimCode.DeleteAll;
        #39..43
              GrDimValue.DeleteAll;
        #47..51
              GrDimGroup.DeleteAll;
        #55..57
              GrDimGroupLine.DeleteAll;
        #61..65
              GrCGPStructElem.DeleteAll;
        #69..73
              GrCGPStructTree.DeleteAll;
        #77..81
              GrCGPAssTemp.DeleteAll;
        #85..89
              GrCGPGroup.DeleteAll;
        #93..97
              GrCGPGroupLine.DeleteAll;
        #101..105
              GrProperty.DeleteAll;
        #109..111
              GrPropGroup.DeleteAll;
        #115..117
              GrPropGroupLine.DeleteAll;
        #121..125
              GrJobDescription.DeleteAll;
        #129..131
              GrJobDescrCGPGroup.DeleteAll;
        #135..137
              GrJobDescrCGPGroupLine.DeleteAll;
        #141..143
              GrJobDescrPropGroup.DeleteAll;
        #147..149
              GrJobDescrPropGroupLine.DeleteAll;
        #153..157
              GrJobAdvertisement.DeleteAll;
        #161..165
              GrEmplControl.DeleteAll;
        #169..173
              GrEmplControlAdditive.DeleteAll;
        #177..181
              GrEmplGroup.DeleteAll;
        #185..189
              GrEmplGroupLine.DeleteAll;
        #193..197
              GrEmplComplaint.DeleteAll;
        #201..205
              GrEmplAss.DeleteAll;
        #209..211
              GrEmplCGPGroup.DeleteAll;
        #215..217
              GrEmplCGPGroupLine.DeleteAll;
        #221..223
              GrEmplPropGroup.DeleteAll;
        #227..229
              GrEmplPropGroupLine.DeleteAll;
        #233..237
              GrEmplAppl.DeleteAll;
        #241..243
              GrEmplApplLine.DeleteAll;
        #247..251
              GrEmplToDo.DeleteAll;
        #255..259
              GrCockControl.DeleteAll;
        #263..265
              GrCockToDo.DeleteAll;
        #269..271
              GrCockToDoLine.DeleteAll;
        #275..277
              GrUserCock.DeleteAll;
        #281..283
              GrSetupCock.DeleteAll;
        #287..289
              GrUserCockLine.DeleteAll;
        #293..295
              GrSetupCockLine.DeleteAll;
        #307..311
              GrCockRemEmpl.DeleteAll;
        #315..319
              GrCockRemProp.DeleteAll;
        #323..327
              GrCockRemEmplProp.DeleteAll;
        #331..335
              GrCockAppl.DeleteAll;
        #339..343
              GrCockRemLog.DeleteAll;
        #347..351
              GrWorkflow.DeleteAll;
        #355..359
              GrWorkflowLine.DeleteAll;
        #363..367
              GrTextProc.DeleteAll;
        #371..375
              GrTextProcLine.DeleteAll;
        #379..383
              GrMailEntry.DeleteAll;
        #387..391
              GrMailEntryLine.DeleteAll;
        #395..399
              GrSelfServiceLink.DeleteAll;
        #403..418
                  GvEmployee.DeleteAll;
        #422..437
                  GvSetupTM.DeleteAll;
        #441..456
                  GvUserLineTM.DeleteAll;
        #460..470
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

                GwWindowMain.Update(1,GrPermRole.TableCaption);
                GvPermRole.ChangeCompany(GtDestCompany);
                GvPermRole.Reset;
                if GvPermRole.Find('-') then begin
                  GvPermRole.DeleteAll;
                end;
                GvPermRoleLine.Reset;
                if GvPermRoleLine.Find('-') then begin
                  GvPermRoleLine.DeleteAll;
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
        #471..475
                  GvDimCode.DeleteAll;
        #479..494
                  GvDimValue.DeleteAll;
        #498..513
                  GvDimGroup.DeleteAll;
        #517..530
                  GvDimGroupLine.DeleteAll;
        #534..549
                  GvCGPStructElem.DeleteAll;
        #553..568
                  GvCGPStructTree.DeleteAll;
        #572..587
                  GvCGPAssTemp.DeleteAll;
        #591..606
                  GvCGPGroup.DeleteAll;
        #610..625
                  GvCGPGroupLine.DeleteAll;
        #629..644
                  GvProperty.DeleteAll;
        #648..661
                  GvPropGroup.DeleteAll;
        #665..678
                  GvPropGroupLine.DeleteAll;
        #682..697
                  GvJobDescription.DeleteAll;
        #701..714
                  GvJobDescrCGPGroup.DeleteAll;
        #718..731
                  GvJobDescrCGPGroupLine.DeleteAll;
        #735..748
                  GvJobDescrPropGroup.DeleteAll;
        #752..765
                  GvJobDescrPropGroupLine.DeleteAll;
        #769..784
                  GvJobAdvertisement.DeleteAll;
        #788..803
                  GvEmplControl.DeleteAll;
        #807..822
                  GvEmplControlAdditive.DeleteAll;
        #826..841
                  GvEmplGroup.DeleteAll;
        #845..860
                  GvEmplGroupLine.DeleteAll;
        #864..879
                  GvEmplComplaint.DeleteAll;
        #883..898
                  GvEmplAss.DeleteAll;
        #902..915
                  GvEmplCGPGroup.DeleteAll;
        #919..932
                  GvEmplCGPGroupLine.DeleteAll;
        #936..949
                  GvEmplPropGroup.DeleteAll;
        #953..966
                  GvEmplPropGroupLine.DeleteAll;
        #970..985
                  GvEmplAppl.DeleteAll;
        #989..1002
                  GvEmplApplLine.DeleteAll;
        #1006..1021
                  GvEmplToDo.DeleteAll;
        #1025..1040
                  GvCockControl.DeleteAll;
        #1044..1057
                  GvCockToDo.DeleteAll;
        #1061..1074
                  GvCockToDoLine.DeleteAll;
        #1078..1091
                  GvUserCock.DeleteAll;
        #1095..1108
                  GvSetupCock.DeleteAll;
        #1112..1125
                  GvUserCockLine.DeleteAll;
        #1129..1142
                  GvSetupCockLine.DeleteAll;
        #1146..1157
        #1177..1180
                  GvCockRemEmpl.DeleteAll;
        #1184..1199
                  GvCockRemProp.DeleteAll;
        #1203..1218
                  GvCockRemEmplProp.DeleteAll;
        #1222..1237
                  GvCockAppl.DeleteAll;
        #1241..1256
                  GvCockRemLog.DeleteAll;
        #1260..1275
                  GvWorkflow.DeleteAll;
        #1279..1294
                  GvWorkflowLine.DeleteAll;
        #1298..1313
                  GvTextProc.DeleteAll;
        #1317..1332
                  GvTextProcLine.DeleteAll;
        #1336..1351
                  GvMailEntry.DeleteAll;
        #1355..1370
                  GvMailEntryLine.DeleteAll;
        #1374..1389
                  GvSelfServiceLink.DeleteAll;
        #1393..1414
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action221>"(Action 1113500115).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrSetupTM.TableCaption) then begin
            GrSetupTM.Reset;
            if GrSetupTM.Find('-') then begin
              repeat
                GrSetupTM.DeleteAll;
              until GrSetupTM.Next = 0;
            end;
            Message(TgText600,GrSetupTM.TableCaption);
          end;
        #15..23
            GvSetupTM.ChangeCompany(GtDestCompany);
            GvSetupTM.Reset;
            if GvSetupTM.Find('-') then begin
              repeat
                GvSetupTM.DeleteAll;
              until GvSetupTM.Next = 0;
            end;
            GrSetupTM.ChangeCompany(GtSourceCompany);
            GrSetupTM.Reset;
        #33..40
            Message(TgText606,GrSetupTM.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrSetupTM.DeleteAll;
        #12..26
              GvSetupTM.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action222>"(Action 1113500114).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrUserLineTM.TableCaption) then begin
            GrUserLineTM.Reset;
            if GrUserLineTM.Find('-') then begin
              repeat
                GrUserLineTM.DeleteAll;
              until GrUserLineTM.Next = 0;
            end;
            Message(TgText600,GrUserLineTM.TableCaption);
          end;
        #15..23
            GvUserLineTM.ChangeCompany(GtDestCompany);
            GvUserLineTM.Reset;
            if GvUserLineTM.Find('-') then begin
              repeat
                GvUserLineTM.DeleteAll;
              until GvUserLineTM.Next = 0;
            end;
            GrUserLineTM.ChangeCompany(GtSourceCompany);
            GrUserLineTM.Reset;
        #33..40
            Message(TgText606,GrUserLineTM.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrUserLineTM.DeleteAll;
        #12..26
              GvUserLineTM.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action223>"(Action 1113500100).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrDimCode.TableCaption) then begin
            GrDimCode.Reset;
            if GrDimCode.Find('-') then begin
              repeat
                GrDimCode.DeleteAll;
              until GrDimCode.Next = 0;
            end;
            Message(TgText600,GrDimCode.TableCaption);
          end;
        #15..23
            GvDimCode.ChangeCompany(GtDestCompany);
            GvDimCode.Reset;
            if GvDimCode.Find('-') then begin
              repeat
                GvDimCode.DeleteAll;
              until GvDimCode.Next = 0;
            end;
            GrDimCode.ChangeCompany(GtSourceCompany);
            GrDimCode.Reset;
        #33..40
            Message(TgText606,GrDimCode.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrDimCode.DeleteAll;
        #12..26
              GvDimCode.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action224>"(Action 1113500116).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrDimValue.TableCaption) then begin
            GrDimValue.Reset;
            if GrDimValue.Find('-') then begin
              repeat
                GrDimValue.DeleteAll;
              until GrDimValue.Next = 0;
            end;
            Message(TgText600,GrDimValue.TableCaption);
          end;
        #15..23
            GvDimValue.ChangeCompany(GtDestCompany);
            GvDimValue.Reset;
            if GvDimValue.Find('-') then begin
              repeat
                GvDimValue.DeleteAll;
              until GvDimValue.Next = 0;
            end;
            GrDimValue.ChangeCompany(GtSourceCompany);
            GrDimValue.Reset;
        #33..40
            Message(TgText606,GrDimValue.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrDimValue.DeleteAll;
        #12..26
              GvDimValue.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action225>"(Action 1113500119).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrDimGroup.TableCaption) then begin
            GrDimGroup.Reset;
            if GrDimGroup.Find('-') then begin
              repeat
                GrDimGroup.DeleteAll;
              until GrDimGroup.Next = 0;
            end;
            GrDimGroupLine.Reset;
            if GrDimGroupLine.Find('-') then begin
              repeat
                GrDimGroupLine.DeleteAll;
              until GrDimGroupLine.Next = 0;
            end;
            Message(TgText600,GrDimGroup.TableCaption);
          end;
        #21..29
            GvDimGroup.ChangeCompany(GtDestCompany);
            GvDimGroup.Reset;
            if GvDimGroup.Find('-') then begin
              repeat
                GvDimGroup.DeleteAll;
              until GvDimGroup.Next = 0;
            end;
            GrDimGroup.ChangeCompany(GtSourceCompany);
            GrDimGroup.Reset;
        #39..46
            GvDimGroupLine.ChangeCompany(GtDestCompany);
            GvDimGroupLine.Reset;
            if GvDimGroupLine.Find('-') then begin
              repeat
                GvDimGroupLine.DeleteAll;
              until GvDimGroupLine.Next = 0;
            end;
            GrDimGroupLine.ChangeCompany(GtSourceCompany);
            GrDimGroupLine.Reset;
        #56..63
            Message(TgText606,GrDimGroup.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrDimGroup.DeleteAll;
        #12..14
              GrDimGroupLine.DeleteAll;
        #18..32
              GvDimGroup.DeleteAll;
        #36..49
              GvDimGroupLine.DeleteAll;
        #53..66
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action226>"(Action 1113500058).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrCGPStructElem.TableCaption) then begin
            GrCGPStructElem.Reset;
            if GrCGPStructElem.Find('-') then begin
              repeat
                GrCGPStructElem.DeleteAll;
              until GrCGPStructElem.Next = 0;
            end;
            Message(TgText600,GrCGPStructElem.TableCaption);
          end;
        #15..23
            GvCGPStructElem.ChangeCompany(GtDestCompany);
            GvCGPStructElem.Reset;
            if GvCGPStructElem.Find('-') then begin
              repeat
                GvCGPStructElem.DeleteAll;
              until GvCGPStructElem.Next = 0;
            end;
            GrCGPStructElem.ChangeCompany(GtSourceCompany);
            GrCGPStructElem.Reset;
        #33..40
            Message(TgText606,GrCGPStructElem.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrCGPStructElem.DeleteAll;
        #12..26
              GvCGPStructElem.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action227>"(Action 1113500054).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrCGPStructTree.TableCaption) then begin
            GrCGPStructTree.Reset;
            if GrCGPStructTree.Find('-') then begin
              repeat
                GrCGPStructTree.DeleteAll;
              until GrCGPStructTree.Next = 0;
            end;
            Message(TgText600,GrCGPStructTree.TableCaption);
          end;
        #15..23
            GvCGPStructTree.ChangeCompany(GtDestCompany);
            GvCGPStructTree.Reset;
            if GvCGPStructTree.Find('-') then begin
              repeat
                GvCGPStructTree.DeleteAll;
              until GvCGPStructTree.Next = 0;
            end;
            GrCGPStructTree.ChangeCompany(GtSourceCompany);
            GrCGPStructTree.Reset;
        #33..40
            Message(TgText606,GrCGPStructTree.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrCGPStructTree.DeleteAll;
        #12..26
              GvCGPStructTree.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action228>"(Action 1113500057).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrCGPAssTemp.TableCaption) then begin
            GrCGPAssTemp.Reset;
            if GrCGPAssTemp.Find('-') then begin
              repeat
                GrCGPAssTemp.DeleteAll;
              until GrCGPAssTemp.Next = 0;
            end;
            Message(TgText600,GrCGPAssTemp.TableCaption);
          end;
        #15..23
            GvCGPAssTemp.ChangeCompany(GtDestCompany);
            GvCGPAssTemp.Reset;
            if GvCGPAssTemp.Find('-') then begin
              repeat
                GvCGPAssTemp.DeleteAll;
              until GvCGPAssTemp.Next = 0;
            end;
            GrCGPAssTemp.ChangeCompany(GtSourceCompany);
            GrCGPAssTemp.Reset;
        #33..40
            Message(TgText606,GrCGPAssTemp.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrCGPAssTemp.DeleteAll;
        #12..26
              GvCGPAssTemp.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action229>"(Action 1113500055).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrCGPGroup.TableCaption) then begin
            GrCGPGroup.Reset;
            if GrCGPGroup.Find('-') then begin
              repeat
                GrCGPGroup.DeleteAll;
              until GrCGPGroup.Next = 0;
            end;
            GrCGPGroupLine.Reset;
            if GrCGPGroupLine.Find('-') then begin
              repeat
                GrCGPGroupLine.DeleteAll;
              until GrCGPGroupLine.Next = 0;
            end;
            Message(TgText600,GrCGPGroup.TableCaption);
          end;
        #21..29
            GvCGPGroup.ChangeCompany(GtDestCompany);
            GvCGPGroup.Reset;
            if GvCGPGroup.Find('-') then begin
              repeat
                GvCGPGroup.DeleteAll;
              until GvCGPGroup.Next = 0;
            end;
            GrCGPGroup.ChangeCompany(GtSourceCompany);
            GrCGPGroup.Reset;
        #39..46
            GvCGPGroupLine.ChangeCompany(GtDestCompany);
            GvCGPGroupLine.Reset;
            if GvCGPGroupLine.Find('-') then begin
              repeat
                GvCGPGroupLine.DeleteAll;
              until GvCGPGroupLine.Next = 0;
            end;
            GrCGPGroupLine.ChangeCompany(GtSourceCompany);
            GrCGPGroupLine.Reset;
        #56..63
            Message(TgText606,GrCGPGroup.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrCGPGroup.DeleteAll;
        #12..14
              GrCGPGroupLine.DeleteAll;
        #18..32
              GvCGPGroup.DeleteAll;
        #36..49
              GvCGPGroupLine.DeleteAll;
        #53..66
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action230>"(Action 1113500053).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrProperty.TableCaption) then begin
            GrProperty.Reset;
            if GrProperty.Find('-') then begin
              repeat
                GrProperty.DeleteAll;
              until GrProperty.Next = 0;
            end;
            Message(TgText600,GrProperty.TableCaption);
          end;
        #15..23
            GvProperty.ChangeCompany(GtDestCompany);
            GvProperty.Reset;
            if GvProperty.Find('-') then begin
              repeat
                GvProperty.DeleteAll;
              until GvProperty.Next = 0;
            end;
            GrProperty.ChangeCompany(GtSourceCompany);
            GrProperty.Reset;
        #33..40
            Message(TgText606,GrProperty.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrProperty.DeleteAll;
        #12..26
              GvProperty.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action231>"(Action 1000000001).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrPropGroup.TableCaption) then begin
            GrPropGroup.Reset;
            if GrPropGroup.Find('-') then begin
              repeat
                GrPropGroup.DeleteAll;
              until GrPropGroup.Next = 0;
            end;
            GrPropGroupLine.Reset;
            if GrPropGroupLine.Find('-') then begin
              repeat
                GrPropGroupLine.DeleteAll;
              until GrPropGroupLine.Next = 0;
            end;
            Message(TgText600,GrPropGroup.TableCaption);
          end;
        #21..29
            GvPropGroup.ChangeCompany(GtDestCompany);
            GvPropGroup.Reset;
            if GvPropGroup.Find('-') then begin
              repeat
                GvPropGroup.DeleteAll;
              until GvPropGroup.Next = 0;
            end;
            GrPropGroup.ChangeCompany(GtSourceCompany);
            GrPropGroup.Reset;
        #39..46
            GvPropGroupLine.ChangeCompany(GtDestCompany);
            GvPropGroupLine.Reset;
            if GvPropGroupLine.Find('-') then begin
              repeat
                GvPropGroupLine.DeleteAll;
              until GvPropGroupLine.Next = 0;
            end;
            GrPropGroupLine.ChangeCompany(GtSourceCompany);
            GrPropGroupLine.Reset;
        #56..63
            Message(TgText606,GrPropGroup.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrPropGroup.DeleteAll;
        #12..14
              GrPropGroupLine.DeleteAll;
        #18..32
              GvPropGroup.DeleteAll;
        #36..49
              GvPropGroupLine.DeleteAll;
        #53..66
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action232>"(Action 1113500117).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrJobDescription.TableCaption) then begin
            GrJobDescription.Reset;
            if GrJobDescription.Find('-') then begin
              repeat
                GrJobDescription.DeleteAll;
              until GrJobDescription.Next = 0;
            end;
            GrJobDescrCGPGroup.Reset;
            if GrJobDescrCGPGroup.Find('-') then begin
              repeat
                GrJobDescrCGPGroup.DeleteAll;
              until GrJobDescrCGPGroup.Next = 0;
            end;
            GrJobDescrCGPGroupLine.Reset;
            if GrJobDescrCGPGroupLine.Find('-') then begin
              repeat
                GrJobDescrCGPGroupLine.DeleteAll;
              until GrJobDescrCGPGroupLine.Next = 0;
            end;
            GrJobDescrPropGroup.Reset;
            if GrJobDescrPropGroup.Find('-') then begin
              repeat
                GrJobDescrPropGroup.DeleteAll;
              until GrJobDescrPropGroup.Next = 0;
            end;
            GrJobDescrPropGroupLine.Reset;
            if GrJobDescrPropGroupLine.Find('-') then begin
              repeat
                GrJobDescrPropGroupLine.DeleteAll;
              until GrJobDescrPropGroupLine.Next = 0;
            end;
            Message(TgText600,GrJobDescription.TableCaption);
          end;
        #39..47
            GvJobDescription.ChangeCompany(GtDestCompany);
            GvJobDescription.Reset;
            if GvJobDescription.Find('-') then begin
              repeat
                GvJobDescription.DeleteAll;
              until GvJobDescription.Next = 0;
            end;
            GrJobDescription.ChangeCompany(GtSourceCompany);
            GrJobDescription.Reset;
        #57..64
            GvJobDescrCGPGroup.ChangeCompany(GtDestCompany);
            GvJobDescrCGPGroup.Reset;
            if GvJobDescrCGPGroup.Find('-') then begin
              repeat
                GvJobDescrCGPGroup.DeleteAll;
              until GvJobDescrCGPGroup.Next = 0;
            end;
            GrJobDescrCGPGroup.ChangeCompany(GtSourceCompany);
            GrJobDescrCGPGroup.Reset;
        #74..81
            GvJobDescrCGPGroupLine.ChangeCompany(GtDestCompany);
            GvJobDescrCGPGroupLine.Reset;
            if GvJobDescrCGPGroupLine.Find('-') then begin
              repeat
                GvJobDescrCGPGroupLine.DeleteAll;
              until GvJobDescrCGPGroupLine.Next = 0;
            end;
            GrJobDescrCGPGroupLine.ChangeCompany(GtSourceCompany);
            GrJobDescrCGPGroupLine.Reset;
        #91..98
            GvJobDescrPropGroup.ChangeCompany(GtDestCompany);
            GvJobDescrPropGroup.Reset;
            if GvJobDescrPropGroup.Find('-') then begin
              repeat
                GvJobDescrPropGroup.DeleteAll;
              until GvJobDescrPropGroup.Next = 0;
            end;
            GrJobDescrPropGroup.ChangeCompany(GtSourceCompany);
            GrJobDescrPropGroup.Reset;
        #108..115
            GvJobDescrPropGroupLine.ChangeCompany(GtDestCompany);
            GvJobDescrPropGroupLine.Reset;
            if GvJobDescrPropGroupLine.Find('-') then begin
              repeat
                GvJobDescrPropGroupLine.DeleteAll;
              until GvJobDescrPropGroupLine.Next = 0;
            end;
            GrJobDescrPropGroupLine.ChangeCompany(GtSourceCompany);
            GrJobDescrPropGroupLine.Reset;
        #125..132
            Message(TgText606,GrJobDescription.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrJobDescription.DeleteAll;
        #12..14
              GrJobDescrCGPGroup.DeleteAll;
        #18..20
              GrJobDescrCGPGroupLine.DeleteAll;
        #24..26
              GrJobDescrPropGroup.DeleteAll;
        #30..32
              GrJobDescrPropGroupLine.DeleteAll;
        #36..50
              GvJobDescription.DeleteAll;
        #54..67
              GvJobDescrCGPGroup.DeleteAll;
        #71..84
              GvJobDescrCGPGroupLine.DeleteAll;
        #88..101
              GvJobDescrPropGroup.DeleteAll;
        #105..118
              GvJobDescrPropGroupLine.DeleteAll;
        #122..135
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action233>"(Action 1000000000).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrJobAdvertisement.TableCaption) then begin
            GrJobAdvertisement.Reset;
            if GrJobAdvertisement.Find('-') then begin
              repeat
                GrJobAdvertisement.DeleteAll;
              until GrJobAdvertisement.Next = 0;
            end;
            Message(TgText600,GrJobAdvertisement.TableCaption);
          end;
        #15..23
            GvJobAdvertisement.ChangeCompany(GtDestCompany);
            GvJobAdvertisement.Reset;
            if GvJobAdvertisement.Find('-') then begin
              repeat
                GvJobAdvertisement.DeleteAll;
              until GvJobAdvertisement.Next = 0;
            end;
            GrJobAdvertisement.ChangeCompany(GtSourceCompany);
            GrJobAdvertisement.Reset;
        #33..40
            Message(TgText606,GrJobAdvertisement.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrJobAdvertisement.DeleteAll;
        #12..26
              GvJobAdvertisement.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action234>"(Action 1113500035).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrEmplControl.TableCaption) then begin
            GrEmplControl.Reset;
            if GrEmplControl.Find('-') then begin
              repeat
                GrEmplControl.DeleteAll;
              until GrEmplControl.Next = 0;
            end;
            Message(TgText600,GrEmplControl.TableCaption);
          end;
        #15..23
            GvEmplControl.ChangeCompany(GtDestCompany);
            GvEmplControl.Reset;
            if GvEmplControl.Find('-') then begin
              repeat
                GvEmplControl.DeleteAll;
              until GvEmplControl.Next = 0;
            end;
            GrEmplControl.ChangeCompany(GtSourceCompany);
            GrEmplControl.Reset;
        #33..40
            Message(TgText606,GrEmplControl.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrEmplControl.DeleteAll;
        #12..26
              GvEmplControl.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action235>"(Action 1113500112).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrEmplControlAdditive.TableCaption) then begin
            GrEmplControlAdditive.Reset;
            if GrEmplControlAdditive.Find('-') then begin
              repeat
                GrEmplControlAdditive.DeleteAll;
              until GrEmplControlAdditive.Next = 0;
            end;
            Message(TgText600,GrEmplControlAdditive.TableCaption);
          end;
        #15..23
            GvEmplControlAdditive.ChangeCompany(GtDestCompany);
            GvEmplControlAdditive.Reset;
            if GvEmplControlAdditive.Find('-') then begin
              repeat
                GvEmplControlAdditive.DeleteAll;
              until GvEmplControlAdditive.Next = 0;
            end;
            GrEmplControlAdditive.ChangeCompany(GtSourceCompany);
            GrEmplControlAdditive.Reset;
        #33..40
            Message(TgText606,GrEmplControlAdditive.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrEmplControlAdditive.DeleteAll;
        #12..26
              GvEmplControlAdditive.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action236>"(Action 1000000003).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrEmplGroup.TableCaption) then begin
            GrEmplGroup.Reset;
            if GrEmplGroup.Find('-') then begin
              repeat
                GrEmplGroup.DeleteAll;
              until GrEmplGroup.Next = 0;
            end;
            GrEmplGroupLine.Reset;
            if GrEmplGroupLine.Find('-') then begin
              repeat
                GrEmplGroupLine.DeleteAll;
              until GrEmplGroupLine.Next = 0;
            end;
            Message(TgText600,GrEmplGroup.TableCaption);
          end;
        #21..29
            GvEmplGroup.ChangeCompany(GtDestCompany);
            GvEmplGroup.Reset;
            if GvEmplGroup.Find('-') then begin
              repeat
                GvEmplGroup.DeleteAll;
              until GvEmplGroup.Next = 0;
            end;
            GrEmplGroup.ChangeCompany(GtSourceCompany);
            GrEmplGroup.Reset;
        #39..46
            GvEmplGroupLine.ChangeCompany(GtDestCompany);
            GvEmplGroupLine.Reset;
            if GvEmplGroupLine.Find('-') then begin
              repeat
                GvEmplGroupLine.DeleteAll;
              until GvEmplGroupLine.Next = 0;
            end;
            GrEmplGroupLine.ChangeCompany(GtSourceCompany);
            GrEmplGroupLine.Reset;
        #56..63
            Message(TgText606,GrEmplGroup.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrEmplGroup.DeleteAll;
        #12..14
              GrEmplGroupLine.DeleteAll;
        #18..32
              GvEmplGroup.DeleteAll;
        #36..49
              GvEmplGroupLine.DeleteAll;
        #53..66
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action237>"(Action 1113500036).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrEmplComplaint.TableCaption) then begin
            GrEmplComplaint.Reset;
            if GrEmplComplaint.Find('-') then begin
              repeat
                GrEmplComplaint.DeleteAll;
              until GrEmplComplaint.Next = 0;
            end;
            Message(TgText600,GrEmplComplaint.TableCaption);
          end;
        #15..23
            GvEmplComplaint.ChangeCompany(GtDestCompany);
            GvEmplComplaint.Reset;
            if GvEmplComplaint.Find('-') then begin
              repeat
                GvEmplComplaint.DeleteAll;
              until GvEmplComplaint.Next = 0;
            end;
            GrEmplComplaint.ChangeCompany(GtSourceCompany);
            GrEmplComplaint.Reset;
        #33..40
            Message(TgText606,GrEmplComplaint.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrEmplComplaint.DeleteAll;
        #12..26
              GvEmplComplaint.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action238>"(Action 1113500118).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrEmplAss.TableCaption) then begin
            GrEmplAss.Reset;
            if GrEmplAss.Find('-') then begin
              repeat
                GrEmplAss.DeleteAll;
              until GrEmplAss.Next = 0;
            end;
            GrEmplCGPGroup.Reset;
            if GrEmplCGPGroup.Find('-') then begin
              repeat
                GrEmplCGPGroup.DeleteAll;
              until GrEmplCGPGroup.Next = 0;
            end;
            GrEmplCGPGroupLine.Reset;
            if GrEmplCGPGroupLine.Find('-') then begin
              repeat
                GrEmplCGPGroupLine.DeleteAll;
              until GrEmplCGPGroupLine.Next = 0;
            end;
            GrEmplPropGroup.Reset;
            if GrEmplPropGroup.Find('-') then begin
              repeat
                GrEmplPropGroup.DeleteAll;
              until GrEmplPropGroup.Next = 0;
            end;
            GrEmplPropGroupLine.Reset;
            if GrEmplPropGroupLine.Find('-') then begin
              repeat
                GrEmplPropGroupLine.DeleteAll;
              until GrEmplPropGroupLine.Next = 0;
            end;
            Message(TgText600,GrEmplAss.TableCaption);
          end;
        #39..47
            GvEmplAss.ChangeCompany(GtDestCompany);
            GvEmplAss.Reset;
            if GvEmplAss.Find('-') then begin
              repeat
                GvEmplAss.DeleteAll;
              until GvEmplAss.Next = 0;
            end;
            GrEmplAss.ChangeCompany(GtSourceCompany);
            GrEmplAss.Reset;
        #57..64
            GvEmplCGPGroup.ChangeCompany(GtDestCompany);
            GvEmplCGPGroup.Reset;
            if GvEmplCGPGroup.Find('-') then begin
              repeat
                GvEmplCGPGroup.DeleteAll;
              until GvEmplCGPGroup.Next = 0;
            end;
            GrEmplCGPGroup.ChangeCompany(GtSourceCompany);
            GrEmplCGPGroup.Reset;
        #74..81
            GvEmplCGPGroupLine.ChangeCompany(GtDestCompany);
            GvEmplCGPGroupLine.Reset;
            if GvEmplCGPGroupLine.Find('-') then begin
              repeat
                GvEmplCGPGroupLine.DeleteAll;
              until GvEmplCGPGroupLine.Next = 0;
            end;
            GrEmplCGPGroupLine.ChangeCompany(GtSourceCompany);
            GrEmplCGPGroupLine.Reset;
        #91..98
            GvEmplPropGroup.ChangeCompany(GtDestCompany);
            GvEmplPropGroup.Reset;
            if GvEmplPropGroup.Find('-') then begin
              repeat
                GvEmplPropGroup.DeleteAll;
              until GvEmplPropGroup.Next = 0;
            end;
            GrEmplPropGroup.ChangeCompany(GtSourceCompany);
            GrEmplPropGroup.Reset;
        #108..115
            GvEmplPropGroupLine.ChangeCompany(GtDestCompany);
            GvEmplPropGroupLine.Reset;
            if GvEmplPropGroupLine.Find('-') then begin
              repeat
                GvEmplPropGroupLine.DeleteAll;
              until GvEmplPropGroupLine.Next = 0;
            end;
            GrEmplPropGroupLine.ChangeCompany(GtSourceCompany);
            GrEmplPropGroupLine.Reset;
        #125..132
            Message(TgText606,GrEmplAss.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrEmplAss.DeleteAll;
        #12..14
              GrEmplCGPGroup.DeleteAll;
        #18..20
              GrEmplCGPGroupLine.DeleteAll;
        #24..26
              GrEmplPropGroup.DeleteAll;
        #30..32
              GrEmplPropGroupLine.DeleteAll;
        #36..50
              GvEmplAss.DeleteAll;
        #54..67
              GvEmplCGPGroup.DeleteAll;
        #71..84
              GvEmplCGPGroupLine.DeleteAll;
        #88..101
              GvEmplPropGroup.DeleteAll;
        #105..118
              GvEmplPropGroupLine.DeleteAll;
        #122..135
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action239>"(Action 1113500120).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrEmplAppl.TableCaption) then begin
            GrEmplAppl.Reset;
            if GrEmplAppl.Find('-') then begin
              repeat
                GrEmplAppl.DeleteAll;
              until GrEmplAppl.Next = 0;
            end;
            GrEmplApplLine.Reset;
            if GrEmplApplLine.Find('-') then begin
              repeat
                GrEmplApplLine.DeleteAll;
              until GrEmplApplLine.Next = 0;
            end;
            Message(TgText600,GrEmplAppl.TableCaption);
          end;
        #21..29
            GvEmplAppl.ChangeCompany(GtDestCompany);
            GvEmplAppl.Reset;
            if GvEmplAppl.Find('-') then begin
              repeat
                GvEmplAppl.DeleteAll;
              until GvEmplAppl.Next = 0;
            end;
            GrEmplAppl.ChangeCompany(GtSourceCompany);
            GrEmplAppl.Reset;
        #39..46
            GvEmplApplLine.ChangeCompany(GtDestCompany);
            GvEmplApplLine.Reset;
            if GvEmplApplLine.Find('-') then begin
              repeat
                GvEmplApplLine.DeleteAll;
              until GvEmplApplLine.Next = 0;
            end;
            GrEmplApplLine.ChangeCompany(GtSourceCompany);
            GrEmplApplLine.Reset;
        #56..63
            Message(TgText606,GrEmplAppl.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrEmplAppl.DeleteAll;
        #12..14
              GrEmplApplLine.DeleteAll;
        #18..32
              GvEmplAppl.DeleteAll;
        #36..49
              GvEmplApplLine.DeleteAll;
        #53..66
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action240>"(Action 1000000007).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrEmplToDo.TableCaption) then begin
            GrEmplToDo.Reset;
            if GrEmplToDo.Find('-') then begin
              repeat
                GrEmplToDo.DeleteAll;
              until GrEmplToDo.Next = 0;
            end;
            Message(TgText600,GrEmplToDo.TableCaption);
          end;
        #15..23
            GvEmplToDo.ChangeCompany(GtDestCompany);
            GvEmplToDo.Reset;
            if GvEmplToDo.Find('-') then begin
              repeat
                GvEmplToDo.DeleteAll;
              until GvEmplToDo.Next = 0;
            end;
            GrEmplToDo.ChangeCompany(GtSourceCompany);
            GrEmplToDo.Reset;
        #33..40
            Message(TgText606,GrEmplToDo.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrEmplToDo.DeleteAll;
        #12..26
              GvEmplToDo.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action241>"(Action 1113500121).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrCockControl.TableCaption) then begin
            GrCockControl.Reset;
            if GrCockControl.Find('-') then begin
              repeat
                GrCockControl.DeleteAll;
              until GrCockControl.Next = 0;
            end;
            GrCockToDo.Reset;
            if GrCockToDo.Find('-') then begin
              repeat
                GrCockToDo.DeleteAll;
              until GrCockToDo.Next = 0;
            end;
            GrCockToDoLine.Reset;
            if GrCockToDoLine.Find('-') then begin
              repeat
                GrCockToDoLine.DeleteAll;
              until GrCockToDoLine.Next = 0;
            end;
            GrUserCock.Reset;
            if GrUserCock.Find('-') then begin
              repeat
                GrUserCock.DeleteAll;
              until GrUserCock.Next = 0;
            end;
            GrSetupCock.Reset;
            if GrSetupCock.Find('-') then begin
              repeat
                GrSetupCock.DeleteAll;
              until GrSetupCock.Next = 0;
            end;
            GrUserCockLine.Reset;
            if GrUserCockLine.Find('-') then begin
              repeat
                GrUserCockLine.DeleteAll;
              until GrUserCockLine.Next = 0;
            end;
            GrSetupCockLine.Reset;
            if GrSetupCockLine.Find('-') then begin
              repeat
                GrSetupCockLine.DeleteAll;
              until GrSetupCockLine.Next = 0;
            end;
            Message(TgText600,GrCockControl.TableCaption);
          end;
        #51..59
            GvCockControl.ChangeCompany(GtDestCompany);
            GvCockControl.Reset;
            if GvCockControl.Find('-') then begin
              repeat
                GvCockControl.DeleteAll;
              until GvCockControl.Next = 0;
            end;
            GrCockControl.ChangeCompany(GtSourceCompany);
            GrCockControl.Reset;
        #69..76
            GvCockToDo.ChangeCompany(GtDestCompany);
            GvCockToDo.Reset;
            if GvCockToDo.Find('-') then begin
              repeat
                GvCockToDo.DeleteAll;
              until GvCockToDo.Next = 0;
            end;
            GrCockToDo.ChangeCompany(GtSourceCompany);
            GrCockToDo.Reset;
        #86..93
            GvCockToDoLine.ChangeCompany(GtDestCompany);
            GvCockToDoLine.Reset;
            if GvCockToDoLine.Find('-') then begin
              repeat
                GvCockToDoLine.DeleteAll;
              until GvCockToDoLine.Next = 0;
            end;
            GrCockToDoLine.ChangeCompany(GtSourceCompany);
            GrCockToDoLine.Reset;
        #103..110
            GvUserCock.ChangeCompany(GtDestCompany);
            GvUserCock.Reset;
            if GvUserCock.Find('-') then begin
              repeat
                GvUserCock.DeleteAll;
              until GvUserCock.Next = 0;
            end;
            GrUserCock.ChangeCompany(GtSourceCompany);
            GrUserCock.Reset;
        #120..127
            GvSetupCock.ChangeCompany(GtDestCompany);
            GvSetupCock.Reset;
            if GvSetupCock.Find('-') then begin
              repeat
                GvSetupCock.DeleteAll;
              until GvSetupCock.Next = 0;
            end;
            GrSetupCock.ChangeCompany(GtSourceCompany);
            GrSetupCock.Reset;
        #137..144
            GvUserCockLine.ChangeCompany(GtDestCompany);
            GvUserCockLine.Reset;
            if GvUserCockLine.Find('-') then begin
              repeat
                GvUserCockLine.DeleteAll;
              until GvUserCockLine.Next = 0;
            end;
            GrUserCockLine.ChangeCompany(GtSourceCompany);
            GrUserCockLine.Reset;
        #154..161
            GvSetupCockLine.ChangeCompany(GtDestCompany);
            GvSetupCockLine.Reset;
            if GvSetupCockLine.Find('-') then begin
              repeat
                GvSetupCockLine.DeleteAll;
              until GvSetupCockLine.Next = 0;
            end;
            GrSetupCockLine.ChangeCompany(GtSourceCompany);
            GrSetupCockLine.Reset;
        #171..178
            Message(TgText606,GrCockControl.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrCockControl.DeleteAll;
        #12..14
              GrCockToDo.DeleteAll;
        #18..20
              GrCockToDoLine.DeleteAll;
        #24..26
              GrUserCock.DeleteAll;
        #30..32
              GrSetupCock.DeleteAll;
        #36..38
              GrUserCockLine.DeleteAll;
        #42..44
              GrSetupCockLine.DeleteAll;
        #48..62
              GvCockControl.DeleteAll;
        #66..79
              GvCockToDo.DeleteAll;
        #83..96
              GvCockToDoLine.DeleteAll;
        #100..113
              GvUserCock.DeleteAll;
        #117..130
              GvSetupCock.DeleteAll;
        #134..147
              GvUserCockLine.DeleteAll;
        #151..164
              GvSetupCockLine.DeleteAll;
        #168..181
        */
        //end;
        modify("<Action242>")
        {
            Visible = false;
        }


        //Unsupported feature: Code Modification on ""<Action243>"(Action 1113500125).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrCockRemEmpl.TableCaption) then begin
            GrCockRemEmpl.Reset;
            if GrCockRemEmpl.Find('-') then begin
              repeat
                GrCockRemEmpl.DeleteAll;
              until GrCockRemEmpl.Next = 0;
            end;
            Message(TgText600,GrCockRemEmpl.TableCaption);
          end;
        #15..23
            GvCockRemEmpl.ChangeCompany(GtDestCompany);
            GvCockRemEmpl.Reset;
            if GvCockRemEmpl.Find('-') then begin
              repeat
                GvCockRemEmpl.DeleteAll;
              until GvCockRemEmpl.Next = 0;
            end;
            GrCockRemEmpl.ChangeCompany(GtSourceCompany);
            GrCockRemEmpl.Reset;
        #33..40
            Message(TgText606,GrCockRemEmpl.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrCockRemEmpl.DeleteAll;
        #12..26
              GvCockRemEmpl.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action244>"(Action 1113500124).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrCockRemProp.TableCaption) then begin
            GrCockRemProp.Reset;
            if GrCockRemProp.Find('-') then begin
              repeat
                GrCockRemProp.DeleteAll;
              until GrCockRemProp.Next = 0;
            end;
            Message(TgText600,GrCockRemProp.TableCaption);
          end;
        #15..23
            GvCockRemProp.ChangeCompany(GtDestCompany);
            GvCockRemProp.Reset;
            if GvCockRemProp.Find('-') then begin
              repeat
                GvCockRemProp.DeleteAll;
              until GvCockRemProp.Next = 0;
            end;
            GrCockRemProp.ChangeCompany(GtSourceCompany);
            GrCockRemProp.Reset;
        #33..40
            Message(TgText606,GrCockRemProp.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrCockRemProp.DeleteAll;
        #12..26
              GvCockRemProp.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action245>"(Action 1113500123).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrCockRemEmplProp.TableCaption) then begin
            GrCockRemEmplProp.Reset;
            if GrCockRemEmplProp.Find('-') then begin
              repeat
                GrCockRemEmplProp.DeleteAll;
              until GrCockRemEmplProp.Next = 0;
            end;
            Message(TgText600,GrCockRemEmplProp.TableCaption);
          end;
        #15..23
            GvCockRemEmplProp.ChangeCompany(GtDestCompany);
            GvCockRemEmplProp.Reset;
            if GvCockRemEmplProp.Find('-') then begin
              repeat
                GvCockRemEmplProp.DeleteAll;
              until GvCockRemEmplProp.Next = 0;
            end;
            GrCockRemEmplProp.ChangeCompany(GtSourceCompany);
            GrCockRemEmplProp.Reset;
        #33..40
            Message(TgText606,GrCockRemEmplProp.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrCockRemEmplProp.DeleteAll;
        #12..26
              GvCockRemEmplProp.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action246>"(Action 1000000002).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrCockAppl.TableCaption) then begin
            GrCockAppl.Reset;
            if GrCockAppl.Find('-') then begin
              repeat
                GrCockAppl.DeleteAll;
              until GrCockAppl.Next = 0;
            end;
            Message(TgText600,GrCockAppl.TableCaption);
          end;
        #15..23
            GvCockAppl.ChangeCompany(GtDestCompany);
            GvCockAppl.Reset;
            if GvCockAppl.Find('-') then begin
              repeat
                GvCockAppl.DeleteAll;
              until GvCockAppl.Next = 0;
            end;
            GrCockAppl.ChangeCompany(GtSourceCompany);
            GrCockAppl.Reset;
        #33..40
            Message(TgText606,GrCockAppl.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrCockAppl.DeleteAll;
        #12..26
              GvCockAppl.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action247>"(Action 1000000008).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrCockRemLog.TableCaption) then begin
            GrCockRemLog.Reset;
            if GrCockRemLog.Find('-') then begin
              repeat
                GrCockRemLog.DeleteAll;
              until GrCockRemLog.Next = 0;
            end;
            Message(TgText600,GrCockRemLog.TableCaption);
          end;
        #15..23
            GvCockRemLog.ChangeCompany(GtDestCompany);
            GvCockRemLog.Reset;
            if GvCockRemLog.Find('-') then begin
              repeat
                GvCockRemLog.DeleteAll;
              until GvCockRemLog.Next = 0;
            end;
            GrCockRemLog.ChangeCompany(GtSourceCompany);
            GrCockRemLog.Reset;
        #33..40
            Message(TgText606,GrCockRemLog.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrCockRemLog.DeleteAll;
        #12..26
              GvCockRemLog.DeleteAll;
        #30..43
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action248>"(Action 1000000006).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrWorkflow.TableCaption) then begin
            GrWorkflow.Reset;
            if GrWorkflow.Find('-') then begin
              repeat
                GrWorkflow.DeleteAll;
              until GrWorkflow.Next = 0;
            end;
            GrWorkflowLine.Reset;
            if GrWorkflowLine.Find('-') then begin
              repeat
                GrWorkflowLine.DeleteAll;
              until GrWorkflowLine.Next = 0;
            end;
            Message(TgText600,GrWorkflow.TableCaption);
          end;
        #21..29
            GvWorkflow.ChangeCompany(GtDestCompany);
            GvWorkflow.Reset;
            if GvWorkflow.Find('-') then begin
              repeat
                GvWorkflow.DeleteAll;
              until GvWorkflow.Next = 0;
            end;
            GrWorkflow.ChangeCompany(GtSourceCompany);
            GrWorkflow.Reset;
        #39..46
            GvWorkflowLine.ChangeCompany(GtDestCompany);
            GvWorkflowLine.Reset;
            if GvWorkflowLine.Find('-') then begin
              repeat
                GvWorkflowLine.DeleteAll;
              until GvWorkflowLine.Next = 0;
            end;
            GrWorkflowLine.ChangeCompany(GtSourceCompany);
            GrWorkflowLine.Reset;
        #56..63
            Message(TgText606,GrWorkflow.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrWorkflow.DeleteAll;
        #12..14
              GrWorkflowLine.DeleteAll;
        #18..32
              GvWorkflow.DeleteAll;
        #36..49
              GvWorkflowLine.DeleteAll;
        #53..66
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action249>"(Action 1000000005).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrTextProc.TableCaption) then begin
            GrTextProc.Reset;
            if GrTextProc.Find('-') then begin
              repeat
                GrTextProc.DeleteAll;
              until GrTextProc.Next = 0;
            end;
            GrTextProcLine.Reset;
            if GrTextProcLine.Find('-') then begin
              repeat
                GrTextProcLine.DeleteAll;
              until GrTextProcLine.Next = 0;
            end;
            Message(TgText600,GrTextProc.TableCaption);
          end;
        #21..29
            GvTextProc.ChangeCompany(GtDestCompany);
            GvTextProc.Reset;
            if GvTextProc.Find('-') then begin
              repeat
                GvTextProc.DeleteAll;
              until GvTextProc.Next = 0;
            end;
            GrTextProc.ChangeCompany(GtSourceCompany);
            GrTextProc.Reset;
        #39..46
            GvTextProcLine.ChangeCompany(GtDestCompany);
            GvTextProcLine.Reset;
            if GvTextProcLine.Find('-') then begin
              repeat
                GvTextProcLine.DeleteAll;
              until GvTextProcLine.Next = 0;
            end;
            GrTextProcLine.ChangeCompany(GtSourceCompany);
            GrTextProcLine.Reset;
        #56..63
            Message(TgText606,GrTextProc.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrTextProc.DeleteAll;
        #12..14
              GrTextProcLine.DeleteAll;
        #18..32
              GvTextProc.DeleteAll;
        #36..49
              GvTextProcLine.DeleteAll;
        #53..66
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action250>"(Action 1000000004).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrMailEntry.TableCaption) then begin
            GrMailEntry.Reset;
            if GrMailEntry.Find('-') then begin
              repeat
                GrMailEntry.DeleteAll;
              until GrMailEntry.Next = 0;
            end;
            GrMailEntryLine.Reset;
            if GrMailEntryLine.Find('-') then begin
              repeat
                GrMailEntryLine.DeleteAll;
              until GrMailEntryLine.Next = 0;
            end;
            Message(TgText600,GrMailEntry.TableCaption);
          end;
        #21..29
            GvMailEntry.ChangeCompany(GtDestCompany);
            GvMailEntry.Reset;
            if GvMailEntry.Find('-') then begin
              repeat
                GvMailEntry.DeleteAll;
              until GvMailEntry.Next = 0;
            end;
            GrMailEntry.ChangeCompany(GtSourceCompany);
            GrMailEntry.Reset;
        #39..46
            GvMailEntryLine.ChangeCompany(GtDestCompany);
            GvMailEntryLine.Reset;
            if GvMailEntryLine.Find('-') then begin
              repeat
                GvMailEntryLine.DeleteAll;
              until GvMailEntryLine.Next = 0;
            end;
            GrMailEntryLine.ChangeCompany(GtSourceCompany);
            GrMailEntryLine.Reset;
        #56..63
            Message(TgText606,GrMailEntry.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrMailEntry.DeleteAll;
        #12..14
              GrMailEntryLine.DeleteAll;
        #18..32
              GvMailEntry.DeleteAll;
        #36..49
              GvMailEntryLine.DeleteAll;
        #53..66
        */
        //end;


        //Unsupported feature: Code Modification on ""<Action251>"(Action 1000000009).OnAction".

        //trigger OnAction()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        if GcPassword <> 'TOUAREG' then begin
          Message(TgText900);
          exit;
        end;
        if GoFunction = GoFunction::Initialisieren then begin
          if Confirm(TgText602,false,GrSelfServiceLink.TableCaption) then begin
            GrSelfServiceLink.Reset;
            if GrSelfServiceLink.Find('-') then begin
              repeat
                GrSelfServiceLink.DeleteAll;
              until GrSelfServiceLink.Next = 0;
            end;
            Message(TgText600,GrSelfServiceLink.TableCaption);
          end;
        #15..23
            GvSelfServiceLink.ChangeCompany(GtDestCompany);
            GvSelfServiceLink.Reset;
            if GvSelfServiceLink.Find('-') then begin
              repeat
                GvSelfServiceLink.DeleteAll;
              until GvSelfServiceLink.Next = 0;
            end;
            GrSelfServiceLink.ChangeCompany(GtSourceCompany);
            GrSelfServiceLink.Reset;
        #33..40
            Message(TgText606,GrSelfServiceLink.TableCaption);
          end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8
              GrSelfServiceLink.DeleteAll;
        #12..26
              GvSelfServiceLink.DeleteAll;
        #30..43
        */
        //end;
        addafter("<Action1113500042>")
        {
            separator("<Action1113500001>")
            {
                Caption = '<Action1113500001>';
            }
            action("<Action123>")
            {
                ApplicationArea = All;
                Caption = 'Start Data Default';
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
                    if Confirm(TgText903, false) then begin
                        StartToolBox;
                    end;
                end;
            }
        }
        addafter("<Action222>")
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
    }


    //Unsupported feature: Property Modification (OptionString) on "GoTool(Variable 1000000047)".

    //var
    //>>>> ORIGINAL VALUE:
    //GoTool : " ","Tool EmplCalcAttachmentUpdate","Tool SetStatusHistory","Tool CreateDimension","Tool CreateEmployeeDimension","Tool E","Tool F","Tool G","Tool H","Tool I","Tool J";
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //GoTool : " ",EmplCalcAttachmentUpdate,SetStatusHistory,EmplFieldLineWorkflowSync,OrgFormToTableSync,OrgFormToDimensionSync,EmployeeToDimensionSyncSTD,EmployeeToDimensionSyncTM,DimensionToOrgFormSync,PermissionInit,PermissionFill,PermissionSync,CheckPasswordTemporary,PermissionReorg;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (Id) on "TgText903(Variable 1113500055)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgText903 : 1113500055;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgText903 : 1113500054;
    //Variable type has not been exported.


    //Unsupported feature: Property Modification (TextConstString) on "TgText903(Variable 1113500055)".

    //var
    //>>>> ORIGINAL VALUE:
    //TgText903 : DEU=Falsches Passwort - So nicht!;ENU=Wrong Password - No you do not!;
    //Variable type has not been exported.
    //>>>> MODIFIED VALUE:
    //TgText903 : DEU=Wollen Sie die Verarbeitung starten?;ENU=Do you want to start the processing?;
    //Variable type has not been exported.

    var
        GuStdServices: Codeunit "StandardServices/T";

    var
        GrUserLine: Record "User Line Vol.1/T";
        GrPermUserLine: Record "Permission User Line/T";
        GvPermUserLine: Record "Permission User Line/T";
        GrPermRole: Record "Permission Role/T";
        GvPermRole: Record "Permission Role/T";
        GrPermRoleLine: Record "Permission Role Line/T";
        GvPermRoleLine: Record "Permission Role Line/T";

    var
        GoPermissionType: Option "read/write",read,blocked;
        GbPermissionEnabled: Boolean;

    var
        GcPasswordTB: Code[20];


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        GuApplServices.TMUserAccessCheck('P5056838');

        if GrSetupTM.Get('1') then;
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

        if GrSetupTM.Get('1') then;

        if UpperCase(UserId) = 'TEMPRAS\PETER ORTMANN' then begin
          GcPassword := 'TOUAREG';
          GcPasswordTB := 'MUNGO';
        end;
        */
        //end;

        //Unsupported feature: Property Modification (Name) on "Calculate(PROCEDURE 3)".



        //Unsupported feature: Code Modification on "Calculate(PROCEDURE 3)".

        //procedure Calculate();
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        case GoTool of
          GoTool::"Tool EmplCalcAttachmentUpdate":
            begin
              GuToolServices."Tool EmplCalcAttachmentUpdate";
            end;
          GoTool::"Tool SetStatusHistory":
            begin
              GuToolServices."Tool SetStatusHistory";
            end;
          GoTool::"Tool CreateDimension":
            begin
              GuToolServices."Tool CreateDimension";
            end;
          GoTool::"Tool CreateEmployeeDimension":
            begin
              GuToolServices."Tool CreateEmployeeDimension";
            end;
          GoTool::"Tool E":
            begin
              GuToolServices."Tool CallSyncEmplFieldLineWorkflow";
            end;
          GoTool::"Tool F":
            begin
              GuToolServices."Tool F";
            end;
          GoTool::"Tool G":
            begin
              GuToolServices."Tool G";
            end;
          GoTool::"Tool H":
            begin
              GuToolServices."Tool H";
            end;
          GoTool::"Tool I":
            begin
              GuToolServices."Tool I";
            end;
          GoTool::"Tool J":
            begin
              GuToolServices."Tool J";
            end;
        end;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        case GoTool of
          GoTool::EmplCalcAttachmentUpdate:
            begin
              GuToolServices.EmplCalcAttachmentUpdate;
            end;
          GoTool::SetStatusHistory:
            begin
              GuToolServices.SetStatusHistory;
            end;
          GoTool::EmplFieldLineWorkflowSync:
            begin
              GuToolServices.EmplFieldLineWorkflowSync;
            end;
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
          GoTool::PermissionReorg:
            begin
              GuToolServices.PermissionReorg;
            end;
        end;
        */
        //end;
}

