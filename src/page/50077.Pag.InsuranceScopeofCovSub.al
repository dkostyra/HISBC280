#pragma implicitwith disable
page 50077 "HISInsurance Scope of Cov. Sub"
{
    AutoSplitKey = true;
    Caption = 'Insurance Scope of Cov. Sub';
    PageType = ListPart;
    SourceTable = "HISInsurance Scope of Coverage";
    SourceTableView = SORTING(Code, "Line No.");

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description) { }
                field(Sum; Rec.Sum) { }
            }
        }
    }

    actions
    {
    }
}

#pragma implicitwith restore

