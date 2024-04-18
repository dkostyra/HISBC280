pageextension 50045 "HISItem Vendor Catalog" extends "Item Vendor Catalog"
{
    layout
    {
        //Unsupported feature: Property Modification (ImplicitType) on ""Vendor Item No."(Control 10)".

        addafter("Vendor No.")
        {
            field("HISVendor Name"; Rec."HISVendor Name")
            {
                ApplicationArea = All;
                DrillDown = false;
            }
        }
    }
}
