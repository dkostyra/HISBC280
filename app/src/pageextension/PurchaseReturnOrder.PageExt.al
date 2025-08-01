pageextension 50294 "HISPurchase Return Order" extends "Purchase Return Order"
{
    layout
    {
        addafter("KVSPSA Job No.")
        {
            field("HISYour Reference"; Rec."Your Reference")
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
        addafter("Shipping and Payment")
        {
            group(HISShippinginformation)
            {
                Caption = 'Shippinginformation';

                part(HISPalletallocation; "HISJob Shipment Pallet Line")
                {
                    ApplicationArea = All;
                    Caption = 'Pallet allocation';
                    SubPageLink = "Document Type" = const("Purchase Return Order"),
                              "Document No." = field("No.");
                }
            }
        }
    }
}
