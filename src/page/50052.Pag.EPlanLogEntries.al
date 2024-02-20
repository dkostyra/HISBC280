#pragma implicitwith disable
page 50052 "HISEPlan Log Entries"
{
    ApplicationArea = All;
    Caption = 'HISEPlan Log Entries';
    Editable = false;
    PageType = List;
    SourceTable = "HISEPlan Log";
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("EPlan No."; Rec."EPlan No.") { }
                field("Log Date"; Rec."Log Date") { }
                field("Log Time"; Rec."Log Time") { }
                field("Item No."; Rec."Item No.") { }
                field(Description; Rec.Description) { }
                field(Type; Rec.Type) { }
                field("BOM No."; Rec."BOM No.") { }
                field("BOM Factor"; Rec."BOM Factor") { }
                field(Filename; Rec.Filename) { }
                field("User ID"; Rec."User ID") { }
                field("Entry No."; Rec."Entry No.") { }
            }
        }
    }
}

#pragma implicitwith restore
