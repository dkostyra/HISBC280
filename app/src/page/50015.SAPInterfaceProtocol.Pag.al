page 50015 "HISSAP Interface Protocol"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'SAP Interface Protocol';
    Editable = false;
    PageType = List;
    SourceTable = "HISSAP Interface Protocol";
    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Entry No."; Rec."Entry No.") { }
                field("Date"; Rec.Date) { }
                field("Time"; Rec.Time) { }
                field("User ID"; Rec."User ID") { }
                field("Interface"; Rec.Interface) { }
                field(Direction; Rec.Direction) { }
                field(Type; Rec.Type) { }
                field(Description; Rec.Description) { }
                field("Transaction No."; Rec."Transaction No.") { }
            }
        }
    }
}
