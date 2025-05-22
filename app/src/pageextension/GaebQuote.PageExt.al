pageextension 50205 "HISGaeb Quote" extends "KVSGAEB Quote"
{
    layout
    {
        addafter("Customer No.")
        {
            field("HISSell-to Contact No."; Rec."HISSell-to Contact No.")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Sell-to Contact No.';
                ToolTip = 'Specifies the number of the contact person that the sales document will be sent to.';

                trigger OnLookup(var Text: Text): Boolean
                begin
                    if not Rec.SelltoContactLookup() then
                        exit(false);
                    Text := Rec."HISSell-to Contact No.";
                    CurrPage.Update();
                    exit(true);
                end;
            }
            field("HISSell-to Customer Templ. Code"; Rec."HISSell-to Customer Templ. Code")
            {
                ApplicationArea = All;
                Caption = 'Customer Template Code';
                ToolTip = 'Specifies the code for the template to create a new customer';
            }
        }
    }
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