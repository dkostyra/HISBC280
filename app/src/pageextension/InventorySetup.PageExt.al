pageextension 50087 "HISInventory Setup" extends "Inventory Setup"
{
    // #1..11
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS066  2020-04-02  DAKO    100052905    New Fields "Update Shelf No.", "Location Filter Shelf No. Upd."
    // 002 HIS088  2020-06-15  DAKO    100056093    New Field "Auto-create Item Barcode"
    // 003 HIS     2022-10-13  DAKO                 New Field "Calculate No.2"
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2023-05-12  stw     HOER46-95    Implement Inventory Change Posting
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

