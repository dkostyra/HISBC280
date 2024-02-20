#pragma implicitwith disable
page 50800 "HISOutline Agreement Setup"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     39           created

    Caption = 'Outline Agreement Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    SourceTable = "HISOutline Agreement Setup";

    layout
    {
        area(Content)
        {
            group(Numbering)
            {
                Caption = 'Numbering';
                field("Outline Agreement Nos."; Rec."Outline Agreement Nos.")
                {
                    ShowMandatory = true;
                }
            }
            group(Accruals)
            {
                Caption = 'Accruals';
                field("Work Package Accruals"; Rec."Work Package Accruals")
                {
                    ShowMandatory = true;
                }
                field("Bonus Accrual G/L Account No."; Rec."Bonus Accrual G/L Account No.")
                {
                    ShowMandatory = true;
                }
                field("Job Journal Template Name"; Rec."Job Journal Template Name")
                {
                    ShowMandatory = true;
                }
                field("Job Journal Batch Name"; Rec."Job Journal Batch Name")
                {
                    ShowMandatory = Rec."Job Journal Template Name" <> '';
                }
            }
        }
        area(FactBoxes)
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
        area(Processing)
        {
            action("Startup Order &Flow Statistic")
            {
                Caption = 'Startup Order &Flow Statistic';
                Image = Setup;
                RunObject = codeunit KVSKBAStartupOrderFlowStatistc;
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}

#pragma implicitwith restore
