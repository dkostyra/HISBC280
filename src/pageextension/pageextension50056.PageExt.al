#pragma implicitwith disable
pageextension 50056 HISpageextension50056 extends "Posted Purch. Invoice Subform"
{
    // #1..56
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 002 HIS094  2020-07-01  DAKO    100056590    New Fields "VAT Bus. Posting Group", "VAT Prod. Posting Group", Location Code, Inv. Discount Amount, Order No.
    layout
    {
        addafter("Allow Invoice Disc.")
        {
            field("HISLocation Code"; Rec."Location Code")
            {
                Description = 'HIS New';
            }

            field("HISInv. Discount Amount"; Rec."Inv. Discount Amount")
            {
                Description = 'HIS New';
            }
            field("HISOrder No."; Rec."Order No.")
            {
                Description = 'HIS New';
            }
        }
        addafter("ShortcutDimCode[8]")
        {
            field("HISVAT Bus. Posting Group"; Rec."VAT Bus. Posting Group")
            {
                Description = 'HIS NEw';
            }
            field("HISVAT Prod. Posting Group"; Rec."VAT Prod. Posting Group")
            {
                Description = 'HIS New';
            }
        }
    }
    actions
    {
        addafter(DocAttach)
        {
            action(HIS_ShowPurchOrder)
            {
                Caption = 'Show Purchase Order';
                Description = 'HIS New';
                Image = "Order";

                trigger OnAction()
                var
                    HISMgt: Codeunit "HIS Management";
                begin
                    //dako++
                    HISMgt.OpenRelatedPurchOrder(1, Rec."Document No.", Rec."Line No.", Rec."Order No.", Rec."Order Line No.");
                    //dako--
                end;
            }
            action("HIS_Equipment Card")
            {
                Caption = 'Equipment Card';
                Description = 'HIS New';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    rEq: Record HISEquipment;
                    fEq: Page "HISEquipment Card";
                    txtConfEqNew: Label 'Do you want to create a new Equipment Card for %1 %2?';
                    i: Integer;
                begin
                    // HIS215.DAKO++
                    rEq.InsertFromPurchInv(Rec);
                    // HIS215.DAKO--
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
                    pEqAss.SetSourceDocument(2, Rec."Document No.");
                    pEqAss.RunModal;
                    // HIS410.DAKO--
                end;
            }
        }
    }
}

#pragma implicitwith restore

