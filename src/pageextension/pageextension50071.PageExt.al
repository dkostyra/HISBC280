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
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
        }
        addafter("Ship-to Code")
        {
            field("HISShip-to Vendor No."; Rec."HISShip-to Vendor No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISShip-to Vendor Address"; Rec."HISShip-to Vendor Address")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISShip-to Customer No."; Rec."HISShip-to Customer No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISShip-to Customer Address"; Rec."HISShip-to Customer Address")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
            field("HISShip-to Job Address"; Rec."HISShip-to Job Address")
            {
                ApplicationArea = All;
                Description = 'HIS NEw';
            }
            field("HISCustomer Reference"; Rec."HISCustomer Reference")
            {
                ApplicationArea = All;
                Description = 'HIS New';
            }
        }
        addafter("ShortcutDimCode[8]")
        {
            field("HISTo-Do No."; Rec."KVSPSATo-Do No.")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }

            field("HISCauser of Demand Name"; Rec."HISCauser of Demand Name")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Visible = false;
            }
        }
    }
}

#pragma implicitwith restore
