#pragma implicitwith disable
page 50500 "HISAddition Setup"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     54           created

    Caption = 'Addition Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    SourceTable = "HISAddition Setup";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("HISSales Overhead Addition"; Rec."HISSales Overhead Addition") { }
                field("Administr. Overhead Addition"; Rec."Administr. Overhead Addition") { }
                field("Risk Overhead Addition"; Rec."Risk Overhead Addition") { }
                field("Interest Overhead Addition"; Rec."Interest Overhead Addition") { }
                field("Ovrhd Level 1 Not in Unit Cost"; Rec."Ovrhd Level 1 Not in Unit Cost") { }
            }
        }
        area(FactBoxes)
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
        area(Reporting)
        {
            action("Update Additions")
            {
                Caption = 'Update Additions';
                Image = ExecuteBatch;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = report "HISUpdate Addition";
            }
            action(Action50011)
            {
                Caption = 'Action50011';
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
