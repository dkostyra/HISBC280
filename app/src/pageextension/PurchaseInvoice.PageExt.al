// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-04-09  200181063  AnMa    neues Feld "On Hold (UserID)"
pageextension 50028 "HISPurchase Invoice" extends "Purchase Invoice"
{
    layout
    {
        modify(Control27)
        {
            Enabled = false;
        }
        addafter("Assigned User ID")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference") { ApplicationArea = All; }
        }
        addafter(Status)
        {
            field(HISFinishEntry; Rec.HISFinishEntry)
            {
                ApplicationArea = All;
                Enabled = GlobalUseFinishEntry;
                Visible = GlobalUseFinishEntry;
            }
        }
        // Start HIS Ticket#200181063
        addafter("On Hold")
        {
            field(HISOnHoldUserID; Rec.HISOnHoldUserID)
            {
                ApplicationArea = All;
            }
        }
        // Stop HIS Ticket#200181063
        addafter("Job Queue Status")
        {
            field("HISCalc. Order No."; Rec."HISCalc. Order No.") { ApplicationArea = All; }
        }
        addafter("Payment Terms Code")
        {
            field(HISOPPPaymentBankCode; Rec."OPP Payment Bank Code") { ApplicationArea = All; }
        }
        addafter("Pmt. Discount Date")
        {
            field(HISRemainingPmtDiscPossible; Rec.HISRemainingPmtDiscPossible) { ApplicationArea = All; }
        }
        addafter(PurchLines)
        {
            group(HISWorkflow)
            {
                Caption = 'Workflow';
                field("HISaWF - Project No."; Rec."HISaWF - Project No.") { ApplicationArea = All; Editable = false; }
                field("HISaWF - Responsibility Center"; Rec."HISaWF - Responsibility Center") { ApplicationArea = All; Editable = false; }
                field("HISaWF Amount"; Rec."HISaWF Amount") { ApplicationArea = All; Editable = false; }
                field("HISaWF Status Code"; Rec."HISaWF Status Code") { ApplicationArea = All; Editable = false; }
                field("HISaWF Status Name"; Rec."HISaWF Status Name") { ApplicationArea = All; Editable = false; }
                field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code") { ApplicationArea = All; Editable = false; }
                field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader") { ApplicationArea = All; Editable = false; }
                field(HISaWFRejectStatus; Rec.HISaWFRejectStatus) { ApplicationArea = All; Editable = true; }
                field("HISAudit mandatory"; Rec."HISAudit mandatory")
                {
                    ApplicationArea = All;
                    Importance = Additional;
                }
            }
        }
        addbefore("VAT Bus. Posting Group")
        {
            field("HISGen. Bus. Posting Group"; Rec."Gen. Bus. Posting Group") { ApplicationArea = All; }
        }
        addafter("Pmt. Discount Date")
        {
            field("HISRemainingPmt Disc. Possible"; Rec.HISRemainingPmtDiscPossible) { ApplicationArea = All; }
        }
        addafter("Foreign Trade")
        {
            part(HISTodoGrpExpandedViewSubf; "aWF - To-do Grp. X. View Subf")
            {
                ApplicationArea = All;
                Caption = 'Workflow Tasks';
                Enabled = GlobalToDoGrpEnabled;
                SubPageView = where("Show Record" = const(true));
                Visible = GlobalToDoGrpEnabled;
            }
        }
        addafter(WorkflowStatus)
        {
            part(HISWorkflowNotes; HISaWFPuchaseCommentsFactBox)
            {
                ApplicationArea = All;
                Caption = 'Workflow Notes';
                Visible = false;
            }
        }
        addafter("Buy-from Contact")
        {
            field("HISOrigin E-Mail Date"; Rec."HISOrigin E-Mail Date") { ApplicationArea = All; }

            field(HISOppInvoiceENtranceDate; Rec."OPP Invoice Entrance Date") { ApplicationArea = All; }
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
        addafter("Co&mments")
        {
            action(HISaWFComments)
            {
                ApplicationArea = All;
                Caption = 'aWF Comments';
                Image = Comment;

                trigger OnAction()
                var
                    AWFPuchaseCommentsFactBox: Page HISaWFPuchaseCommentsFactBox;
                begin
                    AWFPuchaseCommentsFactBox.SetPurchHeader(Rec);
                    AWFPuchaseCommentsFactBox.RunModal();
                end;
            }
        }
        addafter(Release)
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
                                Rec.Modify();
                                CurrPage.Update(false);
                            end;
                        end;
                    end;
                }
            }
        }
        addafter(Release)
        {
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
                    AuditMgt.CreateAuditFct(Enum::HISAuditType::Vendor, Rec."Buy-from Vendor No.", Enum::HISAuditDocumentType::"Purchase Invoice", Rec."No.", '', Rec."Document Date", Rec."HISaWF - Project No.")
                end;
            }
            action(HISEquipment)
            {
                ApplicationArea = All;
                Caption = 'Equipment';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    CDCPurchaseLineRelationship: Record "CDC Purchase Line Relationship";
                    Equipment: Record HISEquipment;
                    EquipmentList: Page "HISEquipment List";
                begin
                    CDCPurchaseLineRelationship.SetRange("Document Type", CDCPurchaseLineRelationship."Document Type"::Invoice);
                    CDCPurchaseLineRelationship.SetRange("Document No.", Rec."No.");
                    CDCPurchaseLineRelationship.SetRange("Related Document Type", CDCPurchaseLineRelationship."Related Document Type"::Order);
                    if CDCPurchaseLineRelationship.FindSet() then
                        repeat
                            Equipment.SetCurrentKey("Order No.", "Order Line No.");
                            Equipment.SetRange("Order No.", CDCPurchaseLineRelationship."Related Document No.");
                            Equipment.SetRange("Order Line No.", CDCPurchaseLineRelationship."Related Line No.");
                            if Equipment.FindSet() then
                                repeat
                                    Equipment.Mark(true);
                                until Equipment.Next() = 0;
                        until CDCPurchaseLineRelationship.Next() = 0;
                    Equipment.SetRange("Order No.");
                    Equipment.SetRange("Order Line No.");
                    Equipment.SetCurrentKey("Equipment No.");
                    Equipment.MarkedOnly(true);
                    EquipmentList.SetTableView(Equipment);
                    EquipmentList.RunModal();
                end;
            }
        }
        addlast(Category_New)
        {
            actionref(HISFinishEntry_Promoted; HISFinishEntryAction) { }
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
        GlobalToDoGrpEnabled := PurchasesPayablesSetup."HISShow Workflows Invoice";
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
        GlobalToDoGrpEnabled, GlobalUseFinishEntry : Boolean;
        GlobalLastEntryNo: Integer;

    local procedure LoadExpandedView()
    var
        AWFAssignedtoRecordIDRel: Record "aWF - Assigned to RecordID Rel";
        PurchaseHeaderRecordRef: RecordRef;
        EntryNo, TableID : Integer;
    begin
        if not GlobalToDoGrpEnabled then
            exit;

        TableID := 0;
        EntryNo := 0;
        PurchaseHeaderRecordRef.GetTable(Rec);
        if AWFAssignedtoRecordIDRel.Get(PurchaseHeaderRecordRef.Number, PurchaseHeaderRecordRef.RecordId) then begin
            TableID := AWFAssignedtoRecordIDRel."Table ID";
            EntryNo := AWFAssignedtoRecordIDRel."Entry No.";
        end;
        PurchaseHeaderRecordRef.Close();
        if (EntryNo <> 0) or
            (GlobalLastEntryNo <> EntryNo)
        then begin
            CurrPage.HISTodoGrpExpandedViewSubf.Page.LoadRec(EntryNo, TableID, true, false);
            GlobalLastEntryNo := EntryNo;
        end;
        CurrPage.HISTodoGrpExpandedViewSubf.Page.DummyOnTimer();
    end;
}