pageextension 50282 HISProductionBOMLines extends "Production BOM Lines"
{
    layout
    {
        addlast(Control1)
        {
            field("HISDirect Unit Cost"; Rec."HISDirect Unit Cost")
            {
                ApplicationArea = All;
            }
            field("HISUnit Cost"; Rec."HISUnit Cost")
            {
                ApplicationArea = All;
            }
            field("HISCost Amount"; Rec."HISCost Amount")
            {
                ApplicationArea = All;
            }
            field("HISNet Weight"; Rec."HISNet Weight")
            {
                ApplicationArea = All;
            }
            field("HISGross Weight"; Rec."HISGross Weight")
            {
                ApplicationArea = All;
            }
            field("HISTotal Weight"; Rec."HISTotal Weight")
            {
                ApplicationArea = All;
            }
            field("HISTotal Gross Weight"; Rec."HISTotal Gross Weight")
            {
                ApplicationArea = All;
            }
        }
    }
}
