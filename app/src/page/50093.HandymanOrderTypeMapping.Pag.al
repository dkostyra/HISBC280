page 50093 "HISHandymanOrderTypeMapping"
{
    Caption = 'Handyman Order Type Mapping';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = HISHandymanOrderTypeMapping;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Handyman Order Type"; Rec."Handyman Order Type")
                {
                    ApplicationArea = All;
                }
                field("Job Template"; Rec."Job Template")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}