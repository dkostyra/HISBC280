#pragma implicitwith disable
pageextension 50133 HISpageextension50133 extends "Item Categories"
{
    layout
    {
        addafter(Description)
        {
            field("HISParent Category"; Rec."Parent Category")
            {
                ApplicationArea = All;
            }
        }
    }
}

#pragma implicitwith restore

