page 50018 "HISDimension Mapping List"
{
    ApplicationArea = All;
    Caption = 'Dimension Mapping List';
    CardPageId = "HISDimension Mapping Card";
    PageType = List;
    SourceTable = "HISDimension Mapping";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(RepeaterCtrl)
            {
                field("Dimension Code"; Rec."Dimension Code") { }
                field("Dimension Value Code"; Rec."Dimension Value Code") { }
                field("Dimension Value Name"; Rec."Dimension Value Name")
                {
                    Editable = false;
                }
                field(Number; Rec.Number) { }
                field(Description; Rec.Description) { }
                field("Job No."; Rec."Job No.") { }
                field("Job Description"; Rec."Job Description")
                {
                    Editable = false;
                }
                field("Job Cost Center"; Rec."Job Cost Center")
                {
                    Editable = false;
                }
                field("Responsible Type"; Rec."Responsible Type") { }
                field("Responsible Code"; Rec."Responsible Code") { }
                field("Responsible Name"; Rec."Responsible Name")
                {
                    Editable = false;
                }
            }
        }
    }
}
