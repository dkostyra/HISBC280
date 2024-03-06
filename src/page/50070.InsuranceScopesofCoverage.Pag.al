#pragma implicitwith disable
page 50070 "Insurance Scopes of Coverage"
{
    ApplicationArea = All;
    Caption = 'Insurance Scopes of Coverage';
    PageType = List;
    SourceTable = "HISInsurance Scope of Coverage";
    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { }
                field(Description; Rec.Description) { }
                field(Sum; Rec.Sum) { }
            }
        }
    }
}

#pragma implicitwith restore
