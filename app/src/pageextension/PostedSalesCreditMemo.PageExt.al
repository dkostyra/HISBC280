pageextension 50051 HISPostedSalesCreditMemo extends "Posted Sales Credit Memo"
{
    layout
    {
        addafter("Shipment Method")
        {
            field("HISCompany Location Code"; Rec."HISCompany Location Code") { ApplicationArea = All; }
        }
    }
}