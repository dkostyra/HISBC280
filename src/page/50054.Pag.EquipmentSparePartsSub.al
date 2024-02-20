#pragma implicitwith disable
page 50054 "HISEquipment Spare Parts Sub"
{
    ApplicationArea = All;
    Caption = 'Spare Parts';
    PageType = ListPart;
    SourceTable = "HISEquipment Spare Part";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field(Quantity; Rec.Quantity) { }
                field(Hidden; Rec.Hidden) { }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec.Quantity := 1;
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

#pragma implicitwith restore
