pageextension 50073 "HISVendor Item Catalog" extends "Vendor Item Catalog"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS111  2020-08-13  DAKO    100058373    New Field "Vendor Name"
    layout
    {
        //Unsupported feature: Property Modification (ImplicitType) on ""Vendor Item No."(Control 10)".

        addafter("Vendor No.")
        {
            field("HISVendor Name"; Rec."HISVendor Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                DrillDown = false;
            }
        }
    }
}
