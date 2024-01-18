page 50091 "HISAudit Type Sequence  Sub"
{
    Caption = 'Audit Sequences';
    PageType = ListPart;
    SourceTable = "Audit Sequence Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Audit Period"; "Audit Period")
                {
                }
                field("Audit Reference"; "Audit Reference")
                {
                }
                field("Reference Name"; "Reference Name")
                {
                }
                field("Min. Net Amount"; "Min. Net Amount")
                {
                }
            }
        }
    }

    actions
    {
    }
}

