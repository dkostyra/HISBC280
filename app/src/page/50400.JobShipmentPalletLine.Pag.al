page 50400 "HISJob Shipment Pallet Line"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Job Shipment Pallet Line';
    DelayedInsert = true;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = ListPart;
    SourceTable = "HISJob Shipment Pallet Line";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field(Position; Rec.Position) { }
                field(Quantity; Rec.Quantity) { }
                field("Unit of Measure Code"; Rec."Unit of Measure Code") { }
                field("Unit of Measure"; Rec."Unit of Measure") { }
                field(Measures; Rec.Measures) { }
                field(Weight; Rec.Weight) { }
                field(Description; Rec.Description) { }
            }
        }
    }
}
