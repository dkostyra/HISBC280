page 50018 "HISDimension Mapping List"
{
    Caption = 'Dimension Mapping List';
    CardPageID = "HISDimension Mapping Card";
    PageType = List;
    SourceTable = "HISDimension Mapping";

    layout
    {
        area(content)
        {
            repeater(Group)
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

    actions
    {
    }
}

