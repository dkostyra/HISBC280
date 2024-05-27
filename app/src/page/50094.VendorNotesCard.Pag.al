page 50094 "HISVendor Notes Card"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Vendor Notes Card';
    PageType = CardPart;
    SourceTable = Vendor;
    layout
    {
        area(Content)
        {
            field("No."; Rec."No.") { }
            field(Name; Rec.Name) { }
        }
    }
}
