page 50615 "HISTime Check Setup"
{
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
    SourceTable = "Time Check Setup";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Time Check Activated"; "Time Check Activated")
                {
                }
                field("Warning On Days Without Cap."; "Warning On Days Without Cap.")
                {
                }
            }
            group(ZDE)
            {
                Caption = 'ZDE';
                field("Default Time Source"; "Default Time Source")
                {
                }
                field("Default Start Time ZDE"; "Default Start Time ZDE")
                {
                }
                field("Default End Time ZDE"; "Default End Time ZDE")
                {
                }
                field("Default Break in hrs."; "Default Break in hrs.")
                {
                }
                field("Auto Release on Posting"; "Auto Release on Posting")
                {
                }
            }
            part(Control50003; "Time Check Stages Subform")
            {
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            action(PSAWorkHourTemplates)
            {
                Caption = 'Work Templates';
                Image = AbsenceCalendar;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "PSA Work-Hour Templates";
            }
        }
    }

    trigger OnOpenPage()
    begin
        if not Get then begin
            Init;
            Insert;
        end;
    end;
}

