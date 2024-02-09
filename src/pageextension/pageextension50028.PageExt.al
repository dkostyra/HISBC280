#pragma implicitwith disable
pageextension 50028 HISpageextension50028 extends "Purchase Invoice"
{
    // #1..110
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
    // 001 2021-12-07  stw     239          New Field: HISFinishEntry
    //                         284          Add Workflow SubPage + Code to Load.
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS006  2019-09-26  DAKO                 New Fields added:
    //                                               - 50010 aWF - Project No.
    //                                               - 50011 aWF - Responsibility Center
    // 002 HIS019  2019-11-05  DAKO    100046326    Workflow Notes Fact Box implemented
    // 003 HIS060  2020-03-17  DAKO    100050268    New Field aWF Amount
    // 004 HIS087  2020-05-27  DAKO    100054960    New Field "Remaining Pmt. Disc. possible"
    // 005 HIS145  2020-10-28  DAKO    100054357    New Group "Workflow" with aWF Fields
    // 006 HIS146  2020-10-29  DAKO    HIS146       New Field "HISCustomer Reference"
    // 007 HIS140  2020-11-27  DAKO    HIS140       New Action "New Audit"
    // 008 HIS166  2021-01-07  DAKO    HIS166       New field "Audit Mandatory"
    // 009 HIS174  2021-01-22  DAKO    200043145    New Field "Gen. Bus. Posting Group"
    // 010 HIS166  2021-01-07  DAKO    HIS166       New field "Audit Mandatory"
    // 011 HIS174  2021-01-22  DAKO    200043145    New Field "Gen. Bus. Posting Group"
    // 012 HIS375  2022-01-12  DAKO    HIS375       New page Actions HISFinishEntry, "Edit"
    // 013 HIS390  2022-02-09  DAKO    200066614    New PageAction "Equipment"
    // 014 HIS     2022-08-31  DAKO    HIS          Some Fact Boxes visible = FALSE
    // 015 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    // 016 HIS     2023-10-18  DAKO    HIS          New Field "Post ClosingInvoice"
    layout
    {
        //Unsupported feature: Code Modification on ""Buy-from Vendor No."(Control 64).OnValidate".

        //trigger "(Control 64)()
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
        addafter("Assigned User ID")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter(Status)
        {
            field(HISControl50016; Rec.HISFinishEntry)
            {
                ApplicationArea = All;
                Description = 'KVS New';
                Enabled = bFinishEntry;
                Visible = bFinishEntry;
            }
            field("HISPost ClosingInvoice"; Rec."KVSADVPost ClosingInvoice")
            {
                ApplicationArea = All;
            }
            field(HISBarcode; Rec.HISBarcode)
            {
                ApplicationArea = All;
                Description = 'ECM';
            }
            field("HISArchived ECM"; Rec."HISArchived ECM")
            {
                ApplicationArea = All;
                Description = 'ECM';
            }
        }
        addafter("Job Queue Status")
        {
            field("HISCalc. Order No."; Rec."HISCalc. Order No.")
            {
                ApplicationArea = All;
            }
        }
        addafter(PurchLines)
        {
            group(HISWorkflow)
            {
                Description = 'HIS New';
                field("HISaWF - Project No."; Rec."HISaWF - Project No.")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISaWF Amount"; Rec."HISaWF Amount")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISaWF Status Code"; Rec."HISaWF Status Code")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISaWF Status Name"; Rec."HISaWF Status Name")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                }
                field("HISAudit mandatory"; Rec."HISAudit mandatory")
                {
                    ApplicationArea = All;
                    Description = 'HIS New';
                    Importance = Additional;
                }
            }
        }
        addafter("Prices Including VAT")
        {
            field("HISGen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Pmt. Discount Date")
        {
            field("HISRemaining Pmt. Disc. Possible"; Rec.HISRemainingPmtDiscPossible)
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("Foreign Trade")
        {
            part(TodoGrpExpandedViewSubf; "aWF - To-do Grp. X. View Subf")
            {
                ApplicationArea = All;
                Caption = 'Workflow Tasks';
                Enabled = ToDoGrpEnabled;
                SubPageView = where("Show Record" = const(true));
                Visible = ToDoGrpEnabled;
            }
            // part(QueryPart; HISHitlistByPart)
            // {
            //     Caption = 'DMS-Documents';
            //     Visible = false;
            // }
        }
        addafter(WorkflowStatus)
        {
            part(WorkflowNotes; "aWF Puchase Comments FactBox")
            {
                ApplicationArea = All;
                Caption = 'Workflow Notes';
                Visible = false;
            }
        }
        // ToDo : ECM File Plan Integration, HitListByPart
        // addafter(Control1905767507)
        // {
        //     part(FilePlan; HISFilePlan)
        //     {
        //         Caption = 'File Plan';
        //         Description = 'ECM';
        //         Visible = true;
        //     }
        // }
    }
    actions
    {
        modify(Approval)
        {
            Description = 'HIS: Visible False';
            Visible = false;
        }
        modify("Request Approval")
        {
            Visible = false;
        }
        addafter("Co&mments")
        {
            action("HISaWF Comments")
            {
                ApplicationArea = All;
                Caption = 'aWF Comments';
                Image = Comment;

                trigger OnAction()
                var
                    aWFPuchaseCommentsFactBoxLoc: Page "aWF Puchase Comments FactBox";
                begin
                    aWFPuchaseCommentsFactBoxLoc.SetPurchHeader(Rec);
                    aWFPuchaseCommentsFactBoxLoc.RunModal();
                end;
            }
        }
        addafter(Release)
        {
            group(HISEditGroup)
            {
                Caption = 'Edit';
                Enabled = bFinishEntry;
                Visible = bFinishEntry;
                separator(Action50027) { }
                action("HISFinish Entry")
                {
                    ApplicationArea = All;
                    Caption = 'Finish Entry';
                    Enabled = bFinishEntry;
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = New;
                    Visible = bFinishEntry;

                    trigger OnAction()
                    begin
                        // HIS.DAKO++
                        if bFinishEntry then begin
                            Rec.Validate(HISFinishEntry, true);
                            Rec.Modify();
                        end;
                        // HIS.DAKO--
                    end;
                }
                action("HISEdit Document")
                {
                    ApplicationArea = All;
                    Caption = 'Edit Document';
                    Enabled = bFinishEntry;
                    Image = EditLines;
                    Promoted = true;
                    Visible = bFinishEntry;

                    trigger OnAction()
                    begin
                        // HIS.DAKO++
                        if bFinishEntry then begin
                            Rec.TestField(Status, Rec.Status::Open);
                            if not CurrPage.Editable then
                                Error(HIS_EditModeFirstErr);
                            Rec.Validate(HISFinishEntry, false);
                        end;
                        // HIS.DAKO--
                    end;
                }
                separator(Action50024) { }
            }
            group(HISDMS)
            {
                Caption = 'DMS';
                // ToDo : ECM Barcode
                // action(HISCreateBarcode)
                // {
                //     ApplicationArea = All;
                //     Caption = 'Assign Invoice';
                //     Image = ExecuteBatch;
                //     Promoted = true;
                //     PromotedCategory = New;
                //     PromotedIsBig = true;
                //     ShortcutKey = 'Ctrl+Y';

                //     trigger OnAction()
                //     var
                //         ExtPurchaseHeaderLoc: Codeunit "HISExt. Purchase Header";
                //     begin
                //         // START ECM001.stw
                //         ExtPurchaseHeaderLoc.BarCodeArchive(Rec);
                //         // STOP ECM001.stw
                //     end;
                // }
                action(HISRemoveBarcode)
                {
                    ApplicationArea = All;
                    Caption = 'Remove barcode';
                    Image = Reuse;
                    Promoted = true;
                    PromotedCategory = Process;

                    trigger OnAction()
                    var
                        ExtPurchaseHeaderLoc: Codeunit "HISExt. Purchase Header";
                    begin
                        // START ECM001.stw
                        ExtPurchaseHeaderLoc.RemoveBarcode(Rec);
                        // STOP ECM001.stw
                    end;
                }
            }
        }
        addafter(Release)
        {
            action("HISNew Audit")
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Description = 'HIS New';
                Image = Answers;

                trigger OnAction()
                var
                    AuditMgt: Codeunit "HISNew Audit Management";
                begin
                    // HIS140.DAKO++
                    //HisMgt.CreateAudit(1 {Vendor},"Buy-from Vendor No.",2 {Purchase Invoice},"No.");
                    if Rec."HISaWF - Project No." = '' then
                        Rec."HISaWF - Project No." := Rec."KVSPSAJob No.";
                    AuditMgt.CreateAudit(1, Rec."Buy-from Vendor No.", 2, Rec."No.", '', Rec."Document Date", Rec."HISaWF - Project No.")
                    // HIS140.DAKO--
                end;
            }
            action(HISEquipment)
            {
                ApplicationArea = All;
                Caption = 'Equipment';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    irPurchLineRel: Record "CDC Purchase Line Relationship";
                    irEq: Record HISEquipment;
                    ifEq: Page "HISEquipment List";
                begin
                    irPurchLineRel.SetRange("Document Type", irPurchLineRel."Document Type"::Invoice);
                    irPurchLineRel.SetRange("Document No.", Rec."No.");
                    irPurchLineRel.SetRange("Related Document Type", irPurchLineRel."Related Document Type"::Order);
                    if irPurchLineRel.FindSet() then
                        repeat
                            irEq.SetRange("Order No.", irPurchLineRel."Related Document No.");
                            irEq.SetRange("Order Line No.", irPurchLineRel."Related Line No.");
                            if irEq.FindSet() then
                                repeat
                                    irEq.Mark(true);
                                until irEq.Next() = 0;
                        until irPurchLineRel.Next() = 0;
                    irEq.SetRange("Order Line No.");
                    irEq.MarkedOnly(true);
                    ifEq.SetTableView(irEq);
                    ifEq.RunModal();
                end;
            }
        }
    }

    var

        bFinishEntry: Boolean;
        ToDoGrpEnabled: Boolean;
        LastEntryNoBuffer: Integer;
        HIS_EditModeFirstErr: Label 'Please switch to Edit Mode first';

    //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

    //trigger OnAfterGetCurrRecord()
    //>>>> ORIGINAL CODE:
    //begin
    /*
    CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
    CurrPage.ApprovalFactBox.PAGE.UpdateApprovalEntriesFromSourceRecord(RecordId);
    ShowWorkflowStatus := CurrPage.WorkflowStatus.PAGE.SetFilterOnWorkflowRecord(RecordId);
    SetControlAppearance;

    // START KFW028.stw
    SetRecordIDInFactBoxes;
    // STOP KFW028.stw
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
    CalculateCurrentShippingAndPayToOption;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    CalculateCurrentShippingAndPayToOption;
    // START ECM001.stw
    if FilePlanActive then
      CurrPage.FilePlan.PAGE.InitECMBridge(TableName,GetPosition(false),0,0,false,CurrPage.ObjectId);
    if QueryActive then
      CurrPage.QueryPart.PAGE.InitECMBridge(TableName,GetPosition(false), 0,CurrPage.ObjectId);
    // STOP ECM001.stw

    // START KVS001.stw
    LoadExpandedView;
    // STOP KVS001.stw
    */
    //end;

    //Unsupported feature: Code Insertion (VariableCollection) on "OnInit".

    //trigger (Variable: ApplicationAreaMgmtFacade)()
    //Parameters and return type have not been exported.
    //begin
    /*
    */
    //end;

    //Unsupported feature: Code Modification on "OnInit".

    //trigger OnInit()
    //Parameters and return type have not been exported.
    //>>>> ORIGINAL CODE:
    //begin
    /*
    JobQueuesUsed := PurchasesPayablesSetup.JobQueueActive;
    SetExtDocNoMandatoryCondition;
    ShowShippingOptionsWithLocation := ApplicationAreaMgmtFacade.IsLocationEnabled or ApplicationAreaMgmtFacade.IsAllDisabled;
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..3
    // HIS375.DAKO++
    PurchasesPayablesSetup.Get();
    bFinishEntry := PurchasesPayablesSetup."Use Finish Entry";
    // HIS375.DAKO--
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
    CreateIncomingDocFromEmailAttachment := OfficeMgt.OCRAvailable;
    #4..21
    SetRange("Advance Document Type","Advance Document Type"::" ");
    FilterGroup(0);
    // stop AZ01.dg + az02.mz
    */
    //end;
    //>>>> MODIFIED CODE:
    //begin
    /*
    #1..24

    // START ECM001.stw
    FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header",2);
    QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header",1);
    // STOP ECM001.stw

    // START KVS001.stw
    PurchasesPayablesSetupLoc.Get;
    ToDoGrpEnabled := PurchasesPayablesSetupLoc."Show Workflows Invoice";
    // STOP KVS001.stw

    // HIS.DAKO++
    SetVendorFilter;
    // HIS.DAKO--
    */
    //end;

    //Unsupported feature: Variable Insertion (Variable: ApplicationAreaMgmtFacade) (VariableCollection) on "Post(PROCEDURE 4)".

    //Unsupported feature: Variable Insertion (Variable: OfficeMgt) (VariableCollection) on "SetControlAppearance(PROCEDURE 5)".

    local procedure _KVSF_()
    begin
    end;

    local procedure LoadExpandedView()
    var
        aWFAssignedtoRecordIDRelLoc: Record "aWF - Assigned to RecordID Rel";
        RecRefLoc: RecordRef;
        EntryNoLoc: Integer;
        TableIDLoc: Integer;
    begin
        // START KVS001.stw
        if not ToDoGrpEnabled then
            exit;

        TableIDLoc := 0;
        EntryNoLoc := 0;
        RecRefLoc.GetTable(Rec);
        if aWFAssignedtoRecordIDRelLoc.Get(RecRefLoc.Number, RecRefLoc.RecordId) then begin
            TableIDLoc := aWFAssignedtoRecordIDRelLoc."Table ID";
            EntryNoLoc := aWFAssignedtoRecordIDRelLoc."Entry No.";
        end;
        RecRefLoc.Close();
        if (EntryNoLoc <> 0) or
            (LastEntryNoBuffer <> EntryNoLoc)
        then begin
            CurrPage.TodoGrpExpandedViewSubf.Page.LoadRec(
              EntryNoLoc,
              TableIDLoc,
              true, false);
            LastEntryNoBuffer := EntryNoLoc;
        end;
        CurrPage.TodoGrpExpandedViewSubf.Page.DummyOnTimer();
        // STOP KVS001.stw
    end;

    local procedure _HISFct_()
    begin
    end;

    local procedure SetVendorFilter()
    var
        rPurchSetup: Record "Purchases & Payables Setup";
        rUserSetup: Record "User Setup";
    begin
        rUserSetup.Get(UserId);
        if rUserSetup."HISAll Vendors visible" then
            exit;
        rPurchSetup.Get();
        if rPurchSetup."HISVendor Filter" <> '' then begin
            Rec.FilterGroup(2);
            Rec.SetFilter("Buy-from Vendor No.", rPurchSetup."HISVendor Filter");
            Rec.FilterGroup(0);
        end;
    end;

    //Unsupported feature: Property Modification (Name) on "OnAfterCalculateCurrentShippingAndPayToOption(PROCEDURE 9).ShipToOptions(Parameter 1001)".

    //Unsupported feature: Property Modification (Name) on "OnAfterCalculateCurrentShippingAndPayToOption(PROCEDURE 9).PayToOptions(Parameter 1000)".
}

#pragma implicitwith restore
