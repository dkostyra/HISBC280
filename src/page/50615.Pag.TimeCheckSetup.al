#pragma implicitwith disable
page 50615 "HISTime Check Setup"
{
    ApplicationArea = All;
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 000 2021-11-29  stw     73           Created
    //                         85           New Field "Default Time Source", Action for Work Hour Templates
    //                         138          New Field: "Warning On Days Without Cap."
    //                         1573         New Field "Auto Release on Posting"

    Caption = 'Time Check Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Document;
    SourceTable = "HISTime Check Setup";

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
                field("Default Time Source"; Rec."Default Time Source") { }
                field("Default Start Time ZDE"; Rec."Default Start Time ZDE") { }
                field("Default End Time ZDE"; Rec."Default End Time ZDE") { }
                field("Default Break in hrs."; Rec."Default Break in hrs.") { }
                field("Auto Release on Posting"; Rec."Auto Release on Posting") { }
            }
            part(Control50003; "HISTime Check Stages Subform")
            {
            }
        }
        area(FactBoxes)
        {
            systempart(Control50005; Links)
            {
                Visible = false;
            }
            systempart(Control50006; Notes)
            {
                Visible = false;
            }
        }
    }

    actions
    {
        // ToDo : Missing Object Page PSA Work-Hour Templates
        // area(navigation)
        // {
        //     action(PSAWorkHourTemplates)
        //     {
        //         Caption = 'Work Templates';
        //         Image = AbsenceCalendar;
        //         Promoted = true;
        //         PromotedCategory = Process;
        //         PromotedIsBig = true;
        //         RunObject = Page "PSA Work-Hour Templates";
        //     }
        // }
    }

    trigger OnOpenPage()
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;
    end;
}

#pragma implicitwith restore
