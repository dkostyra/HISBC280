pageextension 50294 "HISPurchase Return Order" extends "Purchase Return Order"
{
    layout
    {
        modify(KVSKBADispatchPackageSubPage)
        {
            Visible = false;
        }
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
                Visible = false;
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
