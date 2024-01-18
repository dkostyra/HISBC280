page 50077 "HISInsurance Scope of Cov. Sub"
{
    AutoSplitKey = true;
    Caption = 'Insurance Scope of Cov. Sub';
    PageType = ListPart;
    SourceTable = "Insurance Scope of Coverage";
    SourceTableView = SORTING (Code, "Line No.");

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Description)
                {
                }
                field(Sum; Sum)
                {
                }
            }
        }
    }

    actions
    {
    }
}

