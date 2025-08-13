page 50045 HISEquipmentLocationList
{
    ApplicationArea = All;
    Caption = 'Equipment Location';
    PageType = List;
    SourceTable = HISEquipmentLocation;
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code") { }
                field(Description; Rec.Description) { }
                field("Responsible Name"; Rec."Responsible Name") { }
                field("Responsible No."; Rec."Responsible No.") { }
                field("Whse. Clerk Name"; Rec."Whse. Clerk Name") { }
                field("Whse. Clerk No."; Rec."Whse. Clerk No.") { }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(UpdateLocationList)
            {
                Caption = 'Update Location List';
                Image = Refresh;
                trigger OnAction()
                var
                    Equipment: Record HISEquipment;
                    EquipmentLocation: Record HISEquipmentLocation;
                    Location: Record Location;
                    d: Dialog;
                    i: Integer;
                    FinishMessageLabel: Label '%1 Equipment Locations were created.';
                    WaitForUpdateLabel: Label 'Please wait while checking Locations...';
                begin
                    d.Open(WaitForUpdateLabel);
                    Equipment.SetFilter("Location Code", '<>%1', '');
                    if Equipment.FindSet() then
                        repeat
                            if not EquipmentLocation.Get(Equipment."Location Code") then begin
                                EquipmentLocation.Init();
                                EquipmentLocation.Code := Equipment."Location Code";

                                if Location.Get(Equipment."Location Code") then begin
                                    EquipmentLocation.Description := Location.Name;
                                    EquipmentLocation."Whse. Clerk No." := Location."HISWhse. Clerk No.";
                                    EquipmentLocation."Responsible No." := Location."HISResponsible No.";
                                end;
                                EquipmentLocation.Insert();
                                i += 1;
                            end;
                        until Equipment.Next() = 0;
                    d.Close();
                    Message(FinishMessageLabel, i);
                end;
            }
        }
    }
}
