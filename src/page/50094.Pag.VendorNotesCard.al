#pragma implicitwith disable
page 50094 "HISVendor Notes Card"
{
    PageType = CardPart;
    SourceTable = Vendor;

    layout
    {
        area(content)
        {
            field("No."; Rec."No.")
            {
            }
            field(Name; Rec.Name)
            {
            }
        }
    }

    actions
    {
    }
}

#pragma implicitwith restore

