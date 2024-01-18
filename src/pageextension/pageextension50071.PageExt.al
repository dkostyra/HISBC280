pageextension 50071 HISpageextension50071 extends "Req. Worksheet"
{
    // #1..38
    // 
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-12-06  stw     1020         Insert field Vendor Name
    // 
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS146  2020-10-28  DAKO    HIS146       New Ship-to Fields and new Field "Customer Reference"
    // 002 HIS259  2021-05-17  DAKO    200044608    New Field "Causer of Demand Name"
    layout
    {

        //Unsupported feature: Property Modification (ImplicitType) on ""Vendor Item No."(Control 12)".

        addafter("Vendor No.")
        {
            field("HISVendor Name"; "Vendor Name")
            {
                Description = 'KVS New';
                DrillDown = false;
            }
        }
        addafter("Ship-to Code")
        {
            field("HISShip-to Vendor No."; "Ship-to Vendor No.")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Vendor Address"; "Ship-to Vendor Address")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Customer No."; "Ship-to Customer No.")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Customer Address"; "Ship-to Customer Address")
            {
                Description = 'HIS New';
            }
            field("HISShip-to Job Address"; "Ship-to Job Address")
            {
                Description = 'HIS NEw';
            }
            field("HISCustomer Reference"; "Customer Reference")
            {
                Description = 'HIS New';
            }
        }
        addafter("ShortcutDimCode[8]")
        {
            field("HISTo-Do No."; "To-Do No.")
            {
                Description = 'KVS New';
            }
        }
        addafter("Assigned User ID")
        {
            field("HISCauser of Demand Name"; "Causer of Demand Name")
            {
                Description = 'HIS New';
                Visible = false;
            }
        }
    }
}

