#pragma implicitwith disable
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
    // 001 HIS146  2020-10-28  DAKO    HIS146       New Ship-to Fields and new Field "HISCustomer Reference"
    // 002 HIS259  2021-05-17  DAKO    200044608    New Field "Causer of Demand Name"
    layout
    {

        //Unsupported feature: Property Modification (ImplicitType) on ""Vendor Item No."(Control 12)".

        addafter("Vendor No.")
        {
            field("HISVendor Name"; Rec."HISVendor Name")
            {
                Description = 'KVS New';
                DrillDown = false;
                ApplicationArea = All;
            }
        }
        addafter("Ship-to Code")
        {
            field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
            field("HISShip-to Vendor Address"; Rec."HISShip-to Vendor Address")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
            field("HISShip-to Job Address"; Rec."HISShip-to Job Address")
            {
                Description = 'HIS NEw';
                ApplicationArea = All;
            }
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                Description = 'HIS New';
                ApplicationArea = All;
            }
        }
        addafter("ShortcutDimCode[8]")
        {
            field("HISTo-Do No."; Rec."KVSPSATo-Do No.")
            {
                Description = 'KVS New';
                ApplicationArea = All;
            }

            field("HISCauser of Demand Name"; Rec."HISCauser of Demand Name")
            {
                Description = 'HIS New';
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}

#pragma implicitwith restore

