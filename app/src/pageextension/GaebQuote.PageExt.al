pageextension 50205 "HISGaeb Quote" extends "KVSGAEB Quote"
{
    actions
    {
        addafter("Copy Calculation")
        {
            action(UpdateCosts)
            {
                ApplicationArea = All;
                Caption = 'Update Costs';
                Image = UpdateUnitCost;

                trigger OnAction()
                begin
                    CurrPage."GAEB Quote Lines".Page.ResetSums();
                    CurrPage.Update();
                end;
            }
        }
        addlast(Promoted)
        {
            actionref(UpdateCosts_Promoted; UpdateCosts)
            {

            }
        }
    }
}