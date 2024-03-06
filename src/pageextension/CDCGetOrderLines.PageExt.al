#pragma implicitwith disable
pageextension 50651 "HISCDC Get Order Lines" extends "CDC Get Order Lines"
{
    Description = 'KVS Editable Yes';
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-22  stw     682          New Field "Acutal Quantity"
    //                                      Changed Page Editable = True
    //                                      Set Editable = False for some Fields
    //
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSTECHNIK GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS249  2021-05-04 DAKO     200049968    New Fields "Description 2", "Vendor Item No."
    Editable = true;
    layout
    {
        modify("Document No.")
        {
            Description = 'KVS Editable False';
            Editable = false;
        }
        modify(Type)
        {
            Description = 'KVS Editable FALSE';
            Editable = false;
        }
        modify("No.")
        {
            Description = 'KVS Editable FALSE';
            Editable = false;
        }
        modify("Variant Code")
        {
            Description = 'KVS Editable FALSE';
            Editable = false;
        }
        modify(Description)
        {
            Description = 'KVS Editable FALSE';
            Editable = false;
        }
        modify("Unit of Measure Code")
        {
            Description = 'KVS Editable FALSE';
            Editable = false;
        }
        modify(Quantity)
        {
            Description = 'KVS Editable FALSE';
            Editable = false;
        }
        addafter("Variant Code")
        {
            field("HISVendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Editable = false;
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Description = 'HIS New';
                Editable = false;
            }
        }
        addafter(Quantity)
        {
            field("HISActual Quantity"; Rec."HISActual Quantity")
            {
                ApplicationArea = All;
                Description = 'KVS New';
            }
        }
    }
}

#pragma implicitwith restore
