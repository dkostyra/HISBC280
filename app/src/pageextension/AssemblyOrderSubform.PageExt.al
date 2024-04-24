pageextension 50101 "HISAssembly Order Subform" extends "Assembly Order Subform"
{
    layout
    {
        addafter("Appl.-from Item Entry")
        {
            field("HISNet Weight"; Rec."HISNet Weight")
            {
                ApplicationArea = All;
            }
            field("HISTotal Weight"; Rec."HISTotal Weight")
            {
                ApplicationArea = All;
            }
        }
    }
}

