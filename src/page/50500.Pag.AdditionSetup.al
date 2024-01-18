page 50500 "HISAddition Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     54           created

    Caption = 'Addition Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    SourceTable = "Addition Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Sales Overhead Addition"; "Sales Overhead Addition")
                {
                }
                field("Administr. Overhead Addition"; "Administr. Overhead Addition")
                {
                }
                field("Risk Overhead Addition"; "Risk Overhead Addition")
                {
                }
                field("Interest Overhead Addition"; "Interest Overhead Addition")
                {
                }
                field("Ovrhd Level 1 Not in Unit Cost"; "Ovrhd Level 1 Not in Unit Cost")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Control50001; Links)
            {
            }
            systempart(Control50000; Notes)
            {
            }
        }
    }

    actions
    {
        area(reporting)
        {
            action("Update Additions")
            {
                Caption = 'Update Additions';
                Image = ExecuteBatch;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Report "Update Addition";
            }
            action(Action50011)
            {
            }
        }
    }

    trigger OnOpenPage()
    begin
        Reset;
        if not Get then begin
            Init;
            Insert;
        end;
    end;
}

