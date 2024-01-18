page 50038 "HISAudit Help Texts"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Audit Help Text';
    Editable = false;
    PageType = List;
    SourceTable = "Audit Code";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Question; Question)
                {
                }
                field("Help Text"; "Help Text")
                {
                }
            }
        }
    }

    actions
    {
    }
}

