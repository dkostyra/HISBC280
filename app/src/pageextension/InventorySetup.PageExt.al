pageextension 50087 "HISInventory Setup" extends "Inventory Setup"
{
    layout
    {
        addafter("Expected Cost Posting to G/L")
        {
            field(HISPostInvAdjmtwithChanges; Rec.HISPostInvAdjmtwithChanges)
            {
                ApplicationArea = All;
            }
        }
        addafter("Location Mandatory")
        {
            field("HISUpdate Shelf No."; Rec."HISUpdate Shelf No.")
            {
                ApplicationArea = All;
            }
            field(HISLocationFilterShelfUpdate; Rec.HISLocationFilterShelfUpdate)
            {
                ApplicationArea = All;
            }
            field("HISAuto-create Item Barcode"; Rec."HISAuto-create Item Barcode")
            {
                ApplicationArea = All;
            }
        }
        addafter("Posted Phys. Invt. Order Nos.")
        {
            field("HISCalculate No.2"; Rec."HISCalculate No.2")
            {
                ApplicationArea = All;
            }
        }
    }
}