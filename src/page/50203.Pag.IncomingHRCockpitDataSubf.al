page 50203 "Incoming HR Cockpit Data Subf."
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     131          Created

    AutoSplitKey = true;
    Caption = 'Incoming HR Cockpit Data Subform';
    DelayedInsert = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPart;
    SourceTable = "Incoming HR Cockpit Data Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Line No."; "Line No.")
                {
                }
                field("Employee No."; "Employee No.")
                {
                }
                field(Abbreviation; Abbreviation)
                {
                }
                field(County; County)
                {
                }
                field(Sex; Sex)
                {
                }
                field("First Name"; "First Name")
                {
                }
                field("Last Name"; "Last Name")
                {
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field("Post Code"; "Post Code")
                {
                }
                field(City; City)
                {
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Birth Date"; "Birth Date")
                {
                }
                field("Employment Date"; "Employment Date")
                {
                }
                field("Bank Name"; "Bank Name")
                {
                }
                field(IBAN; IBAN)
                {
                }
                field("Inactive Date"; "Inactive Date")
                {
                }
                field("Cost Center Code"; "Cost Center Code")
                {
                }
            }
        }
    }

    actions
    {
    }
}

