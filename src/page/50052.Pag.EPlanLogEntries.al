page 50052 "HISEPlan Log Entries"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Editable = false;
    PageType = List;
    SourceTable = "EPlan Log";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("EPlan No."; "EPlan No.")
                {
                }
                field("Log Date"; "Log Date")
                {
                }
                field("Log Time"; "Log Time")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field(Description; Description)
                {
                }
                field(Type; Type)
                {
                }
                field("BOM No."; "BOM No.")
                {
                }
                field("BOM Factor"; "BOM Factor")
                {
                }
                field(Filename; Filename)
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Entry No."; "Entry No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

