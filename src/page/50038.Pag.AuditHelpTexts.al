#pragma implicitwith disable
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
    SourceTable = "HISAudit Code";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Question; Rec.Question) { }
                field("Help Text"; Rec."Help Text") { }
            }
        }
    }

    actions
    {
    }
}

#pragma implicitwith restore

