pageextension 50651 "HISCDC Get Order Lines" extends "CDC Get Order Lines"
{
    Editable = true;

    layout
    {
        modify("Document No.")
        {
            Editable = false;
        }
        modify(Type)
        {
            Editable = false;
        }
        modify("No.")
        {
            Editable = false;
        }
        modify("Variant Code")
        {
            Editable = false;
        }
        modify(Description)
        {
            Editable = false;
        }
        modify("Unit of Measure Code")
        {
            Editable = false;
        }
        modify(Quantity)
        {
            Editable = false;
        }
        addafter("Variant Code")
        {
            field("HISVendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        addafter(Quantity)
        {
            field("HISActual Quantity"; Rec."HISActual Quantity")
            {
                ApplicationArea = All;
            }
        }
    }
}
