#pragma implicitwith disable
page 50056 "HISAudit Sequence"
{
    ApplicationArea = All;
    Caption = 'Audit Sequence Setup';
    PageType = List;
    SourceTable = "HISAudit Sequence Setup";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Audit Type"; Rec."Audit Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Audit Type Code"; Rec."Audit Type Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Starting Date"; Rec."Starting Date") { }
                field("Ending Date"; Rec."Ending Date") { }
                field("Audit Period"; Rec."Audit Period") { }
                field("Min. Net Amount"; Rec."Min. Net Amount") { }
                field("Audit Reference"; Rec."Audit Reference") { }
                field("Reference Name"; Rec."Reference Name") { }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."No. of Audits in Period" := 1;
    end;
}

#pragma implicitwith restore
