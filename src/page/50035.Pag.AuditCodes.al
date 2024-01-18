page 50035 "HISAudit Codes"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Audit Codes';
    PageType = List;
    SourceTable = "Audit Code";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field("Audit Type"; "Audit Type")
                {
                }
                field(Question; Question)
                {
                    ShowMandatory = true;
                }
                field("YesNo Question"; "YesNo Question")
                {
                }
                field("School Rating"; "School Rating")
                {
                }
                field("Min. Value"; "Min. Value")
                {
                }
                field("Max. Value"; "Max. Value")
                {
                }
                field("Average Assesment"; "Average Assesment")
                {
                    BlankZero = true;
                    NotBlank = true;
                    ShowMandatory = true;
                }
                field("Weightning Factor"; "Weightning Factor")
                {
                }
                field("Relevant to Assessment"; "Relevant to Assessment")
                {
                }
                field("Relevance definable"; "Relevance definable")
                {
                }
                field("Treshold Value"; "Treshold Value")
                {
                }
                field("Help Text"; "Help Text")
                {
                }
                field("Default Description"; "Default Description")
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
        "Audit Type" := GetFilter("Audit Type");
        "Max. Value" := 100;
        "Relevant to Assessment" := true;
    end;
}

