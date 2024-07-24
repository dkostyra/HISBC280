pageextension 50637 "HISCDC Document Category Card" extends "CDC Document Category Card"
{
    layout
    {
        addafter(Description)
        {
            field("HISDocument Type"; Rec."HISDocument Type")
            {
                ApplicationArea = All;
            }
        }
    }
}
