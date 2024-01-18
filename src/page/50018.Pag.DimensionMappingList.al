page 50018 "HISDimension Mapping List"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2020-03-19  stw     1085         Import Customer Changes 001/002, Add Captions, Editable No

    Caption = 'Dimensionsmapping Übersicht';
    CardPageID = "Dimension Mapping Card";
    PageType = List;
    SourceTable = "Dimension Mapping";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Dimension Code"; "Dimension Code")
                {
                }
                field("Dimension Value Code"; "Dimension Value Code")
                {
                }
                field("Dimension Value Name"; "Dimension Value Name")
                {
                    Editable = false;
                }
                field(Number; Number)
                {
                }
                field(Description; Description)
                {
                }
                field("Job No."; "Job No.")
                {
                }
                field("Job Description"; "Job Description")
                {
                    Editable = false;
                }
                field("Job Cost Center"; "Job Cost Center")
                {
                    Editable = false;
                }
                field("Responsible Type"; "Responsible Type")
                {
                }
                field("Responsible Code"; "Responsible Code")
                {
                }
                field("Responsible Name"; "Responsible Name")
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

