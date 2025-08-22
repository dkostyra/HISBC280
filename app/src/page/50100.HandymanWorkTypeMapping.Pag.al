page 50100 "HISHandymanWorkTypeMapping"
{
    Caption = 'Handyman Work Type Mapping';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = HISHandymanWorkTypeMapping;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Work Type"; Rec."Work Type")
                {
                    ApplicationArea = All;
                }
                field("Work Package"; Rec."Work Package")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}