#pragma implicitwith disable
page 50049 "HISJob Budget Change Log List"
{
    ApplicationArea = All;
    Caption = 'HISJob Budget Change Log List';
    Editable = false;
    PageType = List;
    SourceTable = "HISJob Budget Change Log";
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.") { }
                field("Date"; Rec.Date) { }
                field("Job No."; Rec."Job No.") { }
                field("Version No."; Rec."Version No.") { }
                field("Work Package Code"; Rec."Work Package Code") { }
                field("Line No."; Rec."Line No.") { }
                field("Starting Date"; Rec."Starting Date") { }
                field(Description; Rec.Description) { }
                field("Total Price (LCY)"; Rec."Total Price (LCY)") { }
                field(Active; Rec.Active) { }
                field("Work Status"; Rec."Work Status") { }
                field("HISCustomer Reference"; Rec."HISCustomer Reference") { }
                field("Old Value"; Rec."Old Value") { }
                field("New Value"; Rec."New Value") { }
                field(Difference; Rec.Difference) { }
                field("Change Log Entry No."; Rec."Change Log Entry No.") { }
            }
        }
    }
}

#pragma implicitwith restore
