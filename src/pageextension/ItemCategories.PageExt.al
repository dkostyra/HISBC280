#pragma implicitwith disable
pageextension 50133 "HISItem Categories" extends "Item Categories"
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
