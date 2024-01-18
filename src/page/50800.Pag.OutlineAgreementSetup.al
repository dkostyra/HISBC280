page 50800 "HISOutline Agreement Setup"
{
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     39           created

    Caption = 'Outline Agreement Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    SourceTable = "Outline Agreement Setup";

    layout
    {
        area(content)
        {
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Outline Agreement Nos."; "Outline Agreement Nos.")
                {
                    ShowMandatory = true;
                }
            }
            group(Accruals)
            {
                Caption = 'Accruals';
                field("Work Package Accruals"; "Work Package Accruals")
                {
                    ShowMandatory = true;
                }
                field("Bonus Accrual G/L Account No."; "Bonus Accrual G/L Account No.")
                {
                    ShowMandatory = true;
                }
                field("Job Journal Template Name"; "Job Journal Template Name")
                {
                    ShowMandatory = true;
                }
                field("Job Journal Batch Name"; "Job Journal Batch Name")
                {
                    ShowMandatory = "Job Journal Template Name" <> '';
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
        area(processing)
        {
            action("Startup Order &Flow Statistic")
            {
                Caption = 'Startup Order &Flow Statistic';
                Image = Setup;
                RunObject = Codeunit "Startup Order Flow Statistc";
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

