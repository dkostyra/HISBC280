pageextension 50295 "HISPosted Sales shipment" extends "Posted Sales Shipment"
{
    layout
    {
        addafter(Shipping)
        {
            group(HISShippinginformation)
            {
                Caption = 'Shippinginformation';

                group(HISShipInfFields)
                {
                    ShowCaption = false;
                    field("HISShipping Agent Code"; Rec."Shipping Agent Code")
                    {
                        ApplicationArea = All;
                    }
                    field("HISShipping Contact"; Rec."HISShipping Contact")
                    {
                        ApplicationArea = All;
                    }

                    part(HISPalletallocation; "HISJob Shipment Pallet Line")
                    {
                        ApplicationArea = All;
                        Caption = 'Pallet allocation';
                        SubPageLink = "Document Type" = const("Sales Shipment"),
                              "Document No." = field("No.");
                    }
                }
            }
        }
    }
}
