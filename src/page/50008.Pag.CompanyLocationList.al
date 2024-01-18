page 50008 "HISCompany Location List"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-30  stw     906          Created

    Caption = 'Company Location List';
    CardPageID = "Company Location Card";
    Editable = false;
    PageType = List;
    SourceTable = "Company Location";

    layout
    {
        area(content)
        {
            repeater(Control50005)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                }
                field(Name; Name)
                {
                }
                field(Address; Address)
                {
                    Visible = false;
                }
                field(City; City)
                {
                    Visible = false;
                }
                field("Post Code"; "Post Code")
                {
                    Visible = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control50001; Links)
            {
                Visible = false;
            }
            systempart(Control50000; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

