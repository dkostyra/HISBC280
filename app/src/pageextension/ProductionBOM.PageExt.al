pageextension 50266 HISProductionBOM extends "Production BOM"
{
    actions
    {
        addlast(Processing)
        {
            action(HISUpdateUnitPriceAndWeight)
            {
                ApplicationArea = All;
                Caption = 'Update Unit Price and Weight';
                Image = UpdateUnitCost;
                trigger OnAction()
                begin
                    Rec.UpdateUnitPriceAndWeightInBOMLine();
                end;
            }
            action(HISUpdateDescriptionInBOMLine)
            {
                ApplicationArea = All;
                Caption = 'Update Unit Price and Weight';
                Image = UpdateDescription;
                trigger OnAction()
                begin
                    Rec.UpdateDescriptionInBOMLine();
                end;


            }
        }
    }
}