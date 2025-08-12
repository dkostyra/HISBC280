page 50093 HISHandymanOrderTypeMapping
{
    ApplicationArea = All;
    Caption = 'Handyman Order Type Mapping';
    PageType = List;
    SourceTable = HISHandymanOrderTypeMapping;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Handyman Order Type"; Rec."Handyman Order Type") { }
                field("Job Template"; Rec."Job Template") { }
            }
        }
    }
}