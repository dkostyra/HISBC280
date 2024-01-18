page 50004 "HISJQ Status Log"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Job Queue Status Log';
    Editable = false;
    PageType = List;
    SourceTable = "Job Queue Log";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Company Name"; "Company Name")
                {
                }
                field("Object Type"; "Object Type")
                {
                }
                field("Object ID"; "Object ID")
                {
                }
                field("Job Queue Description"; "Job Queue Description")
                {
                }
                field(Status; Status)
                {
                }
                field("Entry Date"; "Entry Date")
                {
                }
                field("Entry Time"; "Entry Time")
                {
                }
                field("Earliest Start Date/Time"; "Earliest Start Date/Time")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Status neu abfragen")
            {
                Caption = 'Get current Status';
                Image = RefreshLines;
                Promoted = true;
                RunObject = Report "Get JQ Errors";
            }
        }
    }
}

