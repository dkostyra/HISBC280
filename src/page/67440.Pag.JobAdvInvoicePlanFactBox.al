page 67440 "Job Adv.-Invoice Plan FactBox"
{
    // ---------------------------------------
    // KUMAvision PSA 6.00
    // ---------------------------------------
    // Nr. Update Date     SS     Description
    // ---------------------------------------
    // 00         06.07.10 mr     3295 Created

    Caption = 'Job Adv.-Invoice Plan';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = CardPart;
    SourceTable = "Advance Planning Entry";
    SourceTableView = SORTING ("Source Type", "Source No.", "Source Line No.", "Planing Type")
                      WHERE ("Source Type" = CONST (Job),
                            "Refer to Sales" = CONST (false),
                            "Advance Invoice No." = FILTER (''));

    layout
    {
        area(content)
        {
            group("next Adv. Invoice:")
            {
                Caption = 'next Adv. Invoice:';
                field("Date of Invoice"; "Date of Invoice")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Adv. Amount"; "Adv. Amount")
                {
                    ApplicationArea = KVSAZBase;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = KVSAZBase;
                }
                field(Description; Description)
                {
                    ApplicationArea = KVSAZBase;
                }
            }
        }
    }

    actions
    {
    }

    var
        JobPaymentPlan: Record "Job Payment Planning Entry";
}

