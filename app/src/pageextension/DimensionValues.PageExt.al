pageextension 50093 "HISDimension Values" extends "Dimension Values"
{
    layout
    {
        addafter("Consolidation Code")
        {
            field(HISDescription; Rec.HISDescription) { ApplicationArea = All; }
            field("HISIdentification Code"; Rec."HISIdentification Code") { ApplicationArea = All; }
            field("HISJob No."; Rec."HISJob No.")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISJob Description"; Rec."HISJob Description")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISJob Cost center"; Rec."HISJob Cost center")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISResponsible Code"; Rec."HISResponsible Code")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISResponsible Name"; Rec."HISResponsible Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
            field("HISResponsible Cost Center Code"; GetResponsibleCostCenter())
            {
                ApplicationArea = All;
                Caption = 'Responsible Cost Center Code';
                Editable = false;
                Visible = false;
            }
            field("HISNo. of Sets Used"; Rec."HISNo. of Sets Used") { ApplicationArea = All; }
            field("HISAdmin. Project Code"; Rec."HISAdmin. Project Code") { ApplicationArea = All; }
            field("HISShortcut Dimension 3 Code"; Rec."HISShortcut Dimension 3 Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
    actions
    {
        addafter("Indent Dimension Values")
        {
            action(HISDimensionMapping)
            {
                ApplicationArea = All;
                Caption = 'Dimension Mapping';
                Image = MapAccounts;
                RunObject = page "HISDimension Mapping List";
                RunPageLink = "Dimension Code" = field("Dimension Code");
            }
        }
    }

    local procedure GetResponsibleCostCenter(): Code[20]
    var
        rRes: Record Resource;
    begin
        if Rec."HISResponsible Code" = '' then
            exit('');
        if not rRes.Get(Rec."HISResponsible Code") then
            exit('');
        exit(rRes."Global Dimension 1 Code");
    end;
}
