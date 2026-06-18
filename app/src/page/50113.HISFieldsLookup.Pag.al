page 50113 "HISFields Lookup"
{
    ApplicationArea = All;
    Caption = 'Fields';
    Editable = false;
    PageType = List;
    SourceTable = "Field";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("No."; Rec."No.") { }
                field(FieldName; Rec.FieldName) { Caption = 'Field Name'; }
                field("Field Caption"; Rec."Field Caption") { }
                field("Type"; Rec."Type") { }
            }
        }
    }
}
