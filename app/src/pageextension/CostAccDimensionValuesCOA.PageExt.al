pageextension 50170 HISCostAccDimensionValuesCOA extends "Cost Acc. Dimension Values COA"
{
    layout
    {
        addafter("Reference Unit Code")
        {
            field("HISAdmin. Project Code"; Rec."HISAdmin. Project Code")
            {
                ApplicationArea = All;
            }
        }
    }
}