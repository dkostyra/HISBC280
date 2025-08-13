pageextension 50045 HISItemVendorCatalog extends "Item Vendor Catalog"
{
    layout
    {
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
