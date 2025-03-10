pageextension 50032 "HISPurch. Invoice Subform" extends "Purch. Invoice Subform"
{
    layout
    {
        modify("Unit Price (LCY)")
        {
            Editable = false;
        }
        modify("Indirect Cost %")
        {
            Editable = false;
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
        addafter("Net Weight")
        {
            field("HISInvoice Line Relationship"; Rec."HISInvoice Line Relationship")
            {
                ApplicationArea = All;
                AssistEdit = false;
                BlankZero = true;
                DrillDown = false;
                Lookup = true;
                LookupPageId = "HISPurchase Line Relationships";
            }
        }
        addafter("Deferral Code")
        {
            field("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addafter(ShortcutDimCode8)
        {
            field("HISGen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
            field("HISPurch. Account"; Rec."HISPurch. Account")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
        addbefore("KVSADVEntry No. Planning Entry")
        {
            field("HISAdvance Document Type"; Rec."KVSADVAdvance Document Type")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = false;
            }
        }
    }
    actions
    {
        addafter(DocAttach)
        {
            action(HISShowPurchOrder)
            {
                ApplicationArea = All;
                Caption = 'Show Purchase Order';
                Image = "Order";

                trigger OnAction()
                begin
                    HISManagement.OpenRelatedPurchOrder(0, Rec."Document No.", Rec."Line No.", Rec."Order No.", Rec."Order Line No.");
                end;
            }
            action("HISEquipment Card")
            {
                ApplicationArea = All;
                Caption = 'Equipment Card';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    rEq: Record HISEquipment;
                begin
                    rEq.InsertFromPurchOrder(Rec);
                end;
            }
            action("HISEquipment Group")
            {
                ApplicationArea = All;
                Caption = 'Equipment Group';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    pEqAss: Page "HISEquipment Assign";
                begin
                    pEqAss.LookupMode(true);
                    pEqAss.SetSourceDocument(1, Rec."Document No.");
                    pEqAss.RunModal();
                end;
            }
        }
        addafter("OPP FixedAssets")
        {
            group("HISDescription..")
            {
                Caption = 'Description..';
                action("HISKeep Description")
                {
                    ApplicationArea = All;
                    Caption = 'Keep Description';
                    Image = Description;

                    trigger OnAction()
                    var
                        SingleInstanceManagement: Codeunit HISSingleInstanceManagement;
                    begin
                        SingleInstanceManagement.SetDecision(Enum::HISDescriptionChoice::KeepDescription);
                    end;
                }
                action("HISOverwrite Description")
                {
                    ApplicationArea = All;
                    Caption = 'Overwrite Description';
                    Image = UpdateDescription;

                    trigger OnAction()
                    var
                        SingleInstanceManagement: Codeunit HISSingleInstanceManagement;
                    begin
                        SingleInstanceManagement.SetDecision(Enum::HISDescriptionChoice::OverwriteDescription);
                    end;
                }
            }
        }
        addlast("F&unctions")
        {
            // This function substitutes the modification on Field "KVSPSAPurch. Inv. Led. Entries" OnDrillDown (function KVSPSAShowPurchInvLederEntries)
            // where the update of Work Package and Qty. (Base) is done before
            // The function returns an error if update is not possible
            action(HISUpdateWorkPackageAndQtyFromPurchInvLedgerEntry)
            {
                ApplicationArea = All;
                Caption = 'Update Work Package and Qty. from Purch. Inv. Ledger Entry';
                Image = RefreshLines;

                trigger OnAction()
                begin
                    Rec.UpdateQtyBaseAndWorkPackageCodeFromPurchInvLedgerEntry();
                end;
            }
        }
    }

    var
        HISManagement: Codeunit "HIS Management";
}
