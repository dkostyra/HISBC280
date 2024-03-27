pageextension 50196 "HISKVSPSATime Sheet List PSA" extends "KVSPSATime Sheet List PSA"
{
    layout
    {
        addafter(ResourceNo)
        {
            field("HISResource Name"; Rec."Resource Name")
            {
                ApplicationArea = All;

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
                Caption = 'Hörmann', Locked = true;

                action(HISCreateTEAccount)
                {
                    ApplicationArea = All;
                    Caption = 'Create Travel Account';

                    Image = Travel;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        TimeSheetTravelExpensesMgt: codeunit HISTimeSheetTravelExpensesMgt;
                    begin
                        TimeSheetTravelExpensesMgt.CreateAndOpenTEAccount(Rec);
                    end;
                }
                action(HISStartEmpPlanning)
                {
                    ApplicationArea = All;
                    Caption = 'Personal Planning';
                    Image = AbsenceCalendar;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    begin
                        Rec.StartPersPlanningT();
                    end;
                }
            }
        }
    }
}

