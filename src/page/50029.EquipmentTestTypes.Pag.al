#pragma implicitwith disable
page 50029 "HISEquipment Test Types"
{
    ApplicationArea = All;
    Caption = 'Equipment Test Types';
    PageType = List;
    SourceTable = "HISEquipment Test Type";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field("Test Interval"; Rec."Test Interval") { }
                field("Test Mandatory"; Rec."Test Mandatory") { }
                field(Comment; Rec.Comment) { }
                field("Substitute Test Type"; Rec."Substitute Test Type") { }
                field("Expire Date"; Rec."Expire Date") { }
                field("Internal Test"; Rec."Internal Test") { }
                field("Document Test"; Rec."Document Test") { }
                field("Test Responsibility"; Rec."Test Responsibility") { }
                field(Blocked; Rec.Blocked) { }
                field(Type; Rec.Type) { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.SetRange(Blocked, false);
    end;
}

#pragma implicitwith restore
