pageextension 50124 "HISFixed Asset List" extends "Fixed Asset List"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
        addafter(Acquired)
        {
            field("HISGlobal Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                ApplicationArea = All;
            }
            field("HISGlobal Dimension 2 Code"; Rec."Global Dimension 2 Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field(HISKVS_HGBBookValue; ExtFixedAsset.CalculateHGBBookValue(Rec))
            {
                ApplicationArea = All;
                Caption = 'HGB Booking Value';
            }
            field("HISSerial No."; Rec."Serial No.")
            {
                ApplicationArea = All;
            }
        }
    }
    actions
    {
        addafter(Statistics)
        {
            action("HISEquipment Card")
            {
                ApplicationArea = All;
                Caption = 'Equipment Card';
                Image = MaintenanceRegistrations;

                trigger OnAction()
                var
                    Equipment: Record HISEquipment;
                    EquipmentCard: Page "HISEquipment Card";
                    txtConfEqNew: Label 'Do you want to create a new Equipment Card for %1 %2?';
                begin
                    Equipment.SetRange(Type, Equipment.Type::Equipment);
                    Equipment.SetRange("No.", Rec."No.");
                    if not Equipment.FindFirst() then begin
                        if Confirm(txtConfEqNew, true, Equipment.Type::Equipment, Rec."No.") then
                            Equipment.InsertFromFixedAsset(Rec);
                    end else begin
                        EquipmentCard.SetTableView(Equipment);
                        EquipmentCard.RunModal();
                    end;
                end;
            }
        }
        addfirst(Category_Process)
        {
            actionref("HISEquipment Card_Promoted"; "HISEquipment Card")
            {
            }
        }
    }

    var
        ExtFixedAsset: Codeunit "HISExt. Fixed Asset";
}
