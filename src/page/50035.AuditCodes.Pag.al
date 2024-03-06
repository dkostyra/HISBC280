#pragma implicitwith disable
page 50035 "HISAudit Codes"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 ?       ?           DAKO    ?            ?

    Caption = 'Audit Codes';
    PageType = List;
    SourceTable = "HISAudit Code";
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field("Audit Type"; Rec."Audit Type") { }
                field(Question; Rec.Question)
                {
                    ShowMandatory = true;
                }
                field("YesNo Question"; Rec."YesNo Question") { }
                field("School Rating"; Rec."School Rating") { }
                field("Min. Value"; Rec."Min. Value") { }
                field("Max. Value"; Rec."Max. Value") { }
                field("Average Assesment"; Rec."Average Assesment")
                {
                    BlankZero = true;
                    NotBlank = true;
                    ShowMandatory = true;
                }
                field("Weightning Factor"; Rec."Weightning Factor") { }
                field("Relevant to Assessment"; Rec."Relevant to Assessment") { }
                field("Relevance definable"; Rec."Relevance definable") { }
                field("Treshold Value"; Rec."Treshold Value") { }
                field("Help Text"; Rec."Help Text") { }
                field("Default Description"; Rec."Default Description") { }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Audit Type" := Rec.GetFilter("Audit Type");
        Rec."Max. Value" := 100;
        Rec."Relevant to Assessment" := true;
    end;
}

#pragma implicitwith restore
