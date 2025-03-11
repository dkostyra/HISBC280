page 50045 EquipmentLocationList
{
    ApplicationArea = All;
    Caption = 'Equipment Location';
    PageType = List;
    SourceTable = "Equipment Location";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Code"; Rec."Code")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Responsible Name"; Rec."Responsible Name")
                {
                }
                field("Responsible No."; Rec."Responsible No.")
                {
                }
                field("Whse. Clerk Name"; Rec."Whse. Clerk Name")
                {
                }
                field("Whse. Clerk No."; Rec."Whse. Clerk No.")
                {
                }
            }
        }

    }
    actions
    {
        area(Processing)
        {
            action("Update Location List")
            {
                Caption = 'Update Location List';
                image = Refresh;
                trigger OnAction()
                var
                    Location: Record Location;
                    EquipmentLocation: Record "Equipment Location";
                    Equipment: Record HISEquipment;
                    d: Dialog;
                    i: Integer;
                    WaitForUpdateLabel: Label 'Please wait while checking Locations...';
                    FinishMessageLabel: Label '%1 Equipment Locations were created.';
                begin
                    d.OPEN(WaitForUpdateLabel);
                    Equipment.SETFILTER("Location Code", '<>%1', '');
                    IF Equipment.FINDSET() THEN
                        REPEAT
                            IF NOT EquipmentLocation.GET(Equipment."Location Code") THEN BEGIN
                                EquipmentLocation.INIT();
                                EquipmentLocation.Code := Equipment."Location Code";

                                IF Location.GET(Equipment."Location Code") THEN BEGIN
                                    EquipmentLocation.Description := Location.Name;
                                    EquipmentLocation."Whse. Clerk No." := Location."HISWhse. Clerk No.";
                                    EquipmentLocation."Responsible No." := Location."HISResponsible No.";
                                END;
                                EquipmentLocation.INSERT();
                                i += 1;
                            END;
                        UNTIL Equipment.NEXT() = 0;
                    d.CLOSE();
                    MESSAGE(FinishMessageLabel, i);
                END;

            }
        }
    }
}
