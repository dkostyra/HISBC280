page 50049 "HISJob Budget Change Log List"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Job Budget Change Log List';
    DeleteAllowed = false;
    PageType = List;
    SourceTable = "HISJob Budget Change Log";

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Entry No."; Rec."Entry No.") { Editable = false; }
                field("Date"; Rec.Date) { Editable = false; }
                field("Job No."; Rec."Job No.") { Editable = false; }
                field("Version No."; Rec."Version No.") { Editable = false; }
                field("Work Package Code"; Rec."Work Package Code") { Editable = false; }
                field("Line No."; Rec."Line No.") { Editable = false; }
                field("Starting Date"; Rec."Starting Date") { Editable = false; }
                field(Description; Rec.Description) { Editable = false; }
                field("Total Price (LCY)"; Rec."Total Price (LCY)") { Editable = false; }
                field(Active; Rec.Active) { Editable = true; }
                field("Work Status"; Rec."Work Status") { Editable = false; }
                field("HISCustomer Reference"; Rec."HISCustomer Reference") { Editable = false; }
                field("Old Value"; Rec."Old Value") { Editable = false; }
                field("New Value"; Rec."New Value") { Editable = false; }
                field(Difference; Rec.Difference) { Editable = false; }
                field("Change Log Entry No."; Rec."Change Log Entry No.") { Editable = false; }
            }
        }
    }
}
