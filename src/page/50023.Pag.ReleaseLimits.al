page 50023 "HISRelease Limits"
{
    // ---------------------------------------------------------------
    // HÖRMANN INFORMATIONSSYSTEME GmbH
    // ---------------------------------------------------------------
    // No. Update  Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 HIS091  2020-06-18  DAKO    100056228    New Object

    Caption = 'Freigabelimits';
    PageType = List;
    SourceTable = "Release Limit";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Code)
                {
                }
                field(Limit; Limit)
                {
                }
                field("No. of Resources"; "No. of Resources")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }
}

