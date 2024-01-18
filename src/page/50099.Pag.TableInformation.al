page 50099 "HISTable Information"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     1594         created

    Editable = false;
    PageType = List;
    SourceTable = "Table Information";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Company Name"; "Company Name")
                {
                }
                field("Table No."; "Table No.")
                {
                }
                field("Table Name"; "Table Name")
                {
                }
                field("No. of Records"; "No. of Records")
                {
                }
                field("Record Size"; "Record Size")
                {
                }
                field("Size (KB)"; "Size (KB)")
                {
                }
            }
        }
    }

    actions
    {
    }
}

