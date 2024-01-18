page 50066 "HISGuarantee ChangeLog Sub"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Change Log';
    PageType = ListPart;
    SourceTable = "Change Log Entry";
    SourceTableView = SORTING ("Table No.", "Date and Time")
                      ORDER(Descending)
                      WHERE ("Table No." = CONST (50034));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Date and Time"; "Date and Time")
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Field Caption"; "Field Caption")
                {
                }
                field("Type of Change"; "Type of Change")
                {
                }
                field("Old Value"; "Old Value")
                {
                    Visible = false;
                }
                field("Old Value Local"; GetLocalOldValue)
                {
                    Caption = 'Old Value (Local)';
                }
                field("New Value"; "New Value")
                {
                    Visible = false;
                }
                field("New Value Local"; GetLocalNewValue)
                {
                    Caption = 'New Value (Local)';
                }
            }
        }
    }

    actions
    {
    }
}

