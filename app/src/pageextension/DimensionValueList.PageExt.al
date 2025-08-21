pageextension 50096 HISDimensionValueList extends "Dimension Value List"
{
    layout
    {
        addafter("Consolidation Code")
        {
            field(HISDescription; Rec.HISDescription) { ApplicationArea = All; }
            field("HISJob No."; Rec."HISJob No.")
            {
                ApplicationArea = All;
                DrillDown = false;
                Style = Strong;
            }
            field("HISJob Description"; Rec."HISJob Description")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISIdentification Code"; Rec."HISIdentification Code") { ApplicationArea = All; }
            field("HISResponsible Code"; Rec."HISResponsible Code") { ApplicationArea = All; }
            field("HISResponsible Name"; Rec."HISResponsible Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISJob Cost center"; Rec."HISJob Cost center") { ApplicationArea = All; }
            field("HISShortcut Dimension 3 Code"; Rec."HISShortcut Dimension 3 Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
