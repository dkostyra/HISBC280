#pragma implicitwith disable
page 50038 "HISAudit Help Texts"
{
    ApplicationArea = All;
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
        area(Content)
        {
            repeater(Group)
            {
                field(Question; Rec.Question) { }
                field("Help Text"; Rec."Help Text") { }
            }
        }
    }
}

#pragma implicitwith restore
