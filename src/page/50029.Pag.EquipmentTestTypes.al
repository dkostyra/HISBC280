page 50029 "HISEquipment Test Types"
{
    Caption = 'Equipment Test Types';
    PageType = List;
    SourceTable = "Equipment Test Type";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Test Interval"; "Test Interval")
                {
                }
                field("Test Mandatory"; "Test Mandatory")
                {
                }
                field(Comment; Comment)
                {
                }
                field("Substitute Test Type"; "Substitute Test Type")
                {
                }
                field("Expire Date"; "Expire Date")
                {
                }
                field("Internal Test"; "Internal Test")
                {
                }
                field("Document Test"; "Document Test")
                {
                }
                field("Test Responsibility"; "Test Responsibility")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field(Type; Type)
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        SetRange(Blocked, false);
    end;
}

