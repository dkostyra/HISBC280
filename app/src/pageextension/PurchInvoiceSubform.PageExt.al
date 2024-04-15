pageextension 50032 "HISPurch. Invoice Subform" extends "Purch. Invoice Subform"
{
    // #1..87
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS012  2019-10-04  DAKO                 Field "Invoice Line Relationship" added
    // 002 HIS042  2020-01-20  DAKO                 New Page Action "Open Order"
    // 005 HIS203  2021-02-08  DAKO    200045378    New Field "Gen. Prod. Posting Group"
    // 006 HIS226  2021-03-09  DAKO    HIS226       New Field "Purch. Account"
    // 007 HIS390  2022-02-07  DAKO    200066614    New Page Action "Equipment Card"
    // 008 HIS     2022-12-05  DAKO                 New Field "Description 2"
    //
    // ---------------------------------------------------------------
    // KUMAVISION AG
    // ---------------------------------------------------------------
    // No. Date        Dev  ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-10-06  stw  HOER99-1763  Add Advance Field (this subpage page is also used in CDC Document with image)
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
        addafter(ShortcutDimCode8)
        {
            //     field("HISAdvance Document Type"; "Advance Document Type")
            //     {
            //         Editable = false;
            //         Visible = false;
            //     }
            //     field("HISAdv. Source Type"; "Adv. Source Type")
            //     {
            //         Editable = false;
            //         Visible = false;
            //     }
            //     field("HISAdv. Source No."; "Adv. Source No.")
            //     {
            //         Editable = false;
            //         Visible = false;
            //     }
            field("HISEntry No. Planning Entry"; Rec."KVSADVEntry No. Planning Entry")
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
                    //dako++
                    HISManagement.OpenRelatedPurchOrder(0, Rec."Document No.", Rec."Line No.", Rec."Order No.", Rec."Order Line No.");
                    //dako--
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
                    // HIS390.DAKO++
                    rEq.InsertFromPurchOrder(Rec);
                    // HIS390.DAKO--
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
                    // HIS410.DAKO++
                    pEqAss.LookupMode(true);
                    pEqAss.SetSourceDocument(1, Rec."Document No.");
                    pEqAss.RunModal();
                    // HIS410.DAKO--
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

                    trigger OnAction()
                    begin
                        // HIS.DAKO++
                        PurchSI.SetDecision(goDescrDecision::"Keep Description");
                        // HIS.DAKO--
                    end;
                }
                action("HISOverwrite Description")
                {
                    ApplicationArea = All;
                    Caption = 'Overwrite Description';

                    trigger OnAction()
                    begin
                        // HIS.DAKO++
                        PurchSI.SetDecision(goDescrDecision::"Overwrite Description");
                        // HIS.DAKO--
                    end;
                }
            }
        }
        addlast("F&unctions")
        {
            // TODO: HIS This function substitutes the modification on Field "KVSPSAPurch. Inv. Led. Entries" OnDrillDown (function KVSPSAShowPurchInvLederEntries) 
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
        PurchSI: Codeunit "HISPurchase Order SI";
        goDescrDecision: Option " ","Keep Description","Overwrite Description";
}

