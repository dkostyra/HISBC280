pageextension 50090 "HISRequisition Lines" extends "Requisition Lines"
{
    layout
    {
        addafter("Location Code")
        {
            field("HISDirect Unit Cost"; Rec."Direct Unit Cost") { ApplicationArea = All; }

            field("HISCauser of Demand Name"; Rec."HISCauser of Demand Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISShipment Method Code"; Rec."HISShipment Method Code")
            {
                ApplicationArea = All;
                Visible = false;
            }
            field("HISRequested Receipt Date"; Rec."HISRequested Receipt Date")
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }
}
