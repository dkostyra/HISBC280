#pragma implicitwith disable
pageextension 50032 HISpageextension50032 extends "Purch. Invoice Subform"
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
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
            }
        }
        addafter("Net Weight")
        {
            field("HISInvoice Line Relationship"; Rec."HISInvoice Line Relationship")
            {
                AssistEdit = false;
                BlankZero = true;
                Description = 'HIS New';
                DrillDown = false;
                Lookup = true;
                LookupPageID = "HISPurchase Line Relationships";
            }
        }
        addafter("Deferral Code")
        {
            field("HISGuarantee Statement No."; Rec."HISGuarantee Statement No.")
            {
                Description = 'HIS New';
                Visible = false;
            }
            field("HISGuarantee Statement Status"; Rec."HISGuarantee Statement Status")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
        addafter(ShortcutDimCode8)
        {
            field("HISGen. Prod. Posting Group"; Rec."Gen. Prod. Posting Group")
            {
                Description = 'HIS New';
                Editable = false;
                Visible = false;
            }
            field("HISPurch. Account"; Rec."HISPurch. Account")
            {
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
                Caption = 'Equipment Card';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    rEq: Record HISEquipment;
                    txtConfEqNew: Label 'Do you want to create a new Equipment Card for %1 %2?';
                begin
                    // HIS390.DAKO++
                    rEq.InsertFromPurchOrder(Rec);
                    // HIS390.DAKO--
                end;
            }
            action("HISEquipment Group")
            {
                Caption = 'Equipment Group';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    pEqAss: Page "HISEquipment Assign";
                begin
                    // HIS410.DAKO++
                    pEqAss.LookupMode(true);
                    pEqAss.SetSourceDocument(1, Rec."Document No.");
                    pEqAss.RunModal;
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
    }

    var
        _HISV_: Boolean;
        HISManagement: Codeunit "HIS Management";
        PurchSI: Codeunit "HISPurchase Order SI";
        goDescrDecision: Option " ","Keep Description","Overwrite Description";
}

#pragma implicitwith restore

