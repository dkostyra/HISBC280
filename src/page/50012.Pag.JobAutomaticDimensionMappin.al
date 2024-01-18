page 50012 "Job Automatic Dimension Mappin"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-30  stw     825          Created

    Caption = 'Job Automatic Dimension Mapping';
    PageType = List;
    SourceTable = "Job auto. Dimension Mapping";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Dimension Code"; "Dimension Code")
                {
                }
                field("Shortcut Dimension"; "Shortcut Dimension")
                {
                }
                field("Field No. Job"; "Field No. Job")
                {
                }
                field("Field Name Job"; "Field Name Job")
                {
                }
            }
        }
    }

    actions
    {
    }
}

