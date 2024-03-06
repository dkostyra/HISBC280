#pragma implicitwith disable
page 50116 "HISSupplement Numbers"
{
    ApplicationArea = All;
    Caption = 'Supplement Numbers';
    PageType = List;
    SourceTable = "HISSupplement Number";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
            }
        }
    }
}

#pragma implicitwith restore
