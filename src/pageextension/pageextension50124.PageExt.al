#pragma implicitwith disable
pageextension 50124 HISpageextension50124 extends "Fixed Asset List"
{
    // #1..21
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-02  stw     66           New Field added
    //                                      - Description 2
    //                                      - Global Dimension Code 1
    //                                      New Control added
    //                                      -  CalculateHGBBookValue
    //                                      New Field "Serial No."
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                Description = 'KVS New';
                ApplicationArea = All;
            }
        }
        addafter(Acquired)
        {
            field("HISGlobal Dimension 1 Code"; Rec."Global Dimension 1 Code")
            {
                Description = 'KVS NEw';
                ApplicationArea = All;
            }
            field("HISGlobal Dimension 2 Code"; Rec."Global Dimension 2 Code")
            {
                Description = 'KVS New';
                Visible = false;
                ApplicationArea = All;
            }
            field(HISKVS_HGBBookValue; ExtFixedAsset.CalculateHGBBookValue(Rec))
            {
                Caption = 'HGB Booking Value';
                Description = 'KVS New';
                ApplicationArea = All;
            }
            field("HISSerial No."; Rec."Serial No.")
            {
                Description = 'KVS NEw';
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
                Caption = 'Equipment Card';
                Description = 'HIS New';
                Image = MaintenanceRegistrations;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ApplicationArea = All;

                trigger OnAction()
                var
                    rEq: Record HISEquipment;
                    fEq: Page "HISEquipment Card";
                    txtConfEqNew: Label 'Do you want to create a new Equipment Card for %1 %2?';
                begin
                    // HIS215.DAKO++
                    rEq.SetRange(Type, rEq.Type::Equipment);
                    rEq.SetRange("No.", Rec."No.");
                    if not rEq.FindFirst then begin
                        if Confirm(txtConfEqNew, true, rEq.Type::Equipment, Rec."No.") then
                            rEq.InsertFromFixedAsset(Rec);
                    end else begin
                        fEq.SetTableView(rEq);
                        fEq.RunModal;
                    end;
                    // HIS215.DAKO--
                end;
            }
        }
    }

    var
        _KVSV_: Boolean;
        ExtFixedAsset: Codeunit "HISExt. Fixed Asset";
}

#pragma implicitwith restore

