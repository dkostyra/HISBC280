#pragma implicitwith disable
pageextension 50196 "HISKVSPSATime Sheet List PSA" extends "KVSPSATime Sheet List PSA"
{
    // #1..23
    //
    // ---------------------------------------------------------------
    // KUMAVISION
    // ---------------------------------------------------------------
    // No. Date        Dev     ToDo         Description
    // ---------------------------------------------------------------
    // 001 2021-11-26  stw     157          Add Action "Create TE Account" (Used by Subscriber) in CU 50616
    //                         189          New Field: "Resource Name"
    //                         215          Action to Call Employee Planning
    layout
    {
        addafter(ResourceNo)
        {
            field("HISResource Name"; Rec."Resource Name")
            {
                ApplicationArea = All;
                Description = 'KVS New';
                DrillDown = false;
            }
        }
    }
    actions
    {
        addafter(CreatenewTimeSheets)
        {
            group("Hörmann")
            {
                Caption = 'Hörmann';
                Description = 'KVS New';
                action(HISKVS_CreateTEAccount)
                {
                    ApplicationArea = All;
                    Caption = 'Create Travel Account';
                    Description = 'KVS New';
                    Image = Travel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                }
                action(HISKVS_StartEmpPlanning)
                {
                    ApplicationArea = All;
                    Caption = 'Personal Planning';
                    Image = AbsenceCalendar;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        // START KVS003.stw
                        Rec.StartPersPlanningT();
                        // STOP KVS003.stw
                    end;
                }
            }
        }
    }
}

#pragma implicitwith restore
