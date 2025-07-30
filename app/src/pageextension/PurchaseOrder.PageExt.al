pageextension 50027 "HISPurchase Order" extends "Purchase Order"
{
    layout
    {
        modify("KVSPSAJob No.")
        {
            trigger OnAfterValidate()
            var
                Job: Record Job;
            begin
                if Rec."KVSPSAJob No." = '' then
                    exit;
                if Rec."KVSPSAJob No." <> xRec."KVSPSAJob No." then
                    if Job.Get(Rec."KVSPSAJob No.") then begin
                        Rec.Validate("Responsibility Center", Job."KVSPSAResponsibility Center");
                        Rec.Modify();
                    end;
            end;
        }
        modify(General)
        {
            Editable = not Rec.HISFinishEntry or not GlobalUseFinishEntry;
        }
        modify("Buy-from")
        {
            Editable = not Rec.HISFinishEntry or not GlobalUseFinishEntry;
        }
        modify(Control122)
        {
            Editable = not Rec.HISFinishEntry or not GlobalUseFinishEntry;
        }
        modify("Invoice Details")
        {
            Editable = not Rec.HISFinishEntry or not GlobalUseFinishEntry;
        }
        modify("Shipping and Payment")
        {
            Editable = not Rec.HISFinishEntry or not GlobalUseFinishEntry;
        }
        modify("Foreign Trade")
        {
            Editable = not Rec.HISFinishEntry or not GlobalUseFinishEntry;
        }
        modify(Prepayment)
        {
            Editable = not Rec.HISFinishEntry or not GlobalUseFinishEntry;
        }
        modify("Posting Description")
        {
            Visible = true;
        }
        modify("Ship-to Contact")

        {
            Editable = not Rec.HISFinishEntry or not GlobalUseFinishEntry or not (ShipToOptions <> ShipToOptions::"Custom Address");
        }
        addafter("Quote No.")
        {
            field("HISVendor Quote No."; Rec."HISVendor Quote No.")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
        }
        addafter(Status)
        {
            field(HISFinishEntry; Rec.HISFinishEntry)
            {
                ApplicationArea = All;
            }
        }
        modify("Language Code")
        {
            Visible = true;
        }
        addbefore("VAT Bus. Posting Group")
        {
            field("HISGen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group")
            {
                ApplicationArea = All;
            }
        }
        addafter("Payment Reference")
        {
            field("HISYour Reference"; Rec."Your Reference")
            {
                ApplicationArea = All;
            }
        }
        addafter("Pmt. Discount Date")
        {
            field("HISRemainingPmt Disc. Possible"; Rec.HISRemainingPmtDiscPossible)
            {
                ApplicationArea = All;
            }
        }
        addafter("Creditor No.")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
            }
        }
        addafter("Promised Receipt Date")
        {
            field("HISReceipt not later than"; Rec."HISReceipt not later than")
            {
                ApplicationArea = All;
            }
        }
        addafter(Prepayment)
        {
            group(HISWorkflow)
            {
                Caption = 'Workflow';
                Editable = not Rec.HISFinishEntry or not GlobalUseFinishEntry;
                field("HISaWF - Project No."; Rec."HISaWF - Project No.")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("HISaWF Amount"; Rec."HISaWF Amount")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Status Code"; Rec."HISaWF Status Code")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Status Name"; Rec."HISaWF Status Name")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code")
                {
                    ApplicationArea = All;
                }
                field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader")
                {
                    ApplicationArea = All;
                }
            }
        }
        addfirst(Control99)
        {
            group(HISShipToVendorCustomAddress)
            {
                ShowCaption = false;
                Visible = ShipToOptions = ShipToOptions::"Custom Address";
                field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.")
                {
                    ApplicationArea = All;
                }
                field("HISShip-to Vendor Address Code"; Rec."HISShip-to Vendor Address Code")
                {
                    ApplicationArea = All;
                }
            }
        }
        addafter("Ship-to Contact")
        {
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISShiptoCustomerAddressCode; Rec."HISShip-toCustomerAddress Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(Prepayment)
        {
            part(HISTodoGrpExpandedViewSubf; "aWF - To-do Grp. X. View Subf")
            {
                ApplicationArea = All;
                Caption = 'Workflow Tasks';
                Enabled = GlobalToDoGrpEnabled;
                SubPageLink = "Show Record" = const(true);
                Visible = GlobalToDoGrpEnabled;
            }
        }
        addafter(ApprovalFactBox)
        {
            part(HISWorkflowNotes; "aWF Puchase Comments FactBox")
            {
                ApplicationArea = All;
                Caption = 'Workflow Notes';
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
            Visible = false;
        }
        addlast(Documents)
        {
            action(HISGuaranteeStatements)
            {
                ApplicationArea = All;
                Caption = 'Guarantee Statements';
                Image = ContactReference;
                RunObject = page "HISGuarantee Statement List";
            }
        }
        //addafter(Reopen)

        addfirst("F&unctions")
        {
            group(HISEditGroup)
            {
                Caption = 'Edit';
                Enabled = GlobalUseFinishEntry;
                Visible = GlobalUseFinishEntry;
                action(HISFinishEntryAction)
                {
                    ApplicationArea = All;
                    Caption = 'Finish Entry';
                    Enabled = GlobalUseFinishEntry;
                    Image = Register;
                    Visible = GlobalUseFinishEntry;

                    trigger OnAction()
                    begin
                        if GlobalUseFinishEntry then begin
                            Rec.Validate(HISFinishEntry, true);
                            Rec.Modify();
                        end;
                    end;
                }
                action(HISEditDocument)
                {
                    ApplicationArea = All;
                    Caption = 'Edit Document';
                    Enabled = GlobalUseFinishEntry;
                    Image = EditLines;
                    Visible = GlobalUseFinishEntry;

                    trigger OnAction()
                    begin
                        if GlobalUseFinishEntry then begin
                            Rec.TestField(Status, Enum::"Purchase Document Status"::Open);
                            Rec.Validate(HISFinishEntry, false);
                            if not CurrPage.Editable then begin
                                Rec.Modify(true);
                                CurrPage.Update(false);
                            end;
                        end;
                    end;
                }
            }
        }
        addfirst(Category_Process)
        {
            actionref(HISFinishENtryPromoted; HISFinishEntryAction) { }
            actionref(HISEditDocumentPromoted; HISEditDocument) { }
        }
        addlast("F&unctions")
        {
            action(HISLineList)
            {
                ApplicationArea = All;
                Caption = 'Line List';
                Image = Line;

                trigger OnAction()
                var
                    PurchaseLine: Record "Purchase Line";
                    PurchOrderLinesHLG: Page HISPurchOrderLinesHLG;
                begin
                    PurchaseLine.SetRange("Document No.", Rec."No.");
                    PurchOrderLinesHLG.SetTableView(PurchaseLine);
                    PurchOrderLinesHLG.RunModal();
                end;
            }
            action(HISNewAudit)
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;

                trigger OnAction()
                var
                    AuditMgt: Codeunit "HISNew Audit Management";
                begin
                    if Rec."HISaWF - Project No." = '' then
                        Rec."HISaWF - Project No." := Rec."KVSPSAJob No.";
                    AuditMgt.CreateAuditFct(Enum::HISAuditType::Vendor, Rec."Buy-from Vendor No.", Enum::HISAuditDocumentType::"Purchase Order", Rec."No.", '', Rec."Document Date", Rec."HISaWF - Project No.")
                end;
            }
            action(HISEquipment)
            {
                ApplicationArea = All;
                Caption = 'Equipment';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    Equipment: Record HISEquipment;
                    PurchaseLine: Record "Purchase Line";
                    EquipmentList: Page "HISEquipment List";
                begin
                    PurchaseLine.SetRange("Document Type", Rec."Document Type");
                    PurchaseLine.SetRange("Document No.", Rec."No.");
                    if PurchaseLine.FindSet() then
                        repeat
                            Equipment.SetCurrentKey("Order No.", "Order Line No.");
                            Equipment.SetRange("Order No.", PurchaseLine."Document No.");
                            Equipment.SetRange("Order Line No.", PurchaseLine."Line No.");
                            if Equipment.FindSet() then
                                repeat
                                    Equipment.Mark(true);
                                until Equipment.Next() = 0;
                        until PurchaseLine.Next() = 0;
                    Equipment.SetRange("Order No.");
                    Equipment.SetRange("Order Line No.");
                    Equipment.SetCurrentKey("Equipment No.");
                    Equipment.MarkedOnly(true);
                    EquipmentList.SetTableView(Equipment);
                    EquipmentList.RunModal();
                end;
            }
            action(HISEquipmentGroup)
            {
                ApplicationArea = All;
                Caption = 'Equipment Group';
                Ellipsis = true;
                Image = MaintenanceLedgerEntries;

                trigger OnAction()
                var
                    EquipmentAssign: Page "HISEquipment Assign";
                begin
                    EquipmentAssign.LookupMode(true);
                    EquipmentAssign.SetSourceDocument(0, Rec."No.");

                    EquipmentAssign.RunModal();
                end;
            }
        }
        addlast(Category_New)
        {
            actionref(HISFinishEntryAction_Promoted; HISFinishEntryAction) { }
            actionref(HISEditDocument_Promoted; HISEditDocument) { }
        }
    }

    trigger OnOpenPage()
    var
        PurchasesPayablesSetup: Record "Purchases & Payables Setup";
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
        PurchasesPayablesSetup.Get();
        GlobalUseFinishEntry := PurchasesPayablesSetup."HISUse Finish Entry";
        GlobalToDoGrpEnabled := PurchasesPayablesSetup."HISShow Workflows Order";
    end;

    trigger OnAfterGetRecord()
    begin
        LoadExpandedView();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        CurrPage.HISWorkflowNotes.Page.Loadrec(Rec);
        CurrPage.HISWorkflowNotes.Page.Update(false);
    end;

    var
        GlobalToDoGrpEnabled: Boolean;
        GlobalUseFinishEntry: Boolean;
        GlobalLastEntryNo: Integer;

    local procedure LoadExpandedView()
    var
        AWFAssignedtoRecordIDRel: Record "aWF - Assigned to RecordID Rel";
        EntryNo, TableID : Integer;
    begin
        if not GlobalToDoGrpEnabled then
            exit;
        TableID := 0;
        EntryNo := 0;
        if AWFAssignedtoRecordIDRel.Get(Database::"Purchase Header", Rec.RecordId) then begin
            TableID := AWFAssignedtoRecordIDRel."Table ID";
            EntryNo := AWFAssignedtoRecordIDRel."Entry No.";
        end;
        if (EntryNo <> 0) or
            (GlobalLastEntryNo <> EntryNo)
        then begin
            CurrPage.HISTodoGrpExpandedViewSubf.Page.LoadRec(
              EntryNo,
              TableID,
              true, false);
            GlobalLastEntryNo := EntryNo;
        end;
        CurrPage.HISTodoGrpExpandedViewSubf.Page.DummyOnTimer();
    end;
}
