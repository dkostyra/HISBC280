pageextension 50087 HISpageextension50087 extends "Inventory Setup"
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
            field("HISPost Inv. Adjmt. with Changes"; "Post Inv. Adjmt. with Changes")
            {
                Description = 'KVS New';
            }
        }
        addafter("Location Mandatory")
        {
            field("HISUpdate Shelf No."; "Update Shelf No.")
            {
                Description = 'HIS New';
            }
            field("HISLocation Filter Shelf Update"; "Location Filter Shelf Update")
            {
                Description = 'HIS New';
            }
            field("HISAuto-create Item Barcode"; "Auto-create Item Barcode")
            {
                Description = 'HIS New';
            }
        }
        addafter("Posted Phys. Invt. Order Nos.")
        {
            field("HISCalculate No.2"; "Calculate No.2")
            {
            }
        }
    }
}

