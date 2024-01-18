page 50056 "HISAudit Sequence"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Audit Sequence Setup';
    PageType = List;
    SourceTable = "Audit Sequence Setup";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Audit Type"; "Audit Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Audit Type Code"; "Audit Type Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
                }
                field("Audit Period"; "Audit Period")
                {
                }
                field("Min. Net Amount"; "Min. Net Amount")
                {
                }
                field("Audit Reference"; "Audit Reference")
                {
                }
                field("Reference Name"; "Reference Name")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "No. of Audits in Period" := 1;
    end;
}

