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
                field("Version No."; Rec."Version No.") { Editable = true; }
                field("Work Package Code"; Rec."Work Package Code") { Editable = true; }
                field("Line No."; Rec."Line No.") { Editable = true; }
                field("Starting Date"; Rec."Starting Date") { Editable = true; }
                field(Description; Rec.Description) { Editable = true; }
                field("Total Price (LCY)"; Rec."Total Price (LCY)") { Editable = true; }
                field(Active; Rec.Active) { Editable = true; }
                field("Work Status"; Rec."Work Status") { Editable = true; }
                field("HISCustomer Reference"; Rec."HISCustomer Reference") { Editable = true; }
                field("Old Value"; Rec."Old Value") { Editable = true; }
                field("New Value"; Rec."New Value") { Editable = true; }
                field(Difference; Rec.Difference) { Editable = true; }
                field("Change Log Entry No."; Rec."Change Log Entry No.") { Editable = false; }
            }
        }
    }
}
