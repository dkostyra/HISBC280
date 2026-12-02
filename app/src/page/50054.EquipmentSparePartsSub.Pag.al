page 50054 "HISEquipment Spare Parts Sub"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Spare Parts';
    PageType = ListPart;
    SourceTable = "HISEquipment Spare Part";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field(Quantity; Rec.Quantity) { }
                field(Hidden; Rec.Hidden) { }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        EquipmentSparePart: Record "HISEquipment Spare Part";
    begin
        Rec.Quantity := 1;
        EquipmentSparePart.SetRange("No.", Rec."No.");
        if EquipmentSparePart.FindLast() then
            Rec."Line No." := EquipmentSparePart."Line No." + 10000
        else
            Rec."Line No." := 10000;
    end;

    internal procedure HideHiddenSpareParts(Hide: Boolean)
    begin
        if Hide then begin
            Rec.FilterGroup(2);
            Rec.SetRange(Hidden, false);
            Rec.FilterGroup(0);
        end else begin
            Rec.FilterGroup(2);
            Rec.SetRange(Hidden);
            Rec.FilterGroup(0);
        end;
    end;
}
