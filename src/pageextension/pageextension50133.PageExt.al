#pragma implicitwith disable
pageextension 50133 HISpageextension50133 extends "Item Categories"
{
    layout
    {
        addafter(Description)
        {
            field("HISParent Category"; Rec."Parent Category")
            {
            }
        }
    }
}

#pragma implicitwith restore

