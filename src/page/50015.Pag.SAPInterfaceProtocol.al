page 50015 "HISSAP Interface Protocol"
{
    Editable = false;
    PageType = List;
    SourceTable = "HISSAP Interface Protocol";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.") { }
                field("Date"; Date) { }
                field("Time"; Time) { }
                field("User ID"; "User ID") { }
                field("Interface"; Interface) { }
                field(Direction; Direction) { }
                field(Type; Type) { }
                field(Description; Description) { }
                field("Transaction No."; "Transaction No.") { }
            }
        }
    }

    actions
    {
    }
}

