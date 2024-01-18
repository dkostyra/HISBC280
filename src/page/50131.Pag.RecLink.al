page 50131 HISRecLink
{
    Editable = false;
    PageType = List;
    SourceTable = "Record Link";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Link ID"; "Link ID")
                {
                }
                field(FormattedLinkID; Format("Link ID", 0, 1))
                {
                }
                field("Record ID"; "Record ID")
                {
                }
                field(FormattedREcordID; Format("Record ID", 0, 1))
                {
                }
                field(URL1; URL1)
                {
                }
                field(URL2; URL2)
                {
                }
                field(URL3; URL3)
                {
                }
                field(URL4; URL4)
                {
                }
                field(Description; Description)
                {
                }
                field(Type; Type)
                {
                }
                field(Note; Note)
                {
                }
                field(Created; Created)
                {
                }
                field("User ID"; "User ID")
                {
                }
                field(Company; Company)
                {
                }
                field(Notify; Notify)
                {
                }
                field("To User ID"; "To User ID")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        FilterGroup(2);
        SetFilter(Company, '%1|%2', CompanyName, '');
        FilterGroup(0);
    end;
}

