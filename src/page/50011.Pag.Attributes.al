page 50011 HISAttributes
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS027  2019-11-12  DAKO    100046691/947 New.

    Caption = 'Attributes';
    PageType = List;
    SourceTable = Attribute;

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
                field("Description 2"; "Description 2")
                {
                }
            }
        }
    }

    actions
    {
    }
}

