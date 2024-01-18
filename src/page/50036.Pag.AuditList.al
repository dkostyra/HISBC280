page 50036 "HISAudit List"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Audit List';
    CardPageID = "Audit Card";
    Editable = false;
    PageType = List;
    SourceTable = "HISAudit Header";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Audit Type Code"; "Audit Type Code")
                {
                }
                field("Audit Type"; "Audit Type")
                {
                }
                field("Audit Reference"; "Audit Reference")
                {
                }
                field("Job No."; "Job No.")
                {
                }
                field("Job Description"; "Job Description")
                {
                }
                field("Job Status"; "Job Status")
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field("Document No."; "Document No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Date"; Date)
                {
                }
                field(Rating; Rating)
                {
                    Caption = 'Rating %';
                }
                field(Status; Status)
                {
                }
                field("Contact No."; "Contact No.")
                {
                }
                field("Contact Name"; "Contact Name")
                {
                }
                field("Purchase Order Type"; "Purchase Order Type")
                {
                }
            }
        }
    }

    actions
    {
    }
}

