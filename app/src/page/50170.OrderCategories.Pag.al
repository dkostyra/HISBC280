page 50170 "HISOrder Categories"
{
    ApplicationArea = All;
    Caption = 'Order Categories', Comment = 'Auftragskategorien';
    PageType = List;
    SourceTable = "HISOrder Category";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field("Single Order"; Rec."Single Order") { ApplicationArea = All; }
                field("Internal ID"; Rec."Internal ID") { ApplicationArea = All; }
            }
        }
    }
}
