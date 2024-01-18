pageextension 50029 HISpageextension50029 extends "Purchase Credit Memo"
{
    // #1..96
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ECMModule
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-13  stw     1594         Implemented ECM Back Again
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-07  stw     255          New Field: "Finish Entry"
    //                         284          Add Workflow SubPage + Code to Load.
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS006  2019-09-26  DAKO                 New Fields added:
    //                                              - 50010 aWF - Project No.
    //                                              - 50011 aWF - Responsibility Center
    // 002 HIS019  2019-11-05  DAKO    100046326    Workflow Notes Fact Box implemented
    // 003 HIS036  2019-12-06  DAKO    100047795    Workflow ToDo's corrected
    // 004 HIS060  2020-03-17  DAKO    100050268    New Field "aWF Amount"
    // 005 HIS187  2021-01-21  DAKO    200042493    All aWF Fields inserted.
    // 006 KVS008  2021-11-10  DAKO    (mfe 246)    Show FilePlan
    // 007 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    layout
    {


        //Unsupported feature: Code Modification on ""Buy-from Vendor No."(Control 22).OnValidate".

        //trigger "(Control 22)()
        //Parameters and return type have not been exported.
        //>>>> ORIGINAL CODE:
        //begin
        /*
        OnAfterValidateBuyFromVendorNo(Rec,xRec);
        CurrPage.Update;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        OnAfterValidateBuyFromVendorNo(Rec,xRec);
        CurrPage.Update;

        // START ECM001.stw
        if FilePlanActive then begin
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
          CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        // STOP ECM001.stw
        */
        //end;
        addafter(Status)
        {
            field("HISFinish Entry"; "Finish Entry")
            {
                Description = 'KVS New';
            }
            field(HISBarcode; Barcode)
            {
                Description = 'ECM';
            }
            field("HISArchived ECM"; "Archived ECM")
            {
                Description = 'ECM';
            }
        }
        addafter(PurchLines)
        {
            group(HISWorkflow)
            {
                Description = 'HIS New';
                field("HISaWF - Project No."; "aWF - Project No.")
                {
                    Description = 'HIS New';
                }
                field("HISaWF - Responsibility Center"; "aWF - Responsibility Center")
                {
                    Description = 'HIS New';
                }
                field("HISaWF Amount"; "aWF Amount")
                {
                    Description = 'HIS New';
                }
                field("HISaWF Status Code"; "aWF Status Code")
                {
                    Description = 'HIS New';
                }
                field("HISaWF Status Name"; "aWF Status Name")
                {
                    Description = 'HIS New';
                }
                field("HISaWF Work Package Code"; "aWF Work Package Code")
                {
                    Description = 'HIS New';
                }
                field("HISaWF Part Project Leader"; "aWF Part Project Leader")
                {
                    Description = 'HIS New';
                }
            }
        }
        addafter(Application)
        {
            part(TodoGrpExpandedViewSubf; "aWF - To-do Grp. X. View Subf")
            {
                Caption = 'Workflow Tasks';
                Description = 'KVS New';
                Enabled = ToDoGrpEnabled;
                SubPageView = WHERE ("Show Record" = CONST (true));
                Visible = ToDoGrpEnabled;
            }
            part(QueryPart; HitlistByPart)
            {
                Caption = 'DMS-Documents';
                Description = 'ECM';
                Visible = false;
            }
        }
        addafter(WorkflowStatus)
        {
            part(WorkflowNotes; "aWF Puchase Comments FactBox")
            {
                Caption = 'Workflow Notes';
            }
        }
        addafter(Control1905767507)
        {
            part(FilePlan; FilePlan)
            {
                Caption = 'File Plan';
                Description = 'ECM';
            }
        }
    }
    actions
    {
        addafter(Action9)
        {
            group(HISDMS)
            {
                Caption = 'DMS';
                action(HISCreateBarcode)
                {
                    Caption = 'Assign Invoice';
                    Image = ExecuteBatch;
                    Promoted = true;
                    PromotedCategory = New;
                    PromotedIsBig = true;
                    ShortCutKey = 'Ctrl+Y';

                    trigger OnAction()
                    var
                        ExtPurchaseHeaderLoc: Codeunit "Ext. Purchase Header";
                    begin
                        // START ECM001.stw
                        ExtPurchaseHeaderLoc.BarCodeArchive(Rec);
                        // STOP ECM001.stw
                    end;
                }
                action(HISRemoveBarcode)
                {
                    Caption = 'Remove barcode';
                    Image = Reuse;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ExtPurchaseHeaderLoc: Codeunit "Ext. Purchase Header";
                    begin
                        // START ECM001.stw
                        ExtPurchaseHeaderLoc.RemoveBarcode(Rec);
                        // STOP ECM001.stw
                    end;
                }
            }
        }
    }

    var
        _ECMLoc_: Boolean;
        ECMManagementLoc: Codeunit "ECM Management";
        _KVS_: Boolean;
        PurchasesPayablesSetupLoc: Record "Purchases & Payables Setup";

    var
        _ECM_: Boolean;
        [InDataSet]
        FilePlanActive: Boolean;
        [InDataSet]
        QueryActive: Boolean;
        _KVSV_: Boolean;
        [InDataSet]
        ToDoGrpEnabled: Boolean;
        LastEntryNoBuffer: Integer;


        //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

        //trigger OnAfterGetCurrRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SetControlAppearance;
        CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
        CurrPage.ApprovalFactBox.PAGE.UpdateApprovalEntriesFromSourceRecord(RecordId);
        ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RecordId);

        // START KFW023.stw
        SetRecordIDInFactBoxes;
        // STOP KFW023.stw
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..8

        //Start HIS019.dako
        CurrPage.WorkflowNotes.PAGE.Loadrec(Rec);
        CurrPage.WorkflowNotes.PAGE.Update(false);
        //Stop HIS019.dako
        */
        //end;


        //Unsupported feature: Code Modification on "OnAfterGetRecord".

        //trigger OnAfterGetRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        CalculateCurrentShippingOption;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        CalculateCurrentShippingOption;

        // START KVS001.stw
        LoadExpandedView;
        // STOP KVS001.stw

        // START ECM001.stw
        if FilePlanActive then
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
        if QueryActive then
          CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
        // STOP ECM001.stw
        */
        //end;


        //Unsupported feature: Code Insertion on "OnModifyRecord".

        //trigger OnModifyRecord(): Boolean
        //begin
        /*
        // START ECM001.stw
        if QueryActive then begin
          CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
          CurrPage.QueryPart.PAGE.QueryAction;
        end;
        // STOP ECM001.stw
        */
        //end;


        //Unsupported feature: Code Insertion on "OnNextRecord".

        //trigger OnNextRecord()
        //Parameters and return type have not been exported.
        //begin
        /*
        // START ECM001.stw
        Next(Steps);
        if FilePlanActive then begin
          CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,true,CurrPage.ObjectId);
          CurrPage.FilePlan.PAGE.ArchiveActionFileplan();
        end;
        if QueryActive then begin
          CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false),0,CurrPage.ObjectId);
          CurrPage.QueryPart.PAGE.QueryAction();
        end;
        exit(Steps);
        // STOP ECM001.stw
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "OnOpenPage".

        //trigger (Variable: _ECMLoc_)()
        //Parameters and return type have not been exported.
        //begin
        /*
        */
        //end;


        //Unsupported feature: Code Modification on "OnOpenPage".

        //trigger OnOpenPage()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SetDocNoVisible;
        IsOfficeAddin := OfficeMgt.IsAvailable;
        IsSaaS := PermissionManager.SoftwareAsAService;
        #4..18
        SetRange("Advance Document Type","Advance Document Type"::" ");
        FilterGroup(0);
        // stop AZ01.dg + az02.mz
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..21

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header",2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header",1);
        // STOP ECM001.stw

        // START KVS001.stw
        PurchasesPayablesSetupLoc.Get;
        ToDoGrpEnabled := PurchasesPayablesSetupLoc."Show Workflows Credit Memo";
        // STOP KVS001.stw

        // HIS.DAKO++
        SetVendorFilter;
        // HIS.DAKO--
        */
        //end;

    local procedure _KVSF_()
    begin
    end;

    local procedure LoadExpandedView()
    var
        aWFAssignedtoRecordIDRelLoc: Record "aWF - Assigned to RecordID Rel";
        RecRefLoc: RecordRef;
        TableIDLoc: Integer;
        EntryNoLoc: Integer;
    begin
        // START KVS001.stw
        if not ToDoGrpEnabled then begin
            exit;
        end;
        TableIDLoc := 0;
        EntryNoLoc := 0;
        RecRefLoc.GetTable(Rec);
        if aWFAssignedtoRecordIDRelLoc.Get(RecRefLoc.Number, RecRefLoc.RecordId) then begin
            TableIDLoc := aWFAssignedtoRecordIDRelLoc."Table ID";
            EntryNoLoc := aWFAssignedtoRecordIDRelLoc."Entry No.";
        end;
        RecRefLoc.Close;
        if (EntryNoLoc <> 0) or
            (LastEntryNoBuffer <> EntryNoLoc)
        then begin
            CurrPage.TodoGrpExpandedViewSubf.PAGE.LoadRec(
              EntryNoLoc,
              TableIDLoc,
              true, false);
            LastEntryNoBuffer := EntryNoLoc;
        end;
        CurrPage.TodoGrpExpandedViewSubf.PAGE.DummyOnTimer;
        // STOP KVS001.stw
    end;

    local procedure _HISFct_()
    begin
    end;

    local procedure SetVendorFilter()
    var
        rUserSetup: Record "User Setup";
        rPurchSetup: Record "Purchases & Payables Setup";
    begin
        rUserSetup.Get(UserId);
        if rUserSetup."All Vendors visible" then
            exit;
        rPurchSetup.Get;
        if rPurchSetup."Vendor Filter" <> '' then begin
            FilterGroup(2);
            SetFilter("Buy-from Vendor No.", rPurchSetup."Vendor Filter");
            FilterGroup(0);
        end;
    end;
}

