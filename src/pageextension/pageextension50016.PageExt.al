#pragma implicitwith disable
pageextension 50016 HISpageextension50016 extends "Item Lookup"
{
    layout
    {
        addafter(Description)
        {
            field("HISDescription 2"; Rec."Description 2")
            {
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

