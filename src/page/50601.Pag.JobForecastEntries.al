page 50601 "HISJob Forecast Entries"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     54           created

    Caption = 'Job Forecast Entries';
    Editable = false;
    PageType = List;
    SourceTable = "Job Forecast Entry";

    layout
    {
        area(content)
        {
            repeater(Control50001)
            {
                ShowCaption = false;
                field("Job Forecast No."; "Job Forecast No.")
                {
                    Visible = false;
                }
                field("Job No."; "Job No.")
                {
                }
                field(Type; Type)
                {
                }
                field("No."; "No.")
                {
                }
                field("Date"; Date)
                {
                }
                field("User ID"; "User ID")
                {
                    Visible = false;
                }
                field("Release Date"; "Release Date")
                {
                }
                field("Sales Job Account No."; "Sales Job Account No.")
                {
                }
                field("Job Account No."; "Job Account No.")
                {
                }
                field("Total EAC"; "Total EAC")
                {
                }
                field("Sales Profit EAC"; "Sales Profit EAC")
                {
                }
                field("Overhead Level 1 (LCY)"; "Overhead Level 1 (LCY)")
                {
                }
                field("Overhead Level 2 (LCY)"; "Overhead Level 2 (LCY)")
                {
                }
                field("Administration Overhead (LCY)"; "Administration Overhead (LCY)")
                {
                }
                field("Sales Overhead (LCY)"; "Sales Overhead (LCY)")
                {
                }
                field("Risk Overhead (LCY)"; "Risk Overhead (LCY)")
                {
                }
                field("Interest Overhead (LCY)"; "Interest Overhead (LCY)")
                {
                }
                field("Total Cost with Overhead (LCY)"; "Total Cost with Overhead (LCY)")
                {
                }
                field("Shortcut Dimension 1 Code"; "Shortcut Dimension 1 Code")
                {
                    Visible = false;
                }
                field("Shortcut Dimension 2 Code"; "Shortcut Dimension 2 Code")
                {
                    Visible = false;
                }
                field("Dimension Set ID"; "Dimension Set ID")
                {
                    Visible = false;
                }
                field("Latest Version"; "Latest Version")
                {
                    Visible = false;
                }
                field("Entry No."; "Entry No.")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control50025; Links)
            {
                Visible = false;
            }
            systempart(Control50002; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
    }
}

