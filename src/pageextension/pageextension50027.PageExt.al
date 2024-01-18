pageextension 50027 HISpageextension50027 extends "Purchase Order"
{
    // #1..120
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-07  stw     239          New Field: "Finish Entry"
    //                         284          Add Workflow SubPage + Code to Load.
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
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS012  2019-10-04  DAKO                 New Fields: "aWF - Project No.", "aWF - Responsibility Center"
    // 002 HIS019  2019-11-05  DAKO    100046326    Workflow Notes Fact Box implemented
    // 003 HIS060  2020-03-17  DAKO    100050268    New Field "aWF Amount"
    // 004 HIS087  2020-05-27  DAKO    100054960    New Field "Remaining Pmt. Disc. possible"
    // 005 HIS135  2020-10-13  DAKO    KT1298       New Field "Ship-to Customer No.", "Ship-to Customer Address Code", "Ship-to Vendor No.", "Ship-to Vendor Address Code"
    // 006 HIS145  2020-10-28  DAKO    100054357    New aWF Fields in new Group "Workflow"
    // 007 HIS146  2020-10-29  DAKO    HIS146       New Field "Customer Reference"
    // 008 HIS174  2021-01-22  DAKO    200043145    New Field "Gen. Bus. Posting Group"
    // 009 HIS238  2021-04-22  DAKO    200048840    New Field "Language Code"
    // 010 HIS317  2021-09-02  DAKO    200053195    New Page Action "Guarantee Statements"
    // 011 HIS375  2022-01-12  DAKO    HIS375       New page Actions "Finish Entry", "Edit", Action Group "Approval" Visible=FALSE
    // 012 HIS390  2022-02-10  DAKO    200066614    New Page Action "Equipment"
    // 013 HIS399  2022-02-23  DAKO   200067400     New Field "Receipt not later than"
    // 014 HIS     2022-10-20  DAKO                 New Fct. "SetVendorFilter"
    // 015 HIS     2022-11-11  DAKO                 New Field "Posting Description"
    // 016 HIS     2023-10-31  DAKO                 New Field "Vendor Quote No.", Caption of Field "Quote No." Changed from "Angebotsnr." to "Anfragenr."
    layout
    {
        modify(General)
        {
            Editable = bEntryNotFinished;
        }
        modify("Buy-from")
        {
            Editable = bEntryNotFinished;
        }
        modify(Control122)
        {
            Editable = bEntryNotFinished;
        }
        modify("Quote No.")
        {
            Caption = 'Quote No.';
        }
        modify("Invoice Details")
        {
            Editable = bEntryNotFinished;
        }
        modify("Shipping and Payment")
        {
            Editable = bEntryNotFinished;
        }
        modify("Foreign Trade")
        {
            Editable = bEntryNotFinished;
        }
        modify(Prepayment)
        {
            Editable = bEntryNotFinished;
        }


        //Unsupported feature: Code Modification on ""Buy-from Vendor No."(Control 4).OnValidate".

        //trigger "(Control 4)()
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

        //Unsupported feature: Property Deletion (Visible) on ""Posting Description"(Control 110)".


        //Unsupported feature: Property Deletion (Editable) on ""Ship-to Contact"(Control 50)".

        addafter("Quote No.")
        {
            field("HISVendor Quote No."; "Vendor Quote No.")
            {
                Importance = Additional;
            }
        }
        addafter(Status)
        {
            field(HISControl50020; "Finish Entry")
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
        addafter("Currency Code")
        {
            field("HISLanguage Code"; "Language Code")
            {
                Description = 'HIS NEw';
            }
        }
        addafter("Prices Including VAT")
        {
            field("HISGen. Bus. Posting Group"; "Gen. Bus. Posting Group")
            {
                Description = 'HIS New';
            }
        }
        addafter("Pmt. Discount Date")
        {
            field("HISRemaining Pmt. Disc. Possible"; "Remaining Pmt. Disc. Possible")
            {
                Description = 'HIS New';
            }
        }
        addafter("Creditor No.")
        {
            field("HISCustomer Reference"; "Customer Reference")
            {
                Description = 'HIS New';
            }
        }
        addafter("Promised Receipt Date")
        {
            field("HISReceipt not later than"; "Receipt not later than")
            {
            }
            group(HISWorkflow)
            {
                Caption = 'Workflow';
                Description = 'HIS New';
                Editable = bEntryNotFinished;
                field("HISaWF - Project No."; "aWF - Project No.")
                {
                    Description = 'HIS New';
                    Editable = false;
                }
                field("HISaWF - Responsibility Center"; "aWF - Responsibility Center")
                {
                    Description = 'HIS New';
                    Editable = false;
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
        addfirst(Control99)
        {
            group(HISControl50027)
            {
                ShowCaption = false;
                Visible = ShipToOptions = ShipToOptions::"Custom Address";
                field("HISShip-to Vendor No."; "Ship-to Vendor No.")
                {
                    Description = 'HIS New';
                }
                field("HISShip-to Vendor Address Code"; "Ship-to Vendor Address Code")
                {
                    Description = 'HIS New';
                }
            }
        }
        addafter("Ship-to Contact")
        {
            field("HISShip-to Customer No."; "Ship-to Customer No.")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISShip-to Customer Address Code"; "Ship-to Customer Address Code")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
        addafter(Prepayment)
        {
            part(TodoGrpExpandedViewSubf; "aWF - To-do Grp. X. View Subf")
            {
                Caption = 'Workflow Tasks';
                Description = 'KVS NEw';
                Enabled = Todogrpenabled;
                SubPageLink = "Show Record" = CONST (true);
                Visible = Todogrpenabled;
            }
            part(QueryPart; HitlistByPart)
            {
                Caption = 'DMS-Documents';
                Description = 'ECM';
                Visible = false;
            }
        }
        addafter(ComplianceStatus)
        {
            part(WorkflowNotes; "aWF Puchase Comments FactBox")
            {
                Caption = 'Workflow Notes';
                Description = 'HIS New';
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
        modify(Approval)
        {
            Visible = false;
        }
        modify("Request Approval")
        {
            Description = 'HIS: Set Visible FALSE';
            Visible = false;
        }
        addafter("Order C&onfirmations")
        {
            action("HISGuarantee Statements")
            {
                Caption = 'Guarantee Statements';
                Description = 'HIS New';
                RunObject = Page "Guarantee Statement List";
            }
        }
        addafter(Action13)
        {
            group(HISEditGroup)
            {
                Caption = 'edit';
                Enabled = bFinishEntry;
                Visible = bFinishEntry;
                separator(Action50031)
                {
                }
                action("HISFinish Entry")
                {
                    Caption = 'Finish Entry';
                    Enabled = bFinishEntry;
                    Image = Register;
                    Promoted = true;
                    PromotedCategory = New;
                    Visible = bFinishEntry;

                    trigger OnAction()
                    var
                        ReleasePurchDoc: Codeunit "Release Purchase Document";
                        _KFWLoc_: Boolean;
                        SanctionCheckOKLoc: Boolean;
                    begin
                        // HIS.DAKO++
                        if bFinishEntry then begin
                            Validate("Finish Entry", true);
                            Modify;
                        end;
                        // HIS.DAKO--
                    end;
                }
                action("HISEdit Document")
                {
                    Caption = 'Edit Document';
                    Enabled = bFinishEntry;
                    Image = EditLines;
                    Promoted = true;
                    Visible = bFinishEntry;

                    trigger OnAction()
                    begin
                        // HIS.DAKO++
                        if bFinishEntry then begin
                            TestField(Status, Status::Open);
                            if not CurrPage.Editable then
                                CurrPage.Editable(true);
                            //IF NOT CurrPage.EDITABLE THEN
                            //  ERROR(EditModeFirstErr);
                            Validate("Finish Entry", false);
                        end;
                        // HIS.DAKO--
                    end;
                }
                separator(Action50028)
                {
                }
            }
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
        addafter(MoveNegativeLines)
        {
            action("HISLine List")
            {
                Caption = 'Line List';
                Image = Line;

                trigger OnAction()
                var
                    pLineList: Page "Purch. Order Lines HLG";
                    rPurchLine: Record "Purchase Line";
                begin
                    rPurchLine.SetRange("Document No.", "No.");
                    pLineList.SetTableView(rPurchLine);
                    pLineList.RunModal;
                end;
            }
            action("HISNew Audit")
            {
                Caption = 'New Audit';
                Description = 'HIS New';
                Image = Answers;

                trigger OnAction()
                var
                    HisMgt: Codeunit "HIS Management";
                    AuditMgt: Codeunit "New Audit Management";
                begin
                    // HIS140.DAKO++
                    //HisMgt.CreateAudit(1 {Vendor},"Buy-from Vendor No.",2 {Purchase Invoice},"No.");
                    if "aWF - Project No." = '' then
                        "aWF - Project No." := "Job No.";
                    AuditMgt.CreateAudit(1, "Buy-from Vendor No.", 8, "No.", '', "Document Date", "aWF - Project No.")
                    // HIS140.DAKO--
                end;
            }
            action(HISEquipment)
            {
                Caption = 'Equipment';
                Image = MaintenanceRegistrations;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = "Report";

                trigger OnAction()
                var
                    irEq: Record Equipment;
                    ifEq: Page "Equipment List";
                    irPurchLine: Record "Purchase Line";
                begin
                    irPurchLine.SetRange("Document Type", "Document Type");
                    irPurchLine.SetRange("Document No.", "No.");
                    if irPurchLine.FindSet then
                        repeat
                            irEq.SetRange("Order No.", irPurchLine."Document No.");
                            irEq.SetRange("Order Line No.", irPurchLine."Line No.");
                            if irEq.FindSet then
                                repeat
                                    irEq.Mark(true);
                                until irEq.Next = 0;
                        until irPurchLine.Next = 0;
                    irEq.SetRange("Order Line No.");
                    irEq.MarkedOnly(true);
                    ifEq.SetTableView(irEq);
                    ifEq.RunModal;
                end;
            }
            action("HISEquipment Group")
            {
                Caption = 'Equipment Group';
                Ellipsis = true;
                Image = MaintenanceLedgerEntries;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                var
                    pEqAss: Page "Equipment Assign";
                begin
                    // HIS410.DAKO++
                    pEqAss.LookupMode(true);
                    //pEqAss.SetOrderNo("No.");
                    pEqAss.SetSourceDocument(0, "No.");

                    pEqAss.RunModal;
                    // HIS410.DAKO--
                end;
            }
        }
    }

    var
        rPurchPaySetup: Record "Purchases & Payables Setup";

    var
        _ECMLoc_: Integer;
        ECMManagementLoc: Codeunit "ECM Management";
        _KVSLoc_: Boolean;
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
        EditModeFirstErr: Label 'Please switch to Edit Mode first.';
        _HISGV_: Boolean;
        bFinishEntry: Boolean;
        bEntryNotFinished: Boolean;


        //Unsupported feature: Code Modification on "OnAfterGetCurrRecord".

        //trigger OnAfterGetCurrRecord()
        //>>>> ORIGINAL CODE:
        //begin
        /*
        SetControlAppearance;
        CurrPage.IncomingDocAttachFactBox.PAGE.LoadDataFromRecord(Rec);
        CurrPage.ApprovalFactBox.PAGE.UpdateApprovalEntriesFromSourceRecord(RecordId);
        #4..11
          CurrPage.ComplianceStatus.PAGE.SetRecordVariant(Rec);
        end;
        // stop zpe-002.mkl
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..14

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
        // HIS.DAKO++
        if ("Finish Entry") and (bFinishEntry) then
          bEntryNotFinished := false
        else
          bEntryNotFinished := true;
        // HIS.DAKO--
        */
        //end;


        //Unsupported feature: Code Insertion (VariableCollection) on "OnInit".

        //trigger (Variable: rPurchPaySetup)()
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
        JobQueueUsed := PurchasesPayablesSetup.JobQueueActive;
        SetExtDocNoMandatoryCondition;
        ShowShippingOptionsWithLocation := ApplicationAreaMgmtFacade.IsLocationEnabled or ApplicationAreaMgmtFacade.IsAllDisabled;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..3
        // HIS375.DAKO++
        rPurchPaySetup.Get();
        bFinishEntry := rPurchPaySetup."Use Finish Entry";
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
        // HIS.DAKO++
        //IF ("Finish Entry") AND (bFinishEntry) THEN
        //  TESTFIELD("Finish Entry",FALSE);
        // HIS.DAKO--
        */
        //end;


        //Unsupported feature: Code Modification on "OnNewRecord".

        //trigger OnNewRecord(BelowxRec: Boolean)
        //>>>> ORIGINAL CODE:
        //begin
        /*
        "Responsibility Center" := UserMgt.GetPurchasesFilter;

        if (not DocNoVisible) and ("No." = '') then
          SetBuyFromVendorFromFilter;

        CalculateCurrentShippingAndPayToOption;
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        // HIS.DAKO++
        bEntryNotFinished := true;
        // HIS.DAKO--

        #1..6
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
        IsSaaS := PermissionManager.SoftwareAsAService;

        #4..15
        // start zpe-002.mkl
        IsComplianceActive := ModuleMgtZPE.IsComplianceActive;
        // stop zpe-002.mkl
        */
        //end;
        //>>>> MODIFIED CODE:
        //begin
        /*
        #1..18

        // START ECM001.stw
        FilePlanActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header",2);
        QueryActive := ECMManagementLoc.ECMActive(DATABASE::"Purchase Header",1);
        // STOP ECM001.stw

        // START KVS001.stw
        PurchasesPayablesSetupLoc.Get;
        ToDoGrpEnabled := PurchasesPayablesSetupLoc."Show Workflows Order";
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
        TableIDLoc: Integer;
        EntryNoLoc: Integer;
    begin
        // START KVS001.stw
        if not ToDoGrpEnabled then begin
            exit;
        end;
        TableIDLoc := 0;
        EntryNoLoc := 0;
        if aWFAssignedtoRecordIDRelLoc.Get(DATABASE::"Purchase Header", RecordId) then begin
            TableIDLoc := aWFAssignedtoRecordIDRelLoc."Table ID";
            EntryNoLoc := aWFAssignedtoRecordIDRelLoc."Entry No.";
        end;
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

