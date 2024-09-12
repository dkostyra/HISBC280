page 50615 "HISTime Check Setup"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Time Check Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = HISTimeCheckSetup;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Time Check Activated"; Rec."Time Check Activated") { }
                field("Warning On Days Without Cap."; Rec."Warning On Days Without Cap.") { }
            }
            group(ZDE)
            {
                Caption = 'ZDE';
                field("Default Time Source"; Rec."Default Time Source")
                {
                    ToolTip = 'The starting and ending time will be suggested by the chosen source.';
                }
                field("Default Start Time ZDE"; Rec."Default Start Time ZDE") { }
                field("Default End Time ZDE"; Rec."Default End Time ZDE") { }
                field("Default Break in hrs."; Rec."Default Break in hrs.") { }
                field("Auto Release on Posting"; Rec."Auto Release on Posting") { }
            }
            part(HisTimeCheckStages; "HISTime Check Stages Subform") { }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                Visible = false;
            }
            systempart(Notes; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(WorkHourTemplates)
            {
                Caption = 'Work Templates';
                Image = AbsenceCalendar;
                RunObject = page "Work-Hour Templates";
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                actionref(WorkHourTemplates_Promoted; WorkHourTemplates)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}
