#pragma implicitwith disable
page 50401 "Post. Job Shipment Pallet Line"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     932          Created

    AutoSplitKey = true;
    Caption = 'Post. Job Shipment Pallet Line';
    DelayedInsert = true;
    Editable = false;
    LinksAllowed = false;
    MultipleNewLines = true;
    PageType = CardPart;
    SourceTable = "Post. Job Shipment Pallet Line";

    layout
    {
        area(Content)
        {
            repeater(Group)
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

#pragma implicitwith restore
