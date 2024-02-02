#pragma implicitwith disable
page 50116 "HISSupplement Numbers"
{
    Caption = 'Supplement Numbers';
    PageType = List;
    SourceTable = "HISSupplement Number";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
            }
        }
    }

    actions
    {
    }
}

#pragma implicitwith restore

