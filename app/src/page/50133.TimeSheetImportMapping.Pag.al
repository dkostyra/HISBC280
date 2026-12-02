page 50133 "HISTimeSheet Import Mapping"
{
    ApplicationArea = All;
    Caption = 'TimeSheet Import Mapping';
    PageType = List;
    SourceTable = "HISTimeSheet Import Mapping";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                field("Entry No."; Rec."Entry No.") { ApplicationArea = All; Editable = false; }
                field(Type; Rec.Type) { ApplicationArea = All; Editable = true; }
                field("Incoming Value"; Rec."Incoming Value") { ApplicationArea = All; Editable = true; }
                field("Internal Value"; Rec."Internal Value") { ApplicationArea = All; Editable = true; }
            }
        }
    }
}
