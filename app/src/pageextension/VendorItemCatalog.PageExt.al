pageextension 50073 "HISVendor Item Catalog" extends "Vendor Item Catalog"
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
