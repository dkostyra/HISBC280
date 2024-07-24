pageextension 50071 "HISReq. Worksheet" extends "Req. Worksheet"
{
    layout
    {
        //Unsupported feature: Property Modification (ImplicitType) on ""Vendor Item No."(Control 12)".

        addafter("Vendor No.")
        {
            field("HISVendor Name"; Rec."HISVendor Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
        addafter("Ship-to Code")
        {
            field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.")
            {
                ApplicationArea = All;
            }
            field("HISShip-to Vendor Address"; Rec."HISShip-to Vendor Address")
            {
                ApplicationArea = All;
            }
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.")
            {
                ApplicationArea = All;
            }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address")
            {
                ApplicationArea = All;
            }
            field("HISShip-to Job Address"; Rec."HISShip-to Job Address")
            {
                ApplicationArea = All;
            }
            field(HISShipmentMethodCode; rec."HISShipment Method Code")
            {
                ApplicationArea = all;
            }
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
            }
        }
        addafter("ShortcutDimCode[8]")
        {
            field("HISTo-Do No."; Rec."KVSPSATo-Do No.")
            {
                ApplicationArea = All;
            }

            field("HISCauser of Demand Name"; Rec."HISCauser of Demand Name")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
