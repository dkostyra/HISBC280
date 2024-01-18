page 50015 "HISSAP Interface Protocol"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS030  2019-11-16  DAKO                 Object created

    Editable = false;
    PageType = List;
    SourceTable = "SAP Interface Protocol";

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
                field("Time"; Time)
                {
                }
                field("User ID"; "User ID")
                {
                }
                field("Interface"; Interface)
                {
                }
                field(Direction; Direction)
                {
                }
                field(Type; Type)
                {
                }
                field(Description; Description)
                {
                }
                field("Transaction No."; "Transaction No.")
                {
                }
            }
        }
    }

    actions
    {
    }
}

