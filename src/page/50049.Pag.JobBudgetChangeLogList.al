page 50049 "HISJob Budget Change Log List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Editable = false;
    PageType = List;
    SourceTable = "Job Budget Change Log";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Entry No."; "Entry No.")
                {
                }
                field("Date"; Date)
                {
                }
                field("Job No."; "Job No.")
                {
                }
                field("Version No."; "Version No.")
                {
                }
                field("Work Package Code"; "Work Package Code")
                {
                }
                field("Line No."; "Line No.")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field(Description; Description)
                {
                }
                field("Total Price (LCY)"; "Total Price (LCY)")
                {
                }
                field(Active; Active)
                {
                }
                field("Work Status"; "Work Status")
                {
                }
                field("Customer Reference"; "Customer Reference")
                {
                }
                field("Old Value"; "Old Value")
                {
                }
                field("New Value"; "New Value")
                {
                }
                field(Difference; Difference)
                {
                }
                field("Change Log Entry No."; "Change Log Entry No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

