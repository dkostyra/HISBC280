// ---------------------------------------------------------------
// HÖRMANN INFORMATIONSSYSTEME GmbH
// ---------------------------------------------------------------
// Date        Dev     Ticket      Description
// ---------------------------------------------------------------
// 2026-04-09  200181063  AnMa    neues Feld "On Hold (UserID)"
// 2026-07-23  200191274  AnMa    Erfassung von Rechnungen mit Skonto -> Feld eingefügt
pageextension 50055 HISPostedPurchaseInvoice extends "Posted Purchase Invoice"
{
    layout
    {
        addafter("Posting Date")
        {
            field("HISOrder Date"; Rec."Order Date")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("Document Date")
        {
            field("HISOPP Invoice Entrance Date"; Rec."OPP Invoice Entrance Date")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("Order No.")
        {
            field("HISOrder No. Calculated"; Rec."HISOrder No. Calculated") { ApplicationArea = All; }
        }
        addafter("Vendor Order No.")
        {
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter("Vendor Order No.")
        {
            field("HISCampaign No."; Rec."Campaign No.")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter(PurchInvLines)
        {
            group(HISWorkflow)
            {
                Caption = 'Workflow';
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
                field("HISaWF Amount"; Rec."HISaWF Amount") { ApplicationArea = All; }
                field("HISaWF Status Code"; Rec."HISaWF Status Code") { ApplicationArea = All; }
                field("HISaWF Status Name"; Rec."HISaWF Status Name") { ApplicationArea = All; }
                field("HISaWF Work Package Code"; Rec."HISaWF Work Package Code") { ApplicationArea = All; }
                field("HISaWF Part Project Leader"; Rec."HISaWF Part Project Leader") { ApplicationArea = All; }
            }
        }
        addafter("Payment Terms Code")
        {
            field("HISOPP Payment Bank Code"; Rec."OPP Payment Bank Code")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISOPP Mandate ID"; Rec."OPP Mandate ID")
            {
                ApplicationArea = All;
                Editable = false;
            }
            // Start HIS Ticket#200191274
            field(HISOnHoldUserID; Rec.HISOnHoldUserID)
            {
                ApplicationArea = All;
            }
            field(HISRemainingPmtDiscPossible; Rec.HISRemainingPmtDiscPossible)
            {
                ApplicationArea = All;
            }
            // Stop HIS Ticket#200191274
        }
        addafter("Creditor No.")
        {
            field("HISPrices Including VAT"; Rec."Prices Including VAT")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISVAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISPosting Description"; Rec."Posting Description")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISOrigin E-Mail Date"; Rec."HISOrigin E-Mail Date")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
            field("HISOrigin E-Mail Subject"; Rec."HISOrigin E-Mail Subject")
            {
                ApplicationArea = All;
                Importance = Additional;
            }
            field("HISTransaction Type"; Rec."Transaction Type")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISTransaction Specification"; Rec."Transaction Specification")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISTransport Method"; Rec."Transport Method")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("HISEntry Point"; Rec."Entry Point")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field(HISArea; Rec."Area")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
    actions
    {
        addlast("&Invoice")
        {
            action(HISNewAudit)
            {
                ApplicationArea = All;
                Caption = 'New Audit';
                Image = Answers;
                trigger OnAction()
                var

                    NewAuditMgt: Codeunit "HISNew Audit Management";
                begin
                    NewAuditMgt.CreateAuditFct(Enum::HISAuditType::Vendor, Rec."Buy-from Vendor No.", Enum::HISAuditDocumentType::"Posted Purch. Invoice", Rec."No.", '', Rec."Document Date", Rec."KVSPSAJob No.");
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
                    PurchInvLine: Record "Purch. Inv. Line";
                    EquipmentList: Page "HISEquipment List";
                begin
                    PurchInvLine.SetRange("Document No.", Rec."No.");
                    if PurchInvLine.FindSet() then
                        repeat
                            Equipment.SetRange("Posted Purchase Invoice No.", PurchInvLine."Document No.");
                            Equipment.SetRange("Posted Purch. Invoice Line No.", PurchInvLine."Line No.");
                            if Equipment.FindSet() then
                                repeat
                                    Equipment.Mark(true);
                                until Equipment.Next() = 0;
                        until PurchInvLine.Next() = 0;
                    Equipment.SetRange("Order Line No.");
                    Equipment.MarkedOnly(true);
                    EquipmentList.SetTableView(Equipment);
                    EquipmentList.RunModal();
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        VendorFilter: Codeunit HISVendorFilter;
    begin
        VendorFilter.SetVendorFilter(Rec);
    end;
}